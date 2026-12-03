// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.animation

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/animation/FixedPoint.dart';
import 'package:allbinary/org/allbinary/animation/PGUtil.dart';

class PathParser {
    

    static List<String?> tokenize(String d) {
        final BasicArrayList tokens = BasicArrayListD();
        final StringBuilder sb = StringBuilder();
        for (int i = 0; i < d.length; i++) {
            int c = d.codeUnitAt(i);
            if (c == 32 || c == 44 || c == 9 || c == 10 || c == 13) {
                if (sb.length() > 0) {
                    tokens.add(sb.toString());
                    sb.setLength(0);
                }
            } else if (c == 77 || c == 109 || c == 76 || c == 108 || c == 86 || c == 118 || c == 67 || c == 99 || c == 90 || c == 122) {
                if (sb.length() > 0) {
                    tokens.add(sb.toString());
                    sb.setLength(0);
                }
                tokens.add(jchar(c));
            } else {
                sb.append(c);
            }
        }
        if (sb.length() > 0) {
            tokens.add(sb.toString());
        }
        final List<String?> res = List<String?>.filled(tokens.size(), null);
        tokens.toArrayType(res);
        return res;
    }
    

    static int parsePath(String d, List<int> outX, List<int> outY, int maxPoints) {
        List<String?> tokens = PathParser.tokenize(d);
        List<int> count = <int>[0];
        final FixedPoint fixedPoint = FixedPoint.getInstance();
        int curX = 0;
        int curY = 0;
        int startX = 0;
        int startY = 0;
        int idx = 0;
        while (idx < tokens.length) {
            String tok = tokens[idx++]!;
            int cmd = tok.codeUnitAt(0);
            if (cmd == 77 || cmd == 109) {
                int x = fixedPoint.toFixed(double.parse(tokens[idx++]!));
                int y = fixedPoint.toFixed(double.parse(tokens[idx++]!));
                if (cmd == 109) {
                    x += (curX) as int;
                    y += (curY) as int;
                }
                curX = x;
                curY = y;
                startX = x;
                startY = y;
                outX[count[0]] = curX;
                outY[count[0]] = curY;
                count[0]++;
            } else if (cmd == 76 || cmd == 108) {
                int x = fixedPoint.toFixed(double.parse(tokens[idx++]!));
                int y = fixedPoint.toFixed(double.parse(tokens[idx++]!));
                if (cmd == 108) {
                    x += (curX) as int;
                    y += (curY) as int;
                }
                curX = x;
                curY = y;
                outX[count[0]] = curX;
                outY[count[0]] = curY;
                count[0]++;
            } else if (cmd == 86 || cmd == 118) {
                int y = fixedPoint.toFixed(double.parse(tokens[idx++]!));
                if (cmd == 118) {
                    y += (curY) as int;
                }
                curY = y;
                outX[count[0]] = curX;
                outY[count[0]] = curY;
                count[0]++;
            } else if (cmd == 67 || cmd == 99) {
                int x1 = fixedPoint.toFixed(double.parse(tokens[idx++]!));
                int y1 = fixedPoint.toFixed(double.parse(tokens[idx++]!));
                int x2 = fixedPoint.toFixed(double.parse(tokens[idx++]!));
                int y2 = fixedPoint.toFixed(double.parse(tokens[idx++]!));
                int x3 = fixedPoint.toFixed(double.parse(tokens[idx++]!));
                int y3 = fixedPoint.toFixed(double.parse(tokens[idx++]!));
                if (cmd == 99) {
                    x1 += (curX) as int;
                    y1 += (curY) as int;
                    x2 += (curX) as int;
                    y2 += (curY) as int;
                    x3 += (curX) as int;
                    y3 += (curY) as int;
                }
                PGUtil.getInstance().flattenCubicBezier(curX, curY, x1, y1, x2, y2, x3, y3, outX, outY, count, maxPoints);
                curX = x3;
                curY = y3;
            } else if (cmd == 90 || cmd == 122) {
                curX = startX;
                curY = startY;
                outX[count[0]] = curX;
                outY[count[0]] = curY;
                count[0]++;
            }
            while (idx < tokens.length && !PathParser.isCommand(tokens[idx]!)) {
                if (cmd == 77 || cmd == 109 || cmd == 76 || cmd == 108) {
                    int x = fixedPoint.toFixed(double.parse(tokens[idx++]!));
                    int y = fixedPoint.toFixed(double.parse(tokens[idx++]!));
                    if (cmd == 109 || cmd == 108) {
                        x += (curX) as int;
                        y += (curY) as int;
                    }
                    curX = x;
                    curY = y;
                    outX[count[0]] = curX;
                    outY[count[0]] = curY;
                    count[0]++;
                } else if (cmd == 86 || cmd == 118) {
                    int y = fixedPoint.toFixed(double.parse(tokens[idx++]!));
                    if (cmd == 118) {
                        y += (curY) as int;
                    }
                    curY = y;
                    outX[count[0]] = curX;
                    outY[count[0]] = curY;
                    count[0]++;
                }
            }
        }
        return count[0];
    }
    

    static bool isCommand(String tok) {
        int c = tok.codeUnitAt(0);
        return JString.indexOf("MmLlVvCcZz", c) >= 0;
    }
}

