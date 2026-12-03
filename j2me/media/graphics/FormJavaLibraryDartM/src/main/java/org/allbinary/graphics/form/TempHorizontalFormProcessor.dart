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
// package org.allbinary.graphics.form

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/canvas/Processor.dart';
import 'package:allbinary/org/allbinary/graphics/form/ScrollCurrentSelectionForm.dart';

class TempHorizontalFormProcessor extends Processor {
    late ScrollCurrentSelectionForm scrollCurrentSelectionForm;

    // Java field initializers run after the base constructor
    void initFieldsTempHorizontalFormProcessor() {
    
    }
    

    TempHorizontalFormProcessor(ScrollCurrentSelectionForm scrollCurrentSelectionForm) {
        this.initFieldsTempHorizontalFormProcessor();
        this.scrollCurrentSelectionForm = scrollCurrentSelectionForm;
    }
    

    @override
    void process() {
        this.scrollCurrentSelectionForm.processTempHorizontalForm();
        this.scrollCurrentSelectionForm.processor = Processor.getInstance();
    }
}

