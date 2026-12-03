// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.animation

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/animation/PathParser.dart';
import 'package:allbinary/org/allbinary/animation/FixedPoint.dart';

class PolygonRasterizer {
    static final PolygonRasterizer instance = PolygonRasterizer();
    

    static PolygonRasterizer getInstance() {
        return PolygonRasterizer.instance;
    }
    

    List<int> getPixelBuffer(String svgPath, List<int> pathX, List<int> pathY, List<int> pixelBuffer, int width, int height) {
        final int pointCount = PathParser.parsePath(svgPath, pathX, pathY, pathX.length);
        for (int i = 0; i < pixelBuffer.length; i++) {
            pixelBuffer[i] = 0xFFFFFFFF;
        }
        PolygonRasterizer.getInstance().fillPolygon(pathX, pathY, pointCount, pixelBuffer, width, height, 0xFFFF00FF);
        return pixelBuffer;
    }
    

    void fillPolygon(List<int> polyX, List<int> polyY, int numPoints, List<int> buffer, int width, int height, int colorRGB) {
        if (numPoints < 3) {
            return;
        }
        final FixedPoint fixedPoint = FixedPoint.getInstance();
        List<int> x = List<int>.filled(numPoints, 0);
        List<int> y = List<int>.filled(numPoints, 0);
        int minY = height;
        int maxY = 0;
        for (int i = 0; i < numPoints; i++) {
            x[i] = fixedPoint.toInt(polyX[i]);
            y[i] = fixedPoint.toInt(polyY[i]);
            if (y[i] < minY) {
                minY = y[i];
            }
            if (y[i] > maxY) {
                maxY = y[i];
            }
        }
        if (minY < 0) {
            minY = 0;
        }
        if (maxY >= height) {
            maxY = (height - 1) as int;
        }
        List<int> scanlineX = List<int>.filled(numPoints, 0);
        for (int scanY = minY; scanY <= maxY; scanY++) {
            int intersectCount = 0;
            for (int i = 0; i < numPoints; i++) {
                int next = ((i + 1)).remainder(numPoints);
                int x1 = x[i];
                int y1 = y[i];
                int x2 = x[next];
                int y2 = y[next];
                if ((y1 < scanY && y2 >= scanY) || (y2 < scanY && y1 >= scanY)) {
                    if (y2 != y1) {
                        int interX = x1 + (scanY - y1) * (x2 - x1) ~/ (y2 - y1);
                        scanlineX[intersectCount++] = interX;
                    }
                }
            }
            for (int i = 0; i < intersectCount - 1; i++) {
                for (int j = i + 1; j < intersectCount; j++) {
                    if (scanlineX[i] > scanlineX[j]) {
                        int temp = scanlineX[i];
                        scanlineX[i] = scanlineX[j];
                        scanlineX[j] = temp;
                    }
                }
            }
            for (int i = 0; i < intersectCount; i += (2) as int) {
                if (i + 1 >= intersectCount) {
                    break;
                }
                int startX = scanlineX[i];
                int endX = scanlineX[i + 1];
                if (startX < 0) {
                    startX = 0;
                }
                if (endX >= width) {
                    endX = (width - 1) as int;
                }
                int rowOffset = scanY * width;
                for (int pixelX = startX; pixelX <= endX; pixelX++) {
                    buffer[rowOffset + pixelX] = colorRGB;
                }
            }
        }
    }
    

    void main(List<String?> args) {
        final int width = 100;
        final int height = 100;
        final List<int> pathX = List<int>.filled(200, 0);
        final List<int> pathY = List<int>.filled(200, 0);
        final List<int> pixelBuffer = List<int>.filled(width * height, 0);
        final String svgPath = "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z";
        PolygonRasterizer.getInstance().getPixelBuffer(svgPath, pathX, pathY, pixelBuffer, width, height);
    }
}

