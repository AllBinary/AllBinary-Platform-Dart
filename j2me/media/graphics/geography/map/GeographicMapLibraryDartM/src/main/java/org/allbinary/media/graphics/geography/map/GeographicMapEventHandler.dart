/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayer.dart';
import 'package:allbinary/org/allbinary/logic/util/event/EventListenerInterface.dart';
import 'package:allbinary/org/allbinary/logic/util/event/handler/BasicEventHandler.dart';
import 'package:allbinary/org/allbinary/logic/util/event/EventStrings.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';

class GeographicMapEventHandler extends BasicEventHandler {
    static GeographicMapEventHandler instance = GeographicMapEventHandler();
    late BasicArrayList list;

    // Java field initializers run after the base constructor
    void initFieldsGeographicMapEventHandler() {
    this.list = BasicArrayListD();
    }
    

    static GeographicMapEventHandler getInstance() {
        return GeographicMapEventHandler.instance;
    }
    

    GeographicMapEventHandler() {
        this.initFieldsGeographicMapEventHandler();
    }
    

    void addListener(AllBinaryGameLayer gameLayer) {
        if (!this.list.contains(gameLayer)) {
            this.list.add(gameLayer);
        }
    }
    

    @override
    void removeAllListeners() {
        this.list.clear();
        super.removeAllListeners();
    }
    

    @override
    void removeListener(covariant EventListenerInterface eventListenerInterface) {
        this.list.remove(eventListenerInterface);
        super.removeListener(eventListenerInterface);
    }
    

    @override
    void fireEvent([dynamic p0 = jnone]) {
        if (identical(p0, jnone)) {
            this.fireEvent$0();
            return;
        }
        if (!identical(p0, jnone)) {
            this.fireEvent$1(p0);
            return;
        }
        throw JException('NoSuchMethodError', 'fireEvent');
    }

    dynamic fireEvent$1(dynamic p0) {
        return super.fireEvent(p0);
    }

    void fireEvent$0() {
        for (int index = this.list.size(); --index >= 0; ) {
            try {
                AllBinaryGameLayer gameLayer = (this.list.get(index) as AllBinaryGameLayer);
                gameLayer.move();
            } catch (jcaught) {
                {
                    final dynamic e = jcaught;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
                }
            }
        }
    }
}

