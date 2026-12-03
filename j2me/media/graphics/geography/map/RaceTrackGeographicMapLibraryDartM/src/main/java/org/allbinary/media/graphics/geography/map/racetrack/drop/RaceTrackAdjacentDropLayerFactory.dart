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
// package org.allbinary.media.graphics.geography.map.racetrack.drop

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListUtil.dart';
import 'package:allbinary/org/allbinary/layer/LayerInterfaceFactoryInterface.dart';

class RaceTrackAdjacentDropLayerFactory {
    static RaceTrackAdjacentDropLayerFactory DROP_LAYER_FACTORY = RaceTrackAdjacentDropLayerFactory();
    late BasicArrayList list;
    late BasicArrayListUtil basicArrayListUtil;

    // Java field initializers run after the base constructor
    void initFieldsRaceTrackAdjacentDropLayerFactory() {
    this.list = BasicArrayListD();
    this.basicArrayListUtil = BasicArrayListUtil.getInstance();
    }
    

    RaceTrackAdjacentDropLayerFactory() {
        this.initFieldsRaceTrackAdjacentDropLayerFactory();
    }
    

    void clear() {
        this.list.clear();
    }
    

    static RaceTrackAdjacentDropLayerFactory getInstance() {
        return RaceTrackAdjacentDropLayerFactory.DROP_LAYER_FACTORY;
    }
    

    int getSize() {
        return this.list.size();
    }
    

    LayerInterfaceFactoryInterface getRandomInstance() {
        return (this.basicArrayListUtil.getRandom(this.list) as LayerInterfaceFactoryInterface);
    }
    

    void add(dynamic layerInterfaceFactoryInterface) {
        this.list.add(layerInterfaceFactoryInterface);
    }
}

