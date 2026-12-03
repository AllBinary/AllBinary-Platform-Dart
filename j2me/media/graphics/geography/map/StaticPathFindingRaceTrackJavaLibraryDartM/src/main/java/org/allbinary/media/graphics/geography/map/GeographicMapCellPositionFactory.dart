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
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/logic/StdUtil.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/util/ABHashtable.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';

class GeographicMapCellPositionFactory extends GeographicMapCellPositionBaseFactory {
    static final ABHashtable hashtable = StdUtil.getInstance().createHashtable();
    late LogUtil logUtil;

    // Java field initializers run after the base constructor
    void initFieldsGeographicMapCellPositionFactory() {
    this.logUtil = LogUtil.getInstance();
    }

    GeographicMapCellPositionFactory() {
        this.initFieldsGeographicMapCellPositionFactory();
    }
    

    @override
    BasicGeographicMapCellPositionFactory getInstance1(covariant BasicGeographicMap geographicMapInterface) {
        final CommonStrings commonStrings = CommonStrings.getInstance();
        final AllBinaryTiledLayer allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        dynamic geographicMapCellPositionFactoryCanBeNull = GeographicMapCellPositionFactory.hashtable.get(allBinaryTiledLayer.getDataId());
        if (geographicMapCellPositionFactoryCanBeNull == null) {
            this.logUtil.putF(StringMaker().append("Creating GeographicMapCellPositionFactory for TileLayer: ").appendint((allBinaryTiledLayer.getDataId()).toInt()).toString(), this, commonStrings.GET_INSTANCE);
            geographicMapCellPositionFactoryCanBeNull = BasicGeographicMapCellPositionFactory(geographicMapInterface);
            GeographicMapCellPositionFactory.hashtable.put(allBinaryTiledLayer.getDataId(), geographicMapCellPositionFactoryCanBeNull);
            return (geographicMapCellPositionFactoryCanBeNull as BasicGeographicMapCellPositionFactory);
        } else {
            this.logUtil.putF(StringMaker().append("Reusing GeographicMapCellPositionFactory for TileLayer: ").appendint((allBinaryTiledLayer.getDataId()).toInt()).toString(), this, commonStrings.GET_INSTANCE);
            return (geographicMapCellPositionFactoryCanBeNull as BasicGeographicMapCellPositionFactory);
        }
    }
    

    static ABHashtable getHashtable() {
        return GeographicMapCellPositionFactory.hashtable;
    }
}

