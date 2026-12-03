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
import 'package:allbinary/org/allbinary/graphics/form/item/ABCustomItem.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/graphics/form/FormTypeFactory.dart';
import 'package:allbinary/org/allbinary/graphics/form/ItemPaintableFactory.dart';
import 'package:allbinary/org/allbinary/graphics/form/ScrollCurrentSelectionForm.dart';

class PreGameScrollSelectionForm extends ScrollCurrentSelectionForm {
    

    PreGameScrollSelectionForm(String title, List<ABCustomItem?> items, ItemPaintableFactory formPaintableFactory, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor) : super(title, items, formPaintableFactory, 0, 3, false, backgroundBasicColor, foregroundBasicColor) {
        
    }
    

    @override
    void init([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p0, jnone) && identical(p1, jnone) && p0 is Rectangle) {
            this.init$1(p0);
            return;
        }
        if (!identical(p1, jnone) && p0 is Rectangle) {
            this.init$2(p0, p1);
            return;
        }
        throw JException('NoSuchMethodError', 'init');
    }

    dynamic init$2(covariant dynamic p0, covariant dynamic p1) {
        return super.init(p0, p1);
    }

    void init$1(Rectangle rectangle) {
        super.init(rectangle, FormTypeFactory.getInstance().TEMP_HORIZONTAL_FORM);
    }
}

