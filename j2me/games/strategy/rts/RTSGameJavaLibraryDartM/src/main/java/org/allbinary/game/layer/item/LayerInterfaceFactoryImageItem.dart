/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer.item

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/graphics/form/item/ABCustomImageItem.dart';
import 'package:allbinary/org/allbinary/animation/Animation.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/layer/LayerInterfaceFactoryInterface.dart';

class LayerInterfaceFactoryImageItem extends ABCustomImageItem {
    late List<Animation?> animationArray;
    late LayerInterfaceFactoryInterface layerInterfaceFactoryInterface;

    // Java field initializers run after the base constructor
    void initFieldsLayerInterfaceFactoryImageItem() {
    
    
    }
    

    LayerInterfaceFactoryImageItem(String label, Image img, int layout, String altText, BasicColor basicColor, List<Animation?> animationArray, LayerInterfaceFactoryInterface layerInterfaceFactoryInterface) : super(label, img, layout, altText, basicColor, 0) {
        this.initFieldsLayerInterfaceFactoryImageItem();
        
        this.animationArray = animationArray;
        this.layerInterfaceFactoryInterface = layerInterfaceFactoryInterface;
    }
    

    LayerInterfaceFactoryInterface getLayerInterfaceFactoryInterface() {
        return this.layerInterfaceFactoryInterface;
    }
    

    @override
    void paintXY(covariant Graphics graphics, int x, int y) {
        super.paintXY(graphics, x, y);
        for (int index = this.animationArray.length; --index >= 0; ) {
            this.animationArray[index]!.paintXY(graphics, x, y);
        }
    }
}

