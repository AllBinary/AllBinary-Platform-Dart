// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.animation

import 'package:allbinary/allbinary_java.dart';

class FixedPoint {
    static final FixedPoint instance = FixedPoint();
    int ONE = 0;

    // Java field initializers run after the base constructor
    void initFieldsFixedPoint() {
    this.ONE = 1 << 16;
    }

    FixedPoint() {
        this.initFieldsFixedPoint();
    }
    

    static FixedPoint getInstance() {
        return FixedPoint.instance;
    }
    

    int toFixed(double val) {
        return JMath.toInt32((val * 65536.0));
    }
    

    int toFixed_2(double val) {
        return JMath.toInt32((val * 65536.0));
    }
    

    int mul(int a, int b) {
        return (((a * b) >> 16)).toSigned(32);
    }
    

    int div(int a, int b) {
        return ((((a) << 16) ~/ b)).toSigned(32);
    }
    

    int toInt(int fixed) {
        return fixed >> 16;
    }
}

