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
// package org.allbinary.game.input.form

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSGameStrings.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSPlayerLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/TechnologyRTSInterfaceImageItem.dart';
import 'package:allbinary/org/allbinary/game/layer/capital/Capital.dart';
import 'package:allbinary/org/allbinary/game/rts/technology/event/TechEventHandler.dart';
import 'package:allbinary/org/allbinary/graphics/form/item/ABCustomItem.dart';
import 'package:allbinary/org/allbinary/media/audio/BuildingSound.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/java/bool/BooleanFactory.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/hud/event/GameNotificationEvent.dart';
import 'package:allbinary/org/allbinary/game/layer/hud/event/GameNotificationEventHandler.dart';
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/logic/util/event/AllBinaryEventObject.dart';
import 'package:allbinary/org/allbinary/logic/math/SmallIntegerSingletonFactory.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/media/audio/ErrorSound.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.dart';
import 'package:allbinary/org/allbinary/game/input/form/RTSFormInput.dart';

class TechRTSFormInput extends RTSFormInput {
    late AllBinaryEventObject EVENT;
    late GameNotificationEvent noMoneyGameNotificationEvent;

    // Java field initializers run after the base constructor
    void initFieldsTechRTSFormInput() {
    this.EVENT = AllBinaryEventObject(this);
    
    }
    

    TechRTSFormInput(List<Group?> groupInterface) : super(groupInterface) {
        this.initFieldsTechRTSFormInput();
        
        final BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        this.noMoneyGameNotificationEvent = GameNotificationEvent(this, RTSGameStrings.getInstance().NO_MONEY, SmallIntegerSingletonFactory.getInstance().getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
    }
    

    @override
    void setAllBinaryGameLayerManager(covariant AllBinaryGameLayerManager allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        final GeographicMapCompositeInterface geographicMapCompositeInterface = ((allBinaryGameLayerManager as dynamic) as GeographicMapCompositeInterface);
        final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
    }
    

    @override
    void processGameSpecific(covariant CollidableDestroyableDamageableLayer associatedRtsLayer, covariant RTSPlayerLayerInterface rtsPlayerLayerInterface, covariant AllBinaryLayerManager layerManager, covariant ABCustomItem item, int itemIndex) {
        super.process(layerManager);
        final CommonStrings commonStrings = CommonStrings.getInstance();
        final StringMaker stringMaker = StringMaker();
        final TechnologyRTSInterfaceImageItem technologyRTSInterfaceImageItem = ((item as dynamic) as TechnologyRTSInterfaceImageItem);
        final RTSInterface rtsInterface = technologyRTSInterfaceImageItem.getRtsInterface();
        this.logUtil.putF(stringMaker.append("isUpgradeable: ").appendboolean(rtsInterface.isUpgradeable()).toString(), this, commonStrings.PROCESS);
        if (rtsInterface.isUpgradeable()) {
            final int cost = rtsInterface.getUpgradeCost();
            final Capital capital = rtsPlayerLayerInterface.getCapital();
            stringMaker.delete(0, stringMaker.length());
            this.logUtil.putF(stringMaker.appendint(cost).append("<=").appendint(capital.getTotalMoney()).toString(), this, commonStrings.PROCESS);
            if (cost <= capital.getTotalMoney()) {
                rtsPlayerLayerInterface.add(BuildingSound.getInstance());
                capital.removeMoney(cost);
                rtsInterface.upgrade();
                technologyRTSInterfaceImageItem.update();
                TechEventHandler.getInstance().fireEvent(this.EVENT);
            } else {
                rtsPlayerLayerInterface.add(ErrorSound.getInstance());
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                    GameNotificationEventHandler.getInstance().fireEvent(this.noMoneyGameNotificationEvent);
                }
            }
        }
    }
}

