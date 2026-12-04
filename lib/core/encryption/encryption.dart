class EICrypt {
  static String encKey = generateKey();

  static String? encrypt(String srcString) {
    if (srcString == null) {
      return null;
    }

    String rsDestText = "";
    String psSourceText = "";
    String sKey = encKey;
    psSourceText = reverseString(srcString);

    for (int nTextLength = psSourceText.length;
        nTextLength > 0;
        nTextLength = psSourceText.length) {
      String sCurrentChar = psSourceText[0].toString();
      psSourceText = psSourceText.substring(1);

      int i = int.parse(sCurrentChar.codeUnitAt(0).toString());
      String sHold = sKey.substring(nTextLength + 1, nTextLength + 2);

      int j = int.parse(sHold);
      int nCurrentVal = i + j;

      sCurrentChar = nCurrentVal.toString().trim();
      if (sCurrentChar.length == 1) {
        sCurrentChar = "00$sCurrentChar";
      } else if (sCurrentChar.length == 2) {
        sCurrentChar = "0$sCurrentChar";
      }
      rsDestText = rsDestText + sCurrentChar;
    }

    rsDestText = intSkipString(rsDestText);
    return reverseString(rsDestText);
  }

  static String? decrypt(String srcString) {
    if (srcString == null) {
      return null;
    }

    String rsDestText = "";
    String psSourceText = "";
    String sKey = encKey;
    psSourceText = reverseString(srcString);

    psSourceText = intSkipString(psSourceText);

    for (int nTextLength = int.parse("${psSourceText.length ~/ 3}");
        nTextLength > 0;
        nTextLength = (psSourceText.length ~/ 3)) {
      String sCurrentChar = psSourceText.substring(0, 3);
      psSourceText = psSourceText.substring(3);

      int i = int.parse(sCurrentChar);
      String sHold = sKey.substring(nTextLength + 1, nTextLength + 2);

      int j = int.parse(sHold);
      int nCurrentVal = i - j;

      sCurrentChar = String.fromCharCode(nCurrentVal);
      rsDestText = rsDestText + sCurrentChar;
    }

    return reverseString(rsDestText);
  }

  static String reverseString(String inputStr) {
    String oString = "";
    int j = inputStr.length - 1;

    for (int i = j; i >= 0; i--) {
      oString = oString + inputStr[i];
    }

    return oString;
  }

  static String generateKey() {
    double pi = 3.14159265358979;
    double log2 = 0.69314718055993996;

    String sTemp1 = pi.toString();
    String sKey = sTemp1.substring(sTemp1.length - 12);

    String sTemp2 = log2.toString();
    sTemp1 = sTemp2.substring(sTemp2.length - 12);

    sKey = sKey + sTemp1;
    sTemp1 = sKey;

    sKey = strRepeat(sTemp1, 5000);
    return sKey;
  }

  static String strRepeat(String sStr, int nTimes) {
    String Destr = sStr;
    for (int i = 1; i < nTimes; i++) {
      Destr = Destr + sStr;
    }

    return Destr;
  }

  static String intSkipString(String psSourceText) {
    String DestStr = "";
    String sTempChunk = "";

    String sTemp1 = "";
    List<String> saTextChunks = List.filled(psSourceText.length, "");

    int nBytes;
    if (psSourceText.length % 2 == 0) {
      nBytes = 2;
    } else if (psSourceText.length % 3 == 0) {
      nBytes = 3;
    } else {
      nBytes = 1;
    }

    int nCount = 2;
    while (psSourceText.isNotEmpty) {
      sTemp1 = psSourceText.substring(0, nBytes);
      saTextChunks[nCount] = sTemp1;
      psSourceText = psSourceText.substring(nBytes);
      nCount++;
    }

    int nMax = nCount;
    nCount = 2;
    int nChunkCount = 0;
    while (nCount <= nMax) {
      if (nChunkCount < 2) {
        if (nCount % 2 == 0) {
          if (nCount < nMax) {
            sTempChunk = sTempChunk + saTextChunks[nCount];
          }
        } else if (nCount != nMax) {
          sTemp1 = saTextChunks[nCount];
          sTemp1 = sTemp1 + sTempChunk;
          sTempChunk = sTemp1;
        }
        nChunkCount++;
        nCount++;
      } else {
        DestStr = DestStr + sTempChunk;
        sTempChunk = "";
        nChunkCount = 0;
      }
    }
    DestStr = DestStr + sTempChunk;
    return DestStr;
  }
}
