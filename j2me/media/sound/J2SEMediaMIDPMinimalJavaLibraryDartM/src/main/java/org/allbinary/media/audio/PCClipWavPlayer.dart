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
// package org.allbinary.media.audio

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/thread/ARunnable.dart';
import 'package:allbinary/java/io/ByteArrayInputStream.dart';
import 'package:allbinary/java/io/InputStream.dart';
import 'package:allbinary/javax/microedition/media/Control.dart';
import 'package:allbinary/javax/microedition/media/MediaException.dart';
import 'package:allbinary/javax/microedition/media/PlayerListener.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/PreLogUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/thread/MusicThreadPool.dart';
import 'package:allbinary/javax/sound/sampled/sampled.dart' hide Control;
import 'package:allbinary/org/allbinary/media/audio/BasicPlayer.dart';
import 'package:allbinary/org/allbinary/media/audio/NullAudioFormat.dart';
import 'package:allbinary/org/allbinary/media/audio/NullClip.dart';
import 'package:allbinary/org/allbinary/media/audio/NullControl.dart';
import 'package:allbinary/org/allbinary/media/audio/BasicPlayer.dart';
import 'package:allbinary/org/allbinary/media/audio/BasicPlayer.dart';
import 'package:allbinary/org/allbinary/media/audio/BasicPlayer.dart';
import 'package:allbinary/org/allbinary/media/audio/BasicPlayer.dart';
import 'package:allbinary/org/allbinary/media/audio/BasicPlayer.dart';
import 'package:allbinary/org/allbinary/media/audio/BasicPlayer.dart';

class PCClipWavPlayer extends BasicPlayer implements LineListener {
    late LogUtil logUtil;
    late AudioInputStream audioInputStream;
    late Clip clip;

    // Java field initializers run after the base constructor
    void initFieldsPCClipWavPlayer() {
    this.logUtil = LogUtil.getInstance();
    
    
    }
    

    PCClipWavPlayer(InputStream inputStream) {
        this.initFieldsPCClipWavPlayer();
        AudioInputStream audioInputStream = AudioInputStream(ByteArrayInputStream(NullUtil.getInstance().NULL_BYTE_ARRAY), NullAudioFormat.NULL_AUDIO_FORMAT, 0);
        Clip clip = NullClip();
        try {
            audioInputStream = AudioSystem.getAudioInputStream(inputStream);
            clip = this.create(audioInputStream);
            if (clip == null) {
                this.logUtil.put("Clip was null", this, this.commonStrings.CONSTRUCTOR, JException('Exception', ''));
                throw JException('RuntimeException', '');
            }
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
        }
        this.audioInputStream = audioInputStream;
        this.clip = clip;
    }
    

    @override
    void close() {
        MusicThreadPool.getInstance().runTask(JPCClipWavPlayerAnon1((JPCClipWavPlayerAnon1 jthis) {
                try {
                    this.close2();
                } catch (jcaught) {
                    {
                        final dynamic e = jcaught;
                    PreLogUtil.putOE(this.commonStrings.EXCEPTION, jthis, this.commonStrings.PROCESS, e);
                    }
                }
            }));
    }
    

    void close2() {
        this.clip.drain();
        this.clip.flush();
        this.clip.close();
    }
    

    @override
    String getContentType() {
        return StringUtil.getInstance().EMPTY_STRING;
    }
    

    @override
    void start() {
        MusicThreadPool.getInstance().runTask(JPCClipWavPlayerAnon2((JPCClipWavPlayerAnon2 jthis) {
                try {
                    this.start2();
                } catch (jcaught) {
                    {
                        final dynamic e = jcaught;
                    PreLogUtil.putOE(this.commonStrings.EXCEPTION, jthis, this.commonStrings.PROCESS, e);
                    }
                }
            }));
    }
    

    void start2() {
        this.clip.setFramePosition(0);
        this.clip.loop(this.getLoopCount());
        this.clip.start();
        super.start();
    }
    

    Clip create(dynamic audioInputStream) {
        final Clip clip = AudioSystem.getClip();
        clip.addLineListener(this);
        clip.open(audioInputStream);
        return clip;
    }
    

    @override
    void stop() {
        MusicThreadPool.getInstance().runTask(JPCClipWavPlayerAnon3((JPCClipWavPlayerAnon3 jthis) {
                try {
                    this.stop2();
                } catch (jcaught) {
                    {
                        final dynamic e = jcaught;
                    PreLogUtil.putOE(this.commonStrings.EXCEPTION, jthis, this.commonStrings.PROCESS, e);
                    }
                }
            }));
    }
    

    void stop2() {
        this.clip.stop();
        super.stop();
    }
    

    @override
    Control getControl(covariant String controlType) {
        return NullControl();
    }
    

    @override
    List<Control?> getControls() {
        return List<Control?>.filled(0, null);
    }
    

    @override
    void setVolume(int leftVolume, int rightVolume) {
        this.setVolumeF(((leftVolume).toDouble()) / 100.0);
    }
    

    double getVolume() {
        final FloatControl masterGainFloatControl = (this.clip.getControl(FloatControl.Type.MASTER_GAIN) as FloatControl);
        return JMath.pow(10.0, masterGainFloatControl.getValue() / 20.0);
    }
    

    void setVolumeF(double volume) {
        if (volume < 0.0 || volume > 1.0) {
            throw JException('IllegalArgumentException', "Volume: " + jstr(volume));
        }
        final FloatControl masterGainFloatControl = (this.clip.getControl(FloatControl.Type.MASTER_GAIN) as FloatControl);
        masterGainFloatControl.setValue(20.0 * JMath.log10(volume));
    }
    

    @override
    int getDuration() {
        return this.clip.getMicrosecondLength() ~/ 1000;
    }
    

    @override
    void update(covariant LineEvent event) {
        if (event.getType().equals(LineEvent.Type.STOP)) {
            final int size = this.listenersList.size();
            for (int index = 0; index < size; index++) {
                PlayerListener listener = (this.listenersList.get(size) as PlayerListener);
                listener.playerUpdate(this, PlayerListener.END_OF_MEDIA, null);
            }
        }
    }
}

// The Java anonymous class of ARunnable: its methods call the closures of the creation site
class JPCClipWavPlayerAnon1 extends ARunnable {
    final Function jf_run_1;

    JPCClipWavPlayerAnon1(this.jf_run_1) : super();

    @override
    void run() {
        this.jf_run_1(this);
    }
}

// The Java anonymous class of ARunnable: its methods call the closures of the creation site
class JPCClipWavPlayerAnon2 extends ARunnable {
    final Function jf_run_1;

    JPCClipWavPlayerAnon2(this.jf_run_1) : super();

    @override
    void run() {
        this.jf_run_1(this);
    }
}

// The Java anonymous class of ARunnable: its methods call the closures of the creation site
class JPCClipWavPlayerAnon3 extends ARunnable {
    final Function jf_run_1;

    JPCClipWavPlayerAnon3(this.jf_run_1) : super();

    @override
    void run() {
        this.jf_run_1(this);
    }
}

