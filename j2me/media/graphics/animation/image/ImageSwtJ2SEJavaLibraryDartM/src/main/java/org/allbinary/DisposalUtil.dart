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
// package org.allbinary

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/eclipse/swt/graphics/Resource.dart';
import 'package:allbinary/org/microemu/device/swt/SwtMutableImage.dart';

class DisposalUtil {
    static final DisposalUtil instance = DisposalUtil();
    late CommonStrings commonStrings;

    // Java field initializers run after the base constructor
    void initFieldsDisposalUtil() {
    this.commonStrings = CommonStrings.getInstance();
    }

    DisposalUtil() {
        this.initFieldsDisposalUtil();
    }
    

    static DisposalUtil getInstance() {
        return DisposalUtil.instance;
    }
    

    void disposeImage(dynamic image) {
        if (image == null) {
            return;
        }
        if (image.isMutable()) {
            final SwtMutableImage mutableImage = ((image as dynamic) as SwtMutableImage);
            this.disposeResource((mutableImage.getImage() as Resource));
        } else {
        }
    }
    

    void disposeResource(Resource resource) {
        if (!resource.isDisposed()) {
            JSystem.println(jstr(this.commonStrings.CLOSE));
            resource.dispose();
        }
    }
}

