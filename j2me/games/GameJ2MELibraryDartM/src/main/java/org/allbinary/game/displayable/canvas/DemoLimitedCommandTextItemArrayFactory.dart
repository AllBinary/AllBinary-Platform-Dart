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
// package org.allbinary.game.displayable.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/graphics/form/item/CommandTextItemArrayFactory.dart';
import 'package:allbinary/org/allbinary/graphics/form/item/LimitCommandsVisitor.dart';

class DemoLimitedCommandTextItemArrayFactory {
    static final DemoLimitedCommandTextItemArrayFactory instance = DemoLimitedCommandTextItemArrayFactory();
    late CommandTextItemArrayFactory commandTextItemArrayFactory;

    // Java field initializers run after the base constructor
    void initFieldsDemoLimitedCommandTextItemArrayFactory() {
    this.commandTextItemArrayFactory = CommandTextItemArrayFactory(LimitCommandsVisitor());
    }

    DemoLimitedCommandTextItemArrayFactory() {
        this.initFieldsDemoLimitedCommandTextItemArrayFactory();
    }
    

    static DemoLimitedCommandTextItemArrayFactory getInstance() {
        return DemoLimitedCommandTextItemArrayFactory.instance;
    }
    

    CommandTextItemArrayFactory getCommandTextItemArrayFactory() {
        return this.commandTextItemArrayFactory;
    }
}

