/**
 * Uploads the new Letter Candy (எழுத்து மிட்டாய்) game GIF to Cloudinary and
 * points every media map at it in place of the old GIF.
 *
 *   node src/scripts/uploadLetterCandyGif.js "F:\candy gif with.gif"
 */
const path = require('path');
const fs = require('fs');
require('dotenv').config({ path: path.join(__dirname, '../../.env') });
const cloudinary = require('../config/cloudinary');

const filePath = process.argv[2] || 'F:\\candy gif with.gif';
const OLD_URL =
  'https://res.cloudinary.com/dy8bu8suk/image/upload/v1794378473/agaram_media/gifs/gif_candy_crush_game.gif';
const FILES = [
  path.join(__dirname, '../../database/cloudinary_image_map.json'),
  path.join(__dirname, '../../../frontend/assets/cloudinary_image_map.json'),
  path.join(__dirname, '../../../frontend/lib/services/cloudinary_media.dart'),
];

async function main() {
  console.log(`Uploading ${filePath} ...`);
  const result = await cloudinary.uploader.upload(filePath, {
    folder: 'agaram_media/gifs',
    public_id: 'gif_letter_candy_game_v2', // new id, so no cached old GIF is served
    overwrite: true,
    resource_type: 'image',
  });
  console.log('Uploaded:', result.secure_url);

  for (const file of FILES) {
    const text = fs.readFileSync(file, 'utf8');
    const count = text.split(OLD_URL).length - 1;
    fs.writeFileSync(file, text.split(OLD_URL).join(result.secure_url), 'utf8');
    console.log(`${path.relative(path.join(__dirname, '../../..'), file)}: replaced ${count}`);
  }
}

main().catch((e) => {
  console.error(e);
  process.exit(1);
});
