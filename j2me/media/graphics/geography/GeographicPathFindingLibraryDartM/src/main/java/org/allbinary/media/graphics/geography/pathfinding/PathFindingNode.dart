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
// package org.allbinary.media.graphics.geography.pathfinding

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/string/CommonLabels.dart';

class PathFindingNode {
    late Object parent;
    dynamic geographicMapCellPosition;

    // Java field initializers run after the base constructor
    void initFieldsPathFindingNode() {
    this.parent = NullUtil.getInstance().NULL_OBJECT;
    this.geographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    

    PathFindingNode(dynamic parent, GeographicMapCellPosition geographicMapCellPosition) {
        this.initFieldsPathFindingNode();
        this.parent = parent;
        this.setGeographicMapCellPositionP(geographicMapCellPosition);
        if (this.geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            throw JException('Exception', "No GeographicMapCellPosition");
        }
    }
    

    PathFindingNode getParentP() {
        return (this.parent as PathFindingNode);
    }
    

    void setGeographicMapCellPositionP(GeographicMapCellPosition geographicMapCellPosition) {
        this.geographicMapCellPosition = geographicMapCellPosition;
    }
    

    @override
    String toString() {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(jClassName(this));
        stringBuffer.append(CommonLabels.getInstance().COLON_SEP);
        stringBuffer.append(" Path: ");
        stringBuffer.append(this.geographicMapCellPosition.toString());
        PathFindingNode pathFindingNode = this.getParentP();
        while (pathFindingNode != null) {
            stringBuffer.append(pathFindingNode.geographicMapCellPosition.toString());
            stringBuffer.append(CommonSeps.getInstance().SPACE);
            pathFindingNode = pathFindingNode.getParentP();
        }
        return stringBuffer.toString();
    }
}

