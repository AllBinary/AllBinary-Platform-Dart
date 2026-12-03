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
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/PreLogUtil.dart';
import 'package:allbinary/org/allbinary/graphics/CellPosition.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/math/SmallIntegerSingletonFactory.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/PathData.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathGeneratorInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathCacheFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo.dart';

class StaticPathGenerator implements PathGeneratorInterface {
    late LogUtil logUtil;
    late BasicArrayListUtil basicArrayListUtil;

    // Java field initializers run after the base constructor
    void initFieldsStaticPathGenerator() {
    this.logUtil = LogUtil.getInstance();
    this.basicArrayListUtil = BasicArrayListUtil.getInstance();
    }
    

    StaticPathGenerator() {
        this.initFieldsStaticPathGenerator();
        PreLogUtil.put("Using Static Path Finding", this, CommonStrings.getInstance().CONSTRUCTOR);
    }
    

    void init(dynamic geographicMapInterface, int totalPaths) {
    }
    

    BasicArrayList getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList(BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory, BasicArrayList pathList) {
        final BasicArrayList list = BasicArrayListD();
        final int size = pathList.size();
        late CellPosition basicGeographicMapCellPosition;
        late GeographicMapCellPosition geographicMapCellPosition;
        for (int index = 0; index < size; index++) {
            basicGeographicMapCellPosition = (pathList.get(index) as CellPosition);
            geographicMapCellPosition = geographicMapCellPositionFactory.getAt(basicGeographicMapCellPosition.getColumn(), basicGeographicMapCellPosition.getRow());
            list.add(geographicMapCellPosition);
        }
        return list;
    }
    

    @override
    BasicArrayList createList(covariant BasicGeographicMap geographicMapInterface, covariant GeographicMapCellHistory geographicMapCellHistory, covariant PathFindingInfo pathFindingInfo, int totalPaths) {
        final CommonStrings commonStrings = CommonStrings.getInstance();
        try {
            final PathCacheFactory pathCacheFactory = PathCacheFactory.getInstance();
            final int mapIdInteger = geographicMapInterface.getAllBinaryTiledLayer().getDataId();
            BasicArrayList list = pathCacheFactory.getOrCreate(mapIdInteger);
            if (list == this.basicArrayListUtil.getImmutableInstance()) {
                list = BasicArrayListD();
                final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
                final BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
                final int id = (PathData.getInstance().OFFSET + (mapIdInteger).toInt()).toInt();
                final BasicArrayList basicList = pathCacheFactory.getOrCreate(smallIntegerSingletonFactory.getAt(id));
                final int size = basicList.size();
                late BasicArrayList pathList;
                for (int index = 0; index < size; index++) {
                    pathList = this.getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList(geographicMapCellPositionFactory, (basicList.get(index) as BasicArrayList));
                    list.add(pathList);
                }
                pathCacheFactory.add(mapIdInteger, list);
                pathCacheFactory.remove(smallIntegerSingletonFactory.getAt(id));
            }
            this.logUtil.putF(StringMaker().append("Using Cached Path(s): ").append(StringUtil.getInstance().toString1(list)).toString(), this, commonStrings.GET_INSTANCE);
            return list;
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            return BasicArrayListD();
            }
        }
    }
}

