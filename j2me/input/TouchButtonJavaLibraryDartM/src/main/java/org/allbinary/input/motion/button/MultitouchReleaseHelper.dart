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
// package org.allbinary.input.motion.button

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/input/event/GameKeyEvent.dart';
import 'package:allbinary/org/allbinary/input/motion/button/ReleaseHelper.dart';
import 'package:allbinary/org/allbinary/input/motion/button/TouchButtonRecognizer.dart';
import 'package:allbinary/org/allbinary/input/motion/button/CancelTouchButtonInputFactory.dart';
import 'package:allbinary/org/allbinary/input/motion/button/TouchButtonInput.dart';

class MultitouchReleaseHelper extends ReleaseHelper {
    

    MultitouchReleaseHelper(TouchButtonRecognizer touchButtonRecognizer) : super(touchButtonRecognizer) {
        
    }
    

    @override
    void release(covariant TouchButtonInput touchButtonInput, int deviceId) {
        final TouchButtonInput cancelTouchButtonInput = CancelTouchButtonInputFactory.getInstance().getCancel(touchButtonInput);
        late TouchButtonInput nextTouchButtonInput;
        late GameKeyEvent gameKeyEvent;
        for (int index = (this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.size() - 1).toInt(); index >= 0; index--) {
            nextTouchButtonInput = this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.get(index);
            if (identical(cancelTouchButtonInput, nextTouchButtonInput)) {
                gameKeyEvent = nextTouchButtonInput.getGameKeyEvent();
                this.touchButtonRecognizer.upGameKeyEventHandler.fireEvent(gameKeyEvent);
                this.touchButtonRecognizer.upGameKeyEventHandler.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent);
                this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.removeAt(index);
            }
        }
    }
}

