/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.media.audio

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/sound/sampled/sampled.dart';
import 'package:allbinary/org/allbinary/media/audio/NullJ2SEControl.dart';
import 'package:allbinary/org/allbinary/media/audio/NullAudioFormat.dart';

class NullClip implements Clip {
    static final NullJ2SEControl NULL_CONTROL = NullJ2SEControl(BooleanControl.Type.MUTE);
    

    void open([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone, dynamic p3 = jnone]) {
        if (!identical(p3, jnone) && p0 is AudioFormat && jIsList(p1) && p2 is int && p3 is int) {
            this.open$4(p0, p1, p2, p3);
            return;
        }
        if (!identical(p0, jnone) && identical(p1, jnone) && p0 is AudioInputStream) {
            this.open$1(p0);
            return;
        }
        if (identical(p0, jnone)) {
            this.open$0();
            return;
        }
        throw JException('NoSuchMethodError', 'open');
    }

    void open$4(covariant AudioFormat format, covariant List<int> data, int offset, int bufferSize) {
    }
    

    void open$1(covariant AudioInputStream stream) {
    }
    

    @override
    int getFrameLength() {
        return 0;
    }
    

    @override
    int getMicrosecondLength() {
        return 0;
    }
    

    @override
    void setFramePosition(int frames) {
    }
    

    @override
    void setMicrosecondPosition(int microseconds) {
    }
    

    @override
    void setLoopPoints(int start, int end) {
    }
    

    @override
    void loop(int count) {
    }
    

    @override
    void drain() {
    }
    

    @override
    void flush() {
    }
    

    @override
    void start() {
    }
    

    @override
    void stop() {
    }
    

    @override
    bool isRunning() {
        return false;
    }
    

    @override
    bool isActive() {
        return false;
    }
    

    @override
    AudioFormat getFormat() {
        return NullAudioFormat.NULL_AUDIO_FORMAT;
    }
    

    @override
    int getBufferSize() {
        return 0;
    }
    

    @override
    int available() {
        return 0;
    }
    

    @override
    int getFramePosition() {
        return 0;
    }
    

    @override
    int getLongFramePosition() {
        return 0;
    }
    

    @override
    int getMicrosecondPosition() {
        return 0;
    }
    

    @override
    double getLevel() {
        return 0.0;
    }
    

    @override
    Info getLineInfo() {
        return Info(jClassName(this), NullAudioFormat.NULL_AUDIO_FORMAT);
    }
    

    void open$0() {
    }
    

    @override
    void close() {
    }
    

    @override
    bool isOpen() {
        return false;
    }
    

    @override
    List<Control?> getControls() {
        return List<Control?>.filled(0, null);
    }
    

    @override
    bool isControlSupported(covariant Type control) {
        return false;
    }
    

    @override
    Control getControl(covariant Type control) {
        return NullClip.NULL_CONTROL;
    }
    

    @override
    void addLineListener(covariant LineListener listener) {
    }
    

    @override
    void removeLineListener(covariant LineListener listener) {
    }
}

