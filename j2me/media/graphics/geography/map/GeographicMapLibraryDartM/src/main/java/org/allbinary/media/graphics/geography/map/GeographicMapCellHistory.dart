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
// package org.allbinary.media.graphics.geography.map

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Font.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/java/bool/BooleanFactory.dart';
import 'package:allbinary/org/allbinary/animation/Animation.dart';
import 'package:allbinary/org/allbinary/animation/AnimationBehavior.dart';
import 'package:allbinary/org/allbinary/animation/text/TextAnimation.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/graphics/font/MyFontProcessor.dart';
import 'package:allbinary/org/allbinary/graphics/font/UpdateMyFontInterface.dart';
import 'package:allbinary/org/allbinary/graphics/font/UpdateMyFontProcessor.dart';
import 'package:allbinary/org/allbinary/logic/math/BasicDecimal.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';

class GeographicMapCellHistory implements UpdateMyFontInterface {
    static final List<GeographicMapCellHistory?> NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = List<GeographicMapCellHistory?>.filled(0, null);
    late LogUtil logUtil;
    late BooleanFactory booleanFactory;
    dynamic list;
    late BasicArrayList visitedList;
    late String MISSED_INFO;
    late Animation animation;
    late MyFontProcessor myFontProcessor;
    int totalVisited = 0;
    int halfWidth = 0;
    int fontHeight = 0;
    int RED = 0;

    // Java field initializers run after the base constructor
    void initFieldsGeographicMapCellHistory() {
    this.logUtil = LogUtil.getInstance();
    this.booleanFactory = BooleanFactory.getInstance();
    
    
    this.MISSED_INFO = "Missed";
    this.animation = TextAnimation(this.MISSED_INFO, AnimationBehavior.getInstance());
    this.myFontProcessor = UpdateMyFontProcessor(this);
    this.totalVisited = 0;
    this.halfWidth = 0;
    this.fontHeight = 0;
    this.RED = BasicColorFactory.getInstance().RED.intValue();
    }
    

    GeographicMapCellHistory() {
        this.initFieldsGeographicMapCellHistory();
        this.list = BasicArrayListD();
        this.visitedList = BasicArrayListD();
        this.init();
    }
    

