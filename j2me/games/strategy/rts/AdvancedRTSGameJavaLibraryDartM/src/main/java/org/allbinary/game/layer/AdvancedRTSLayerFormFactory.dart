/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/input/RTSLayerFormFactory.dart';
import 'package:allbinary/org/allbinary/graphics/form/item/ABCustomItem.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/graphics/form/ScrollSelectionForm.dart';
import 'package:allbinary/org/allbinary/graphics/form/item/ItemArraySingletonFactoryInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSScrollSelectionFormFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer.dart';

class AdvancedRTSLayerFormFactory extends RTSLayerFormFactory {
    late LogUtil logUtil;
    late ScrollSelectionForm scrollSelectionForm;

    // Java field initializers run after the base constructor
    void initFieldsAdvancedRTSLayerFormFactory() {
    this.logUtil = LogUtil.getInstance();
    
    }
    

    AdvancedRTSLayerFormFactory(String label, ItemArraySingletonFactoryInterface itemArrayFactoryInterface) {
        this.initFieldsAdvancedRTSLayerFormFactory();
        ScrollSelectionForm scrollSelectionForm = ScrollSelectionForm.getNullScrollSelectionForm();
        try {
            final List<ABCustomItem?> items = itemArrayFactoryInterface.getItems();
            scrollSelectionForm = RTSScrollSelectionFormFactory.getInstance2(label, items);
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            final CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            }
        }
        this.scrollSelectionForm = scrollSelectionForm;
    }
    

    @override
    ScrollSelectionForm getInstance1(covariant RTSLayer rtsLayer) {
        return this.scrollSelectionForm;
    }
}

