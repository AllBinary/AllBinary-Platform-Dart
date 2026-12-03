/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.animation

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/graphics/GraphicsStrings.dart';
import 'package:allbinary/org/allbinary/logic/math/PrimitiveIntUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/math/PositionStrings.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/json/me/JSONArray.dart';
import 'package:allbinary/org/json/me/JSONException.dart';
import 'package:allbinary/org/json/me/JSONObject.dart';
import 'package:allbinary/org/allbinary/animation/ShapeTypeFactory.dart';
import 'package:allbinary/org/allbinary/animation/ShapeType.dart';

class SVGAsJSONSimpleLoader {
    static final SVGAsJSONSimpleLoader instance = SVGAsJSONSimpleLoader();
    late GraphicsStrings graphicsStrings;
    late ShapeTypeFactory shapeTypeFactory;
    late String KEY_SVG;
    late String KEY_X1;
    late String KEY_Y1;
    late String KEY_X2;
    late String KEY_Y2;
    late String KEY_CX;
    late String KEY_CY;
    late String KEY_R;
    late String KEY_X;
    late String KEY_Y;
    late String ERROR_PARSE_SVG_JSON;
    late String ERROR_MISSING_KEY_PREFIX;
    late String ERROR_INVALID_NUMBER_PREFIX;
    late String ERROR_EXPECTED_OBJECT_PREFIX;
    late List<List<int>?> EMPTY_POINTS;
    late List<int> SHAPE_SEPARATOR;
    int CIRCLE_SEGMENTS = 0;

    // Java field initializers run after the base constructor
    void initFieldsSVGAsJSONSimpleLoader() {
    this.graphicsStrings = GraphicsStrings.getInstance();
    this.shapeTypeFactory = ShapeTypeFactory.getInstance();
    this.KEY_SVG = "svg";
    this.KEY_X1 = "x1";
    this.KEY_Y1 = "y1";
    this.KEY_X2 = "x2";
    this.KEY_Y2 = "y2";
    this.KEY_CX = "cx";
    this.KEY_CY = "cy";
    this.KEY_R = "r";
    this.KEY_X = PositionStrings.getInstance().X;
    this.KEY_Y = PositionStrings.getInstance().Y;
    this.ERROR_PARSE_SVG_JSON = "Unable to parse SVG JSON";
    this.ERROR_MISSING_KEY_PREFIX = "Missing key: ";
    this.ERROR_INVALID_NUMBER_PREFIX = "Invalid number for key: ";
    this.ERROR_EXPECTED_OBJECT_PREFIX = "Expected object for: ";
    this.EMPTY_POINTS = PrimitiveIntUtil.getTwoDimensionalArrayInstance();
    this.SHAPE_SEPARATOR = <int>[1000, 1000];
    this.CIRCLE_SEGMENTS = 16;
    }

    SVGAsJSONSimpleLoader() {
        this.initFieldsSVGAsJSONSimpleLoader();
    }
    

    static SVGAsJSONSimpleLoader getInstance() {
        return SVGAsJSONSimpleLoader.instance;
    }
    

    List<List<int>?> load(dynamic svgAsJson) {
        if (svgAsJson == null) {
            return this.EMPTY_POINTS;
        }
        try {
            final JSONObject root = JSONObject.with1(svgAsJson);
            final dynamic svgValue = root.opt(this.KEY_SVG);
            final JSONObject svg = (svgValue == null ? root : this.asObject(svgValue, this.KEY_SVG));
            final BasicArrayList pointVector = BasicArrayListD();
            final List<Object?> objectArray = svg.keysAsArray();
            final int size = objectArray.length;
            for (int index = 0; index < size; index++) {
                final String key = (objectArray[index]! as String);
                final dynamic value = svg.opt(key);
                if (this.shapeTypeFactory.KEY_LINE.equals(key)) {
                    this.addShapes(pointVector, value, this.shapeTypeFactory.LINE);
                } else if (this.shapeTypeFactory.equals(key)) {
                    this.addShapes(pointVector, value, this.shapeTypeFactory.CIRCLE);
                } else if (this.shapeTypeFactory.KEY_RECT.equals(key) || this.shapeTypeFactory.KEY_RECTANGLE.equals(key)) {
                    this.addShapes(pointVector, value, this.shapeTypeFactory.RECTANGLE);
                }
            }
            return this.toPoints(pointVector);
        } catch (jcaught) {
            if (jcaught is JSONException) {
                final dynamic e = jcaught;
            throw JException('IllegalArgumentException', this.ERROR_PARSE_SVG_JSON, e);
            } else {
                rethrow;
            }
        }
    }
    

    void addShapes(BasicArrayList pointVector, dynamic value, ShapeType shapeType) {
        if ((value is JSONArray)) {
            final JSONArray array = value;
            final int size = array.length();
            for (int index = 0; index < size; index++) {
                this.addShape(pointVector, array.opt(index), shapeType);
            }
        } else {
            this.addShape(pointVector, value, shapeType);
        }
    }
    

    void addShape(BasicArrayList pointVector, dynamic value, ShapeType shapeType) {
        final JSONObject shape = this.asObject(value, shapeType.getName());
        if (shapeType == this.shapeTypeFactory.LINE) {
            this.addLine(pointVector, shape);
        } else if (shapeType == this.shapeTypeFactory.CIRCLE) {
            this.addCircle(pointVector, shape);
        } else {
            this.addRectangle(pointVector, shape);
        }
    }
    

