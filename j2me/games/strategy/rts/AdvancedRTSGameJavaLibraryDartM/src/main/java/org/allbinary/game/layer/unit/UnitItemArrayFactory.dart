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
// package org.allbinary.game.layer.unit

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/javax/microedition/lcdui/ImageItem.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSGameStrings.dart';
import 'package:allbinary/org/allbinary/game/layer/item/LayerInterfaceFactoryImageItem.dart';
import 'package:allbinary/org/allbinary/game/layer/item/RTSLayerTextAnimation.dart';
import 'package:allbinary/org/allbinary/game/layer/resources/BasicGameResources.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/FlagGameResources.dart';
import 'package:allbinary/org/allbinary/graphics/form/item/ABCustomItem.dart';
import 'package:allbinary/org/allbinary/image/GameFeatureImageCacheFactory.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/animation/Animation.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/graphics/form/item/CustomItemUtil.dart';
import 'package:allbinary/org/allbinary/graphics/form/item/ItemArraySingletonFactoryInterface.dart';
import 'package:allbinary/org/allbinary/image/ImageCache.dart';
import 'package:allbinary/org/allbinary/layer/LayerInterfaceFactoryInterface.dart';

class UnitItemArrayFactory implements ItemArraySingletonFactoryInterface {
    static final List<ABCustomItem?> ITEMS = CustomItemUtil.getInstance().CUSTOM_ITEM_ARRAY;
    late CommonSeps commonSeps;
    late BasicColor basicColor;
    late List<BasicGameResources?> resources;

    // Java field initializers run after the base constructor
    void initFieldsUnitItemArrayFactory() {
    this.commonSeps = CommonSeps.getInstance();
    this.basicColor = BasicColorFactory.getInstance().WHITE;
    
    }
    

    UnitItemArrayFactory(List<BasicGameResources?> resources) {
        this.initFieldsUnitItemArrayFactory();
        this.resources = resources;
    }
    

    ABCustomItem createFlagItem(FlagGameResources flagResources, LayerInterfaceFactoryInterface layerInterfaceFactoryInterface) {
        String name = flagResources.NAME;
        int index = JString.indexOf(name, this.commonSeps.SPACE);
        if (index >= 0) {
            name = name.substring(index);
        }
        return this.createNamedFlagItem(flagResources, name, layerInterfaceFactoryInterface);
    }
    

    ABCustomItem createNamedFlagItem(FlagGameResources flagResources, String name, LayerInterfaceFactoryInterface layerInterfaceFactoryInterface) {
        final ImageCache IMAGE_CACHE = GameFeatureImageCacheFactory.getInstance();
        final Image image = IMAGE_CACHE.getWithKey(flagResources.RESOURCE_ICON);
        final ABCustomItem item = LayerInterfaceFactoryImageItem(name, image, ImageItem.LAYOUT_DEFAULT, flagResources.NAME, this.basicColor, <Animation?>[RTSLayerTextAnimation(RTSGameStrings.getInstance().DRAGGABLE, image)], layerInterfaceFactoryInterface);
        return item;
    }
    

    @override
    List<ABCustomItem?> getItems() {
        return UnitItemArrayFactory.ITEMS;
    }
    

    List<BasicGameResources?> getResources() {
        return this.resources;
    }
    

    int indexOf(BasicGameResources basicGameResources) {
        for (int index = this.resources.length - 1; index >= 0; index--) {
            if (identical(this.resources[index]!, basicGameResources)) {
                return index;
            }
        }
        return -1;
    }
}

