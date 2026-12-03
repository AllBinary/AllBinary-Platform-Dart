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
// package org.allbinary.midlet

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/canvas/Processor.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/ClientInformationFactory.dart';
import 'package:allbinary/org/allbinary/thread/PrimaryThreadPool.dart';
import 'package:allbinary/org/allbinary/thread/ThreadPool.dart';
import 'package:allbinary/org/allbinary/midlet/AllBinaryMidlet.dart';
import 'package:allbinary/org/allbinary/midlet/MidletExitProcessorFactory.dart';
import 'package:allbinary/org/allbinary/midlet/ExitRunnable.dart';

//SWTForJ2ME
class ProgressMidlet extends AllBinaryMidlet {
    late LogUtil logUtil_jfield;
    late AbeClientInformationInterface abeClientInformation;

    // Java field initializers run after the base constructor
    void initFieldsProgressMidlet() {
    this.logUtil_jfield = LogUtil.getInstance();
    
    }
    

    ProgressMidlet(ClientInformationFactory clientInformationFactory) {
        this.initFieldsProgressMidlet();
        this.preInit();
        this.abeClientInformation = clientInformationFactory.getInstance();
    }
    

    void preInit() {
    }
    

    void exitProgress(bool isProgress) {
        final Processor processor = MidletExitProcessorFactory.getInstance().getExitInstance(this);
        try {
            ThreadPool primaryThreadPool = PrimaryThreadPool.getInstance();
            Runnable runnable = ExitRunnable(this, processor, isProgress);
            primaryThreadPool.runTask(runnable);
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            this.logUtil_jfield.put(this.commonStrings.EXCEPTION, this, "exit", e);
            try {
                processor.process();
            } catch (jcaught) {
                {
                    final dynamic e2 = jcaught;
                this.logUtil_jfield.put(this.commonStrings.EXCEPTION, this, "exit", e);
                }
            }
            }
        }
    }
}

