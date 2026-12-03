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
// package org.allbinary.game.layer.waypoint

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/resources/BasicGameResources.dart';
import 'package:allbinary/org/allbinary/game/layer/resources/GameGraphicsResourceUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';

class FlagGameResources extends BasicGameResources {
    static const String ICON = "_icon";
    static const String BUILD = "_build";
    static const String DESTROY = "_destroy";
    static final String ICON_BUILD = "_icon" + FlagGameResources.BUILD;
    late String NAME;
    late String RESOURCE_ICON_ANIMATION;
    late String RESOURCE_ICON_BUILD;
    late String RESOURCE_ICON;
    late String ICON_SIZE;

    // Java field initializers run after the base constructor
    void initFieldsFlagGameResources() {
    this.NAME = StringUtil.getInstance().EMPTY_STRING;
    this.RESOURCE_ICON_ANIMATION = StringUtil.getInstance().EMPTY_STRING;
    this.RESOURCE_ICON_BUILD = StringUtil.getInstance().EMPTY_STRING;
    this.RESOURCE_ICON = StringUtil.getInstance().EMPTY_STRING;
    this.ICON_SIZE = "_64_by_64.png";
    }
    

    FlagGameResources() {
        this.initFieldsFlagGameResources();
    }
    

    @override
    void append(covariant String ROOT, dynamic sizeString) {
        super.append(ROOT, sizeString);
        String string = GameGraphicsResourceUtil.getInstance().getName();
        BasicGameResources.stringBuffer.delete(0, BasicGameResources.stringBuffer.length());
        BasicGameResources.stringBuffer.append(ROOT);
        BasicGameResources.stringBuffer.append(FlagGameResources.DESTROY);
        BasicGameResources.stringBuffer.append(string);
        BasicGameResources.stringBuffer.append(sizeString);
        this.RESOURCE_DESTROY = BasicGameResources.stringBuffer.toString();
        BasicGameResources.stringBuffer.delete(0, BasicGameResources.stringBuffer.length());
        BasicGameResources.stringBuffer.append(FlagGameResources.ICON);
        BasicGameResources.stringBuffer.append(ROOT);
        this.RESOURCE_ICON_ANIMATION = BasicGameResources.stringBuffer.toString();
        BasicGameResources.stringBuffer.delete(0, BasicGameResources.stringBuffer.length());
        BasicGameResources.stringBuffer.append(ROOT);
        BasicGameResources.stringBuffer.append(FlagGameResources.ICON);
        BasicGameResources.stringBuffer.append(string);
        BasicGameResources.stringBuffer.append(this.ICON_SIZE);
        this.RESOURCE_ICON = BasicGameResources.stringBuffer.toString();
        BasicGameResources.stringBuffer.delete(0, BasicGameResources.stringBuffer.length());
        BasicGameResources.stringBuffer.append(ROOT);
        BasicGameResources.stringBuffer.append(FlagGameResources.ICON_BUILD);
        BasicGameResources.stringBuffer.append(string);
        BasicGameResources.stringBuffer.append(this.ICON_SIZE);
        this.RESOURCE_ICON_BUILD = BasicGameResources.stringBuffer.toString();
    }
}