    void addLine(BasicArrayList pointVector, JSONObject line) {
        this.addPoint(pointVector, this.readInt(line, this.KEY_X1), this.readInt(line, this.KEY_Y1));
        this.addPoint(pointVector, this.readInt(line, this.KEY_X2), this.readInt(line, this.KEY_Y2));
        this.addSeparator(pointVector);
    }
    

    void addCircle(BasicArrayList pointVector, JSONObject circle) {
        final int cx = this.readInt(circle, this.KEY_CX);
        final int cy = this.readInt(circle, this.KEY_CY);
        final int radius = this.readInt(circle, this.KEY_R);
        for (int index = 0; index <= this.CIRCLE_SEGMENTS; index++) {
            final double angle = (JMath.PI * 2.0 * index) / this.CIRCLE_SEGMENTS;
            final int x = JMath.round((cx).toDouble() + (JMath.cos(angle) * (radius).toDouble()));
            final int y = JMath.round((cy).toDouble() + (JMath.sin(angle) * (radius).toDouble()));
            this.addPoint(pointVector, x, y);
        }
        this.addSeparator(pointVector);
    }
    

    void addRectangle(BasicArrayList pointVector, JSONObject rectangle) {
        final int x = this.readInt(rectangle, this.KEY_X, 0);
        final int y = this.readInt(rectangle, this.KEY_Y, 0);
        final int width = this.readInt(rectangle, this.graphicsStrings.WIDTH);
        final int height = this.readInt(rectangle, this.graphicsStrings.HEIGHT);
        this.addPoint(pointVector, x, y);
        this.addPoint(pointVector, x + width, y);
        this.addPoint(pointVector, x + width, y + height);
        this.addPoint(pointVector, x, y + height);
        this.addPoint(pointVector, x, y);
        this.addSeparator(pointVector);
    }
    

    void addPoint(BasicArrayList pointVector, int x, int y) {
        pointVector.add(<int>[x, y]);
    }
    

    void addSeparator(BasicArrayList pointVector) {
        pointVector.add(<int>[this.SHAPE_SEPARATOR[0], this.SHAPE_SEPARATOR[1]]);
    }
    

    int readInt([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone]) {
        if (!identical(p1, jnone) && identical(p2, jnone) && p0 is JSONObject && p1 is String) {
            return this.readInt$2(p0, p1);
        }
        if (!identical(p2, jnone) && p0 is JSONObject && p1 is String && p2 is int) {
            return this.readInt$3(p0, p1, p2);
        }
        throw JException('NoSuchMethodError', 'readInt');
    }

    int readInt$2(JSONObject anyType, String key) {
        final dynamic value = anyType.get(key);
        if (value == null) {
            throw JException('IllegalArgumentException', this.ERROR_MISSING_KEY_PREFIX + key);
        }
        return this.toInt(value, key);
    }
    

    int readInt$3(JSONObject anyType, String key, int defaultValue) {
        try {
            if (anyType.has(key)) {
                final dynamic value = anyType.get(key);
                return this.toInt(value, key);
            }
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            e.printStackTrace();
            }
        }
        return defaultValue;
    }
    

    int toInt(dynamic value, String key) {
        if ((value is num)) {
            return JMath.round(((value)).toDouble());
        }
        if ((value is String)) {
            return JMath.round(double.parse(value));
        }
        throw JException('IllegalArgumentException', this.ERROR_INVALID_NUMBER_PREFIX + key);
    }
    

    JSONObject asObject(dynamic value, String name) {
        if ((value is JSONObject)) {
            return value;
        }
        throw JException('IllegalArgumentException', this.ERROR_EXPECTED_OBJECT_PREFIX + name);
    }
    

    List<List<int>?> toPoints(BasicArrayList pointVector) {
        if (pointVector.size() == 0) {
            return this.EMPTY_POINTS;
        }
        final List<List<int>?> points = List<List<int>>.generate(pointVector.size(), (_) => List<int>.filled(2, 0));
        for (int index = 0; index < pointVector.size(); index++) {
            final List<int> point = (pointVector.get(index) as List<int>);
            points[index] = point;
        }
        return points;
    }
    

    static void main(List<String?> args) {
        final String svgAsJson = "{\"svg\": {\n" + "    \"rect\": {\n" + "        \"width\": 20,\n" + "        \"fill\": \"#008c00\",\n" + "        \"height\": 20\n" + "    },\n" + "    \"xmlns\": \"http://www.w3.org/2000/svg\",\n" + "    \"width\": 20,\n" + "    \"height\": 20\n" + "}}\n";
        final List<List<int>?> points = SVGAsJSONSimpleLoader.getInstance().load(svgAsJson);
        final StringMaker stringBuilder = StringMaker();
        final int size = points.length;
        for (int index = 0; index < size; index++) {
            final int size2 = points[index]!.length;
            for (int index2 = 0; index2 < size2; index2++) {
                stringBuilder.appendint(points[index]![index2]);
                stringBuilder.append(CommonSeps.getInstance().COMMA);
            }
        }
        JSystem.println(jstr(stringBuilder.toString()));
    }
}

