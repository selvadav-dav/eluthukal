/**
 * Shrinks the app's animated GIFs by converting them to animated WebP
 * (same look, typically 70-85% smaller). Flutter plays animated WebP natively.
 *
 *   node src/scripts/compressGifsToWebp.js cloud   # Cloudinary GIFs -> WebP, update media maps
 *   node src/scripts/compressGifsToWebp.js local   # frontend/assets/**.gif -> .webp
 *
 * Encoding: max 12 fps, max 400 px wide, lossy quality 65, alpha kept.
 * Cloudinary: uploads "<public_id>_webp" and points the maps at it. The old GIFs
 * stay on Cloudinary so already-installed app versions keep working.
 */
const fs = require('fs');
const os = require('os');
const path = require('path');
const https = require('https');
const { execFileSync, spawnSync } = require('child_process');
require('dotenv').config({ path: path.join(__dirname, '../../.env') });

const FFMPEG = require('ffmpeg-static');
const ROOT = path.join(__dirname, '../../..');
const MAP_FILES = [
  path.join(ROOT, 'backend/database/cloudinary_image_map.json'),
  path.join(ROOT, 'frontend/assets/cloudinary_image_map.json'),
  path.join(ROOT, 'frontend/lib/services/cloudinary_media.dart'),
];
const MAX_FPS = 12;
const MAX_WIDTH = 400;
const QUALITY = 65;

function probe(file) {
  const out = spawnSync(FFMPEG, ['-hide_banner', '-i', file], { encoding: 'utf8' }).stderr;
  const size = out.match(/Video: .*?(\d{2,5})x(\d{2,5})/);
  const fps = out.match(/([\d.]+) fps/);
  return { width: size ? +size[1] : 0, fps: fps ? +fps[1] : 0 };
}

function toWebp(input, output) {
  const { width, fps } = probe(input);
  const filters = [];
  if (fps > MAX_FPS) filters.push(`fps=${MAX_FPS}`);
  if (width > MAX_WIDTH) filters.push(`scale=${MAX_WIDTH}:-1:flags=lanczos`);
  const args = ['-v', 'error', '-y', '-i', input];
  if (filters.length) args.push('-vf', filters.join(','));
  args.push(
    '-c:v', 'libwebp_anim', '-lossless', '0', '-q:v', String(QUALITY),
    '-compression_level', '6', '-pix_fmt', 'yuva420p', '-loop', '0', output
  );
  execFileSync(FFMPEG, args);
  return { before: fs.statSync(input).size, after: fs.statSync(output).size };
}

function download(url, dest) {
  return new Promise((resolve, reject) => {
    https.get(url, (res) => {
      if (res.statusCode !== 200) return reject(new Error(`${res.statusCode} for ${url}`));
      const file = fs.createWriteStream(dest);
      res.pipe(file);
      file.on('finish', () => file.close(resolve));
    }).on('error', reject);
  });
}

const kb = (n) => `${Math.round(n / 1024)} KB`;

async function cloud() {
  const cloudinary = require('../config/cloudinary');
  const urls = [
    ...new Set(
      MAP_FILES.flatMap((f) => fs.readFileSync(f, 'utf8').match(/https:\/\/res\.cloudinary\.com\/[^"\s]+\.gif(?=")/gi) || [])
    ),
  ];
  const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'gif2webp-'));
  const replacements = {};
  let totalBefore = 0;
  let totalAfter = 0;

  for (const [i, url] of urls.entries()) {
    const publicId = url.replace(/^.*\/upload\/(?:v\d+\/)?/, '').replace(/\.gif$/i, '');
    const gif = path.join(tmp, `${i}.gif`);
    const webp = path.join(tmp, `${i}.webp`);
    await download(url, gif);
    const { before, after } = toWebp(gif, webp);
    const res = await cloudinary.uploader.upload(webp, {
      public_id: `${publicId}_webp`,
      overwrite: true,
      resource_type: 'image',
    });
    replacements[url] = res.secure_url;
    totalBefore += before;
    totalAfter += after;
    console.log(`${publicId}: ${kb(before)} -> ${kb(after)}`);
  }

  for (const file of MAP_FILES) {
    let text = fs.readFileSync(file, 'utf8');
    for (const [from, to] of Object.entries(replacements)) text = text.split(from).join(to);
    fs.writeFileSync(file, text, 'utf8');
  }
  fs.rmSync(tmp, { recursive: true, force: true });
  console.log(`\n${urls.length} Cloudinary GIFs: ${kb(totalBefore)} -> ${kb(totalAfter)}; media maps updated.`);
}

function local() {
  const assets = path.join(ROOT, 'frontend/assets');
  const gifs = [];
  const walk = (dir) => {
    for (const e of fs.readdirSync(dir, { withFileTypes: true })) {
      const p = path.join(dir, e.name);
      if (e.isDirectory()) walk(p);
      else if (/\.gif$/i.test(e.name)) gifs.push(p);
    }
  };
  walk(assets);

  let totalBefore = 0;
  let totalAfter = 0;
  for (const gif of gifs) {
    const webp = gif.replace(/\.gif$/i, '.webp');
    const { before, after } = toWebp(gif, webp);
    fs.unlinkSync(gif);
    totalBefore += before;
    totalAfter += after;
    console.log(`${path.relative(ROOT, gif)}: ${kb(before)} -> ${kb(after)}`);
  }
  console.log(`\n${gifs.length} local GIFs: ${kb(totalBefore)} -> ${kb(totalAfter)}`);
}

const mode = process.argv[2];
if (mode === 'cloud') cloud().catch((e) => { console.error(e); process.exit(1); });
else if (mode === 'local') local();
else console.log('Usage: node src/scripts/compressGifsToWebp.js cloud|local');
