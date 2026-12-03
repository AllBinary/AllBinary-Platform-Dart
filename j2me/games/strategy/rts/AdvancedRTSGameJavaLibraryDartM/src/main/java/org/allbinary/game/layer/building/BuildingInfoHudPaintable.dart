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
// package org.allbinary.game.layer.building

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Font.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/ag/layer/hud/basic/NumberStringHud.dart';
import 'package:allbinary/org/allbinary/game/ag/layer/hud/basic/NumberStringHudFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/SelectionHudPaintable.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/game/graphics/hud/BasicHudFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/NullPathFindingLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/graphics/font/MyFontProcessor.dart';
import 'package:allbinary/org/allbinary/logic/math/MathUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/building/BuildingLayer.dart';

class BuildingInfoHudPaintable extends SelectionHudPaintable {
    static final BuildingInfoHudPaintable instance = BuildingInfoHudPaintable();
    late LogUtil logUtil;
    late String HEALTH;
    late NumberStringHud productivityHud;
    late NumberStringHud efficiencyHud;
    late NumberStringHud healthHud;
    late NumberStringHud maxHealthHud;
    late PathFindingLayerInterface rtsLayer;
    int currentHealth = 0;

    // Java field initializers run after the base constructor
    void initFieldsBuildingInfoHudPaintable() {
    this.logUtil = LogUtil.getInstance();
    this.HEALTH = "Health:";
    
    
    
    
    this.rtsLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
    this.currentHealth = 0;
    }
    

    static BuildingInfoHudPaintable getInstance() {
        return BuildingInfoHudPaintable.instance;
    }
    

    BuildingInfoHudPaintable() {
        this.initFieldsBuildingInfoHudPaintable();
        final NumberStringHudFactory numberStringHudFactory = NumberStringHudFactory.getInstance();
        NumberStringHud productivityHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        NumberStringHud efficiencyHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        NumberStringHud healthHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        NumberStringHud maxHealthHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        try {
            final BasicHudFactory basicHudFactory = BasicHudFactory.getInstance();
            final BasicColor basicColor = this.getBasicColorP();
            final int textX = this.textX;
            final int y = this.y;
            productivityHud = BuildingNumberHud("Productivity:", 999, basicHudFactory, basicColor, textX, y, 1, 0, true);
            efficiencyHud = BuildingNumberHud("Efficiency:", 999, basicHudFactory, basicColor, textX, y, 2, 0, false);
            healthHud = BuildingNumberHud(this.HEALTH, 99999, basicHudFactory, basicColor, textX, y, 3, 0, true);
            maxHealthHud = BuildingNumberHud("/ ", 99999, basicHudFactory, basicColor, textX, y, 3, (this.HEALTH.length + 1).toInt(), false);
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            final CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            }
        }
        this.productivityHud = productivityHud;
        this.efficiencyHud = efficiencyHud;
        this.healthHud = healthHud;
        this.maxHealthHud = maxHealthHud;
    }
    

    @override
    void updateMeasurement(covariant Graphics graphics) {
        final Font font = graphics.getFont();
        final int totalLength = (this.HEALTH.length + MathUtil.getInstance().getTotalDigits(this.currentHealth)).toInt();
        this.maxHealthHud.setX(this.textX + MyFontProcessor.defaultStringWidth(font, totalLength));
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    @override
    void setBasicColorP(covariant BasicColor basicColor) {
        super.setBasicColorP(basicColor);
        this.productivityHud.setBasicColorP(basicColor);
        this.efficiencyHud.setBasicColorP(basicColor);
        this.healthHud.setBasicColorP(basicColor);
        this.maxHealthHud.setBasicColorP(basicColor);
    }
    

    @override
    void paint(covariant Graphics graphics) {
        super.paint(graphics);
        this.myFontProcessor.process(graphics);
        this.productivityHud.paint(graphics);
        this.efficiencyHud.paint(graphics);
        this.healthHud.paint(graphics);
        this.maxHealthHud.paint(graphics);
        this.getAnimationInterface().paintXY(graphics, this.imageX, this.y);
    }
    

    @override
    void updateSelectionInfo() {
        final BuildingLayer buildingLayer = (this.rtsLayer as BuildingLayer);
        this.setName(buildingLayer.getName());
        this.setAnimationInterface(buildingLayer.getVerticleBuildAnimationInterface());
        this.productivityHud.set(buildingLayer.getProductivity());
        this.efficiencyHud.set(buildingLayer.getEfficiency() ~/ 100);
        this.currentHealth = buildingLayer.getHealthInterface().getHealth();
        this.healthHud.set(this.currentHealth);
        this.myFontProcessor = this.updateMyFontProcessor;
        this.maxHealthHud.set(buildingLayer.getHealthInterface().getMaxHealth());
    }
    

    void setRtsLayer(PathFindingLayerInterface rtsLayer) {
        this.rtsLayer = rtsLayer;
    }
}

class BuildingNumberHud extends NumberStringHud {
    int baseTextX = 0;
    int baseY = 0;
    int row = 0;
    int prefixLength = 0;
    bool positionBeforeMeasurement = false;

    // Java field initializers run after the base constructor
    void initFieldsBuildingNumberHud() {
        
        
        
        
        
    }
        

        BuildingNumberHud(String label, int maximum, BasicHudFactory basicHudFactory, BasicColor basicColor, int baseTextX, int baseY, int row, int prefixLength, bool positionBeforeMeasurement) : super(label, maximum, basicHudFactory.ABSOLUTE, basicHudFactory.HORIZONTAL, 0, basicColor) {
            this.initFieldsBuildingNumberHud();
            
            this.baseTextX = baseTextX;
            this.baseY = baseY;
            this.row = row;
            this.prefixLength = prefixLength;
            this.positionBeforeMeasurement = positionBeforeMeasurement;
        }
        

        @override
        void updateMeasurement(covariant Graphics graphics) {
            if (!this.positionBeforeMeasurement) {
                super.updateMeasurement(graphics);
            }
            final Font font = graphics.getFont();
            this.updateMaxWidth = this.baseTextX + this.prefixLength * font.getHeight();
            this.updateMaxHeight = this.baseY + this.row * font.getHeight();
            if (this.positionBeforeMeasurement) {
                super.updateMeasurement(graphics);
            }
        }
}

