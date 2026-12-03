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
import 'package:allbinary/org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';

class ColorFromEventUtil {
    static final ColorFromEventUtil instance = ColorFromEventUtil();
    late BasicColor YELLOW;
    int COLOR_INT = 0;

    // Java field initializers run after the base constructor
    void initFieldsColorFromEventUtil() {
    this.YELLOW = BasicColorFactory.getInstance().YELLOW;
    this.COLOR_INT = this.YELLOW.intValue();
    }

    ColorFromEventUtil() {
        this.initFieldsColorFromEventUtil();
    }
    

    static ColorFromEventUtil getInstance() {
        return ColorFromEventUtil.instance;
    }
    

    BasicColor getForegroundColor(AllBinaryGameCanvas gameCanvasInterface) {
        BasicColor color = this.YELLOW;
        final GeographicMapCompositeInterface geographicMapCompositeInterface = (gameCanvasInterface.getLayerManager() as GeographicMapCompositeInterface);
        final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
        if (geographicMapInterface != null) {
            final BasicColor foregroundBasicColor = geographicMapInterface.getForegroundBasicColor();
            color = foregroundBasicColor;
        }
        return color;
    }
}