    @override
    void updateMeasurement(covariant Graphics graphics) {
        final Font font = graphics.getFont();
        this.fontHeight = font.getHeight();
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    int getTotalVisited() {
        return this.totalVisited;
    }
    

    int getTotalNotVisited() {
        return (this.getSize() - this.totalVisited) as int;
    }
    

    int getSize() {
        return this.list.size();
    }
    

    void trackAll(BasicArrayList list) {
        final int size = list.size();
        this.list.ensureCapacity(size);
        this.visitedList.ensureCapacity(size);
        late GeographicMapCellPosition geographicMapCellPosition;
        for (int index = 0; index < size; index++) {
            geographicMapCellPosition = (list.get(index) as GeographicMapCellPosition);
            this.track(geographicMapCellPosition);
        }
    }
    

    void track(GeographicMapCellPosition geographicMapCellPosition) {
        if (!this.list.contains(geographicMapCellPosition)) {
            this.list.add(geographicMapCellPosition);
            this.visitedList.add(this.booleanFactory.FALSE);
        }
    }
    

    BasicArrayList getTracked() {
        return this.list;
    }
    

    BasicArrayList getVisited() {
        return this.visitedList;
    }
    

    GeographicMapCellPosition getAfterIfNotLast(GeographicMapCellPosition geographicMapCellPosition) {
        final BasicArrayList localList = this.list;
        final int index = localList.indexOf(geographicMapCellPosition);
        if (localList.size() > index + 1) {
            return (localList.get(index + 1) as GeographicMapCellPosition);
        }
        return geographicMapCellPosition;
    }
    

    GeographicMapCellPosition getFirstUnvisited() {
        final BasicArrayList localList = this.list;
        final BasicArrayList localVisitedList = this.visitedList;
        final int size = localVisitedList.size();
        late bool value;
        for (int index = 0; index < size; index++) {
            value = (this.visitedList.get(index) as bool);
            if (value == this.booleanFactory.FALSE) {
                return (localList.get(index) as GeographicMapCellPosition);
            }
        }
        return (localList.get(0) as GeographicMapCellPosition);
    }
    

    int getFirstUnvisitedIndex() {
        BasicArrayList localVisitedList = this.visitedList;
        int size = localVisitedList.size();
        late bool value;
        for (int index = 0; index < size; index++) {
            value = (this.visitedList.get(index) as bool);
            if (value == this.booleanFactory.FALSE) {
                return index;
            }
        }
        return 0;
    }
    

    BasicArrayList getInPathButNotTracked(BasicArrayList pathList) {
        final BasicArrayList inPathButNotTrackedList = BasicArrayListD();
        final BasicArrayList localList = this.list;
        final int size = pathList.size();
        late GeographicMapCellPosition geographicMapCellPosition;
        for (int index = 0; index < size; index++) {
            geographicMapCellPosition = (pathList.get(index) as GeographicMapCellPosition);
            if (!localList.contains(geographicMapCellPosition)) {
                inPathButNotTrackedList.add(geographicMapCellPosition);
            }
        }
        return inPathButNotTrackedList;
    }
    

    bool isVisited(GeographicMapCellPosition geographicMapCellPosition) {
        int index = this.list.indexOf(geographicMapCellPosition);
        if (index != -1) {
            bool value = (this.visitedList.get(index) as bool);
            if (value == this.booleanFactory.TRUE) {
                return true;
            }
        } else {
        }
        return false;
    }
    

    bool visit(GeographicMapCellPosition geographicMapCellPosition) {
        final int index = this.list.indexOf(geographicMapCellPosition);
        late bool value;
        if (index != -1) {
            value = (this.visitedList.get(index) as bool);
            bool TRUE = this.booleanFactory.TRUE;
            if (!identical(value, TRUE)) {
                this.visitedList.set(index, TRUE);
                this.totalVisited++;
                return true;
            }
        } else {
        }
        return false;
    }
    

    bool isAllVisited() {
        if (this.totalVisited == this.getSize() - 1) {
            return true;
        } else {
            return false;
        }
    }
    

    bool isAllVisited2() {
        if (this.totalVisited == this.getSize()) {
            return true;
        } else {
            return false;
        }
    }
    

    bool isPortionVisited(BasicDecimal basicDecimal) {
        final int size = this.getSize();
        final int numberRequired = (size << basicDecimal.getScaledFactor()) ~/ (basicDecimal.getUnscaled()).toSigned(32);
        final int numberNotVisited = (this.getSize() - 1 - this.totalVisited).toInt();
        if (size - numberNotVisited > numberRequired) {
            return true;
        } else {
            return false;
        }
    }
    

    void reset() {
        final BasicArrayList localVisitedList = this.visitedList;
        final bool localFalseBoolean = this.booleanFactory.FALSE;
        int size = localVisitedList.size();
        for (int index = size - 1; index >= 0; index--) {
            localVisitedList.set(index, localFalseBoolean);
        }
        this.totalVisited = 0;
    }
    

    void paintNotVisitedRelativeToPoint(Graphics graphics, AllBinaryTiledLayer tiledLayer, GPoint point) {
        final int x = (point.getX() - tiledLayer.getXP()).toInt();
        final int y = (point.getY() - tiledLayer.getYP()).toInt();
        if (this.halfWidth == 0) {
            this.halfWidth = (graphics.getFont().stringWidth(this.MISSED_INFO) >> 1);
        }
        final int height = 2 * this.fontHeight;
        this.animation.paintXY(graphics, x + this.halfWidth, y + (height));
    }
    

    void paintNotVisited(Graphics graphics, BasicGeographicMap geographicMapInterface) {
        try {
            this.myFontProcessor.process(graphics);
            graphics.setColor(this.RED);
            final BasicArrayList localVisitedList = this.visitedList;
            final int size = localVisitedList.size();
            late GeographicMapCellPosition geographicMapCellPosition;
            late bool isCellVisitedBoolean;
            for (int index = size; --index >= 0; ) {
                geographicMapCellPosition = (this.list.get(index) as GeographicMapCellPosition);
                isCellVisitedBoolean = (localVisitedList.get(index) as bool);
                if (!isCellVisitedBoolean) {
                    this.paintNotVisitedRelativeToPoint(graphics, geographicMapInterface.getAllBinaryTiledLayer(), geographicMapCellPosition.getPoint());
                }
            }
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            final CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "paintNotVisited", e);
            }
        }
    }
    

    void init() {
        this.list.clear();
        this.visitedList.clear();
        this.totalVisited = 0;
    }
}

