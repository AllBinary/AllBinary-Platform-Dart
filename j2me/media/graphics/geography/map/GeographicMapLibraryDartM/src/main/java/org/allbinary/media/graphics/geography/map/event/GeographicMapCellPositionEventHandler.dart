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
// package org.allbinary.media.graphics.geography.map.event

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/game/layer/geographic/map/MiniMapLayer.dart';
import 'package:allbinary/org/allbinary/logic/util/event/AllBinaryEventObject.dart';
import 'package:allbinary/org/allbinary/logic/util/event/EventListenerInterface.dart';
import 'package:allbinary/org/allbinary/logic/util/event/EventStrings.dart';
import 'package:allbinary/org/allbinary/logic/util/event/handler/BasicEventHandler.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEvent.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventListenerInterface.dart';

class GeographicMapCellPositionEventHandler extends BasicEventHandler {
    static GeographicMapCellPositionEventHandler instance = GeographicMapCellPositionEventHandler();
    late BasicArrayList list;

    // Java field initializers run after the base constructor
    void initFieldsGeographicMapCellPositionEventHandler() {
    this.list = BasicArrayListD();
    }
    

    static GeographicMapCellPositionEventHandler getInstance() {
        return GeographicMapCellPositionEventHandler.instance;
    }
    

    GeographicMapCellPositionEventHandler() {
        this.initFieldsGeographicMapCellPositionEventHandler();
    }
    

    void addListener(MiniMapLayer miniMapLayer) {
        if (!this.list.contains(miniMapLayer)) {
            this.list.add(miniMapLayer);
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
    void fireEvent(covariant AllBinaryEventObject eventObject) {
        for (int index = this.list.size(); --index >= 0; ) {
            try {
                MiniMapLayer miniMapLayer = (this.list.get(index) as MiniMapLayer);
                miniMapLayer.onGeographicMapCellPositionEvent(((eventObject as dynamic) as GeographicMapCellPositionEvent));
            } catch (jcaught) {
                {
                    final dynamic e = jcaught;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
                }
            }
        }
        super.fireEvent(eventObject);
    }
    

    void fireRemoveEvent(AllBinaryEventObject eventObject) {
        BasicArrayList list = this.eventListenerInterfaceList;
        for (int index = this.list.size(); --index >= 0; ) {
            try {
                MiniMapLayer miniMapLayer = (this.list.get(index) as MiniMapLayer);
                miniMapLayer.onRemoveGeographicMapCellPositionEvent(((eventObject as dynamic) as GeographicMapCellPositionEvent));
            } catch (jcaught) {
                {
                    final dynamic e = jcaught;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
                }
            }
        }
        late EventListenerInterface eventListenerInterface;
        late GeographicMapCellPositionEventListenerInterface geographicMapCellPositionEventListenerInterface;
        final int size = list.size();
        for (int index = 0; index < size; index++) {
            try {
                eventListenerInterface = (list.get(index) as EventListenerInterface);
                geographicMapCellPositionEventListenerInterface = ((eventListenerInterface as GeographicMapCellPositionEventListenerInterface));
                geographicMapCellPositionEventListenerInterface.onRemoveGeographicMapCellPositionEvent(((eventObject as dynamic) as GeographicMapCellPositionEvent));
            } catch (jcaught) {
                {
                    final dynamic e = jcaught;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
                }
            }
        }
    }
    

    @override
    void process(covariant AllBinaryEventObject eventObject, covariant EventListenerInterface eventListenerInterface) {
        GeographicMapCellPositionEventListenerInterface geographicMapCellPositionEventListenerInterface = (((eventListenerInterface as dynamic) as GeographicMapCellPositionEventListenerInterface));
        geographicMapCellPositionEventListenerInterface.onGeographicMapCellPositionEvent(((eventObject as dynamic) as GeographicMapCellPositionEvent));
    }
}

