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
// package org.allbinary.input.motion.gesture.observer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/util/event/AllBinaryEventObject.dart';
import 'package:allbinary/org/allbinary/logic/util/event/EventListenerInterface.dart';
import 'package:allbinary/org/allbinary/logic/util/event/handler/BasicEventHandler.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/MotionGestureEvent.dart';

class ScrolledMotionGesturesHandler extends BasicEventHandler {
    static final ScrolledMotionGesturesHandler SINGLETON = ScrolledMotionGesturesHandler();
    

    static ScrolledMotionGesturesHandler getInstance() {
        return ScrolledMotionGesturesHandler.SINGLETON;
    }
    

    ScrolledMotionGesturesHandler() {
    }
    

    @override
    void process(covariant AllBinaryEventObject eventObject, covariant EventListenerInterface eventListenerInterface) {
        final BaseMotionGestureEventListener baseMotionGestureEventListener = ((eventListenerInterface as dynamic) as BaseMotionGestureEventListener);
        baseMotionGestureEventListener.onScrolledMotionGestureEvent(((eventObject as dynamic) as MotionGestureEvent));
    }
}

