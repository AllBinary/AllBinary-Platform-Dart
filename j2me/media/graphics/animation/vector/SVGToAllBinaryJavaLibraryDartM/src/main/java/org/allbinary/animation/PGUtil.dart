// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.animation

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/animation/FixedPoint.dart';

class PGUtil {
    static final PGUtil instance = PGUtil();
    

    static PGUtil getInstance() {
        return PGUtil.instance;
    }
    

    void flattenCubicBezier(int x0, int y0, int x1, int y1, int x2, int y2, int x3, int y3, List<int> outX, List<int> outY, List<int> count, int maxPoints) {
        final FixedPoint fixedPoint = FixedPoint.getInstance();
        int steps = 10;
        for (int i = 1; i <= steps; i++) {
            int t = fixedPoint.div(fixedPoint.toFixed((i).toDouble()), fixedPoint.toFixed((steps).toDouble()));
            int mt = (fixedPoint.ONE - t).toInt();
            int mt3 = fixedPoint.mul(fixedPoint.mul(mt, mt), mt);
            int mt2t3 = (3 * fixedPoint.mul(fixedPoint.mul(mt, mt), t)).toInt();
            int mtt23 = (3 * fixedPoint.mul(fixedPoint.mul(mt, t), t)).toInt();
            int t3 = fixedPoint.mul(fixedPoint.mul(t, t), t);
            int x = (fixedPoint.mul(mt3, x0) + fixedPoint.mul(mt2t3, x1) + fixedPoint.mul(mtt23, x2) + fixedPoint.mul(t3, x3)).toInt();
            int y = (fixedPoint.mul(mt3, y0) + fixedPoint.mul(mt2t3, y1) + fixedPoint.mul(mtt23, y2) + fixedPoint.mul(t3, y3)).toInt();
            if (count[0] < maxPoints) {
                outX[count[0]] = x;
                outY[count[0]] = y;
                count[0]++;
            }
        }
    }
}

