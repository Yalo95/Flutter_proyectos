import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
 
  static const Color backgroundGondor = Color(0xFF3C434D);
  static const Color fontColorGondor = Color(0xFFF2F2F2);
  static const double buttonSpacing = 8;
  static const Color gondorBlack = Color(0xFF0F1115);
  static const Color gondorSilver = Color(0xFFC0C4CC);
  static const Color gondorBlue = Color(0xFF1F2A44);
  //***GONDOR***
  static final TextStyle gondorPreviousStyle = GoogleFonts.cinzel(color: Color(0xFF7A7F87), fontSize: 24);
  static final TextStyle gondorResultStyle = GoogleFonts.cinzel(color: Color(0xFF1A1E24), fontSize: 50);
  static const gondorDisplayColor = Color(0xFFEDEBE6);
//***ELVES***
  static final TextStyle gondorPreviousStyle = GoogleFonts.cinzel(color: Color(0xFF7A7F87), fontSize: 24);
  static final TextStyle gondorResultStyle = GoogleFonts.cinzel(color: Color(0xFF1A1E24), fontSize: 50);
  static const gondorDisplayColor = Color(0xFFEDEBE6);
//***MORDOR***
  static final TextStyle gondorPreviousStyle = GoogleFonts.cinzel(color: Color(0xFF7A7F87), fontSize: 24);
  static final TextStyle gondorResultStyle = GoogleFonts.cinzel(color: Color(0xFF1A1E24), fontSize: 50);
  static const gondorDisplayColor = Color(0xFFEDEBE6);
//***DWARVES***
  static final TextStyle gondorPreviousStyle = GoogleFonts.cinzel(color: Color(0xFF7A7F87), fontSize: 24);
  static final TextStyle gondorResultStyle = GoogleFonts.cinzel(color: Color(0xFF1A1E24), fontSize: 50);
  static const gondorDisplayColor = Color(0xFFEDEBE6);


  //***GONDOR STYLE***
  static final ThemeData gondorTheme = ThemeData.light().copyWith(
      scaffoldBackgroundColor: Color(0xFF0F1115),
      appBarTheme: AppBarTheme(
      //Color primario
        backgroundColor: gondorBlack,
        foregroundColor: Color(0xFFF2F2F2),
        titleTextStyle: GoogleFonts.cinzel(color: Color(0xFFF2F2F2), fontSize: 32) 
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          side: BorderSide(color:gondorSilver, width: 1),
          iconSize: 32,
          backgroundColor: backgroundGondor,
          foregroundColor: fontColorGondor,
          minimumSize: Size(8, 82),
          textStyle: GoogleFonts.cinzel(fontSize: 36)
      )
    )
  );
  static final ButtonStyle gondorOperatorStyle = ElevatedButton.styleFrom(
    backgroundColor: gondorBlue
    );
  static final ButtonStyle gondorEqualStyle = ElevatedButton.styleFrom(
    backgroundColor: gondorSilver,
    foregroundColor: gondorBlack
  );

    //***ELVES STYLE***
  static final ThemeData elvesTheme = ThemeData.light().copyWith(
      scaffoldBackgroundColor: Color(0xFF16231B),
      appBarTheme: AppBarTheme(
      //Color primario
        backgroundColor: Color(0xFF16231B),
        foregroundColor: Color(0xFFFFF8E1),
        titleTextStyle: GoogleFonts.marcellus(color: Color(0xFFFFF8E1), fontSize: 32) 
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          side: BorderSide(color:Color(0xFFD4AF37), width: 1),
          iconSize: 32,
          backgroundColor: Color(0xFF3E5A47),
          foregroundColor: Color(0xFFFFF8E1),
          minimumSize: Size(8, 82),
          textStyle: GoogleFonts.cinzel(fontSize: 36)
      )
    )
  );
  static final ButtonStyle elvesOperatorStyle = ElevatedButton.styleFrom(
    backgroundColor: Color(0xFF3B4F6B)
    );
  static final ButtonStyle elvesEqualStyle = ElevatedButton.styleFrom(
    backgroundColor: Color(0xFFD4AF37),
    foregroundColor: Color(0xFF16231B)
  );

    //***MORDOR STYLE***
  static final ThemeData mordorTheme = ThemeData.light().copyWith(
      scaffoldBackgroundColor: Color(0xFF0F1115),
      appBarTheme: AppBarTheme(
      //Color primario
        backgroundColor: gondorBlack,
        foregroundColor: Color(0xFFF2F2F2),
        titleTextStyle: GoogleFonts.metalMania(color: Color(0xFFF2F2F2), fontSize: 32) 
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
          side: BorderSide(color:gondorSilver, width: 1),
          iconSize: 32,
          backgroundColor: backgroundGondor,
          foregroundColor: fontColorGondor,
          minimumSize: Size(8, 82),
          textStyle: GoogleFonts.cinzel(fontSize: 36)
      )
    )
  );
  static final ButtonStyle mordorOperatorStyle = ElevatedButton.styleFrom(
    backgroundColor: gondorBlue
    );
  static final ButtonStyle mordorEqualStyle = ElevatedButton.styleFrom(
    backgroundColor: gondorSilver,
    foregroundColor: gondorBlack
  );

    //***DWARVES STYLE***
  static final ThemeData dwarvesTheme = ThemeData.light().copyWith(
      scaffoldBackgroundColor: Color(0xFF0F1115),
      appBarTheme: AppBarTheme(
      //Color primario
        backgroundColor: gondorBlack,
        foregroundColor: Color(0xFFF2F2F2),
        titleTextStyle: GoogleFonts.metamorphous(color: Color(0xFFF2F2F2), fontSize: 32) 
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          side: BorderSide(color:gondorSilver, width: 1),
          iconSize: 32,
          backgroundColor: backgroundGondor,
          foregroundColor: fontColorGondor,
          minimumSize: Size(8, 82),
          textStyle: GoogleFonts.cinzel(fontSize: 36)
      )
    )
  );
  static final ButtonStyle dwarvesOperatorStyle = ElevatedButton.styleFrom(
    backgroundColor: gondorBlue
    );
  static final ButtonStyle dwarvesEqualStyle = ElevatedButton.styleFrom(
    backgroundColor: gondorSilver,
    foregroundColor: gondorBlack
  );
}