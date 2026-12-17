import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../data/terms_content.dart';
import '../../theme/app_colors.dart';

/// Full-screen, in-app-browser style viewer for the Terms & Privacy Policy.
class LegalDocumentScreen extends StatefulWidget {
  final String title;
  final String header;
  final String? meta;
  final String? tamilNoteTitle;
  final String? tamilNote;
  final List<LegalSection> sections;

  const LegalDocumentScreen({
    super.key,
    required this.title,
    required this.header,
    this.meta,
    this.tamilNoteTitle,
    this.tamilNote,
    required this.sections,
  });

  @override
  State<LegalDocumentScreen> createState() => _LegalDocumentScreenState();
}

class _LegalDocumentScreenState extends State<LegalDocumentScreen> {
  final ScrollController _scroll = ScrollController();
  double _progress = 0;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      final max = _scroll.position.maxScrollExtent;
      final p = max <= 0 ? 1.0 : (_scroll.offset / max).clamp(0.0, 1.0);
      if ((p - _progress).abs() > 0.005) setState(() => _progress = p);
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  static final RegExp _clauseNumber = RegExp(r'^\d+\.\d+\s');
  // List markers: "•", "1.", "(a)", "A."
  static final RegExp _listMarker = RegExp(r'^(•|\d+\.|\([a-z]\)|[A-Z]\.)\s+');
  static const TextStyle _bold = TextStyle(
    fontWeight: FontWeight.w800,
    color: AppColors.textDark,
  );

  /// Lays out a legal text block line by line so it reads neatly:
  /// - sub-clause titles ("2.1 Data Fiduciary") are centred and bold;
  /// - paragraphs are justified (straight left and right edges);
  /// - list items keep their marker on the left with a hanging indent;
  /// - in a numbered paragraph ("9.1 We protect ...") the number is bold.
  List<Widget> _buildBody(String body, TextStyle style) {
    final widgets = <Widget>[];
    for (final raw in body.split('\n')) {
      final line = raw.trimRight();
      if (line.trim().isEmpty) {
        if (widgets.isNotEmpty) widgets.add(const SizedBox(height: 10));
        continue;
      }

      final clause = _clauseNumber.firstMatch(line);
      if (clause != null) {
        final isTitle = line.length <= 70 &&
            !line.endsWith('.') &&
            !line.endsWith(':') &&
            !line.endsWith(';');
        if (isTitle) {
          widgets.add(Padding(
            padding: const EdgeInsets.only(top: 2, bottom: 4),
            child: Text(
              line,
              textAlign: TextAlign.left,
              style: style.merge(_bold),
            ),
          ));
        } else {
          widgets.add(_paragraph(
            TextSpan(children: [
              TextSpan(text: clause.group(0), style: _bold),
              TextSpan(text: line.substring(clause.end)),
            ]),
            style,
          ));
        }
        continue;
      }

      final marker = _listMarker.firstMatch(line);
      if (marker != null) {
        widgets.add(Padding(
          padding: const EdgeInsets.only(left: 6, bottom: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 26,
                child: Text(marker.group(1)!, style: style.merge(_bold)),
              ),
              Expanded(
                child: Text(
                  line.substring(marker.end),
                  textAlign: TextAlign.justify,
                  style: style,
                ),
              ),
            ],
          ),
        ));
        continue;
      }

      widgets.add(_paragraph(TextSpan(text: line), style));
    }
    return widgets;
  }

  Widget _paragraph(TextSpan span, TextStyle style) => Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: SizedBox(
          width: double.infinity,
          child: Text.rich(span, textAlign: TextAlign.justify, style: style),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: AppColors.textDark),
          tooltip: 'Close',
          onPressed: () => Navigator.of(context).pop(),
        ),
        titleSpacing: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColors.textDark,
              ),
            ),
            const Row(
              children: [
                Icon(Icons.lock_rounded, size: 12, color: Color(0xFF16A34A)),
                SizedBox(width: 4),
                Text(
                  'DEVI TAMIL APP',
                  style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                ),
              ],
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(3),
          child: LinearProgressIndicator(
            value: _progress,
            minHeight: 3,
            backgroundColor: const Color(0xFFE2E8F0),
            color: AppColors.primary,
          ),
        ),
      ),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              controller: _scroll,
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
              children: [
                Text(
                  widget.header,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                    color: AppColors.primary,
                    height: 1.4,
                  ),
                ),
                if (widget.meta != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    widget.meta!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF64748B),
                      height: 1.5,
                    ),
                  ),
                ],
                if (widget.tamilNote != null) ...[
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF7ED),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFFFED7AA)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (widget.tamilNoteTitle != null)
                          Text(
                            widget.tamilNoteTitle!,
                            textAlign: TextAlign.left,
                            style: GoogleFonts.catamaran(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textDark,
                            ),
                          ),
                        const SizedBox(height: 8),
                        ..._buildBody(
                          widget.tamilNote!,
                          GoogleFonts.catamaran(
                            fontSize: 14,
                            height: 1.5,
                            color: AppColors.textDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                for (final s in widget.sections) ...[
                  const SizedBox(height: 20),
                  Text(
                    s.heading,
                    textAlign: TextAlign.left,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ..._buildBody(
                    s.body.trim(),
                    const TextStyle(
                      fontSize: 14,
                      height: 1.6,
                      color: Color(0xFF334155),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
