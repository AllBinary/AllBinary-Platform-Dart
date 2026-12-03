/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.input.form

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/graphics/form/item/ABCustomItem.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/game/layer/AdvancedPlayerOwnedRTSLayers.dart';
import 'package:allbinary/org/allbinary/game/layer/AdvancedRTSGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/AdvancedRTSPlayerLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSGameStrings.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSPlayerLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/capital/Capital.dart';
import 'package:allbinary/org/allbinary/game/layer/unit/UnitLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WorkWaypoint.dart';
import 'package:allbinary/org/allbinary/media/audio/BuildingSound.dart';
import 'package:allbinary/org/allbinary/logic/java/bool/BooleanFactory.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/GeographicMapCellPositionAreaBase.dart';
import 'package:allbinary/org/allbinary/game/layer/hud/event/GameNotificationEvent.dart';
import 'package:allbinary/org/allbinary/game/layer/hud/event/GameNotificationEventHandler.dart';
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.dart';
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/layer/Layer.dart';
import 'package:allbinary/org/allbinary/logic/math/SmallIntegerSingletonFactory.dart';
import 'package:allbinary/org/allbinary/media/audio/ErrorSound.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.dart';
import 'package:allbinary/org/allbinary/game/input/form/RTSFormInput.dart';
import 'package:allbinary/org/allbinary/game/input/form/AssignWaypointsUtil.dart';
import 'package:allbinary/org/allbinary/game/input/form/PlayersSingletonFactory.dart';

class UnitRTSFormInput extends RTSFormInput {
    static final int DECAL_ID = SmallIntegerSingletonFactory.getInstance().getAt(23);
    late GameNotificationEvent noMoneyGameNotificationEvent;
    late GameNotificationEvent newUnitGameNotificationEvent;

    // Java field initializers run after the base constructor
    void initFieldsUnitRTSFormInput() {
    
    
    }
    

    UnitRTSFormInput(List<Group?> groupInterface) : super(groupInterface) {
        this.initFieldsUnitRTSFormInput();
        
        final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        final BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        this.noMoneyGameNotificationEvent = GameNotificationEvent(this, RTSGameStrings.getInstance().NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
        this.newUnitGameNotificationEvent = GameNotificationEvent(this, RTSGameStrings.getInstance().NEW_UNIT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
        this.getHashtable().put(WorkWaypoint.ID, smallIntegerSingletonFactory.getAt(50));
    }
    

    @override
    void setAllBinaryGameLayerManager(covariant AllBinaryGameLayerManager allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        final GeographicMapCompositeInterface geographicMapCompositeInterface = ((allBinaryGameLayerManager as dynamic) as GeographicMapCompositeInterface);
        final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.newUnitGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
    }
    

    @override
    void processGameSpecific(covariant CollidableDestroyableDamageableLayer associatedRtsLayer, covariant RTSPlayerLayerInterface rtsPlayerLayerInterface, covariant AllBinaryLayerManager layerManager, covariant ABCustomItem item, int itemIndex) {
        super.process(layerManager);
        final RTSLayer associatedRtsLayer2 = ((associatedRtsLayer as dynamic) as RTSLayer);
        final GeographicMapCellPositionAreaBase geographicMapCellPositionArea = associatedRtsLayer2.geographicMapCellPositionAreaBase;
        final GeographicMapCellPosition geographicMapCellPosition = geographicMapCellPositionArea.getNextSurroundingGeographicMapCellPosition();
        this.getHashtable().put(Layer.ID, associatedRtsLayer);
        this.getHashtable().put(UnitRTSFormInput.DECAL_ID, (((rtsPlayerLayerInterface as dynamic) as AdvancedRTSPlayerLayerInterface)).getDecalBasicColor());
        if (this.newUnconstructedRTSLayerInterfaceArray[itemIndex]! == CollidableDestroyableDamageableLayer.getNullInstance()) {
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = this.getInstance3(layerManager, item, geographicMapCellPosition);
        } else {
            GPoint selectedCellPoint = geographicMapCellPosition.getPoint();
            final RTSLayer positionedLayer = (this.newUnconstructedRTSLayerInterfaceArray[itemIndex]! as RTSLayer);
            positionedLayer.setPosition(selectedCellPoint.getX(), selectedCellPoint.getY(), positionedLayer.getZP());
            final GeographicMapCompositeInterface geographicMapCompositeInterface = (positionedLayer.allBinaryGameLayerManagerP as GeographicMapCompositeInterface);
            final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
            positionedLayer.geographicMapCellPositionAreaBase.update(geographicMapInterface);
        }
        final GPoint cellPoint = geographicMapCellPosition.getMidPoint();
        final RTSLayer rtsLayer = (this.newUnconstructedRTSLayerInterfaceArray[itemIndex]! as RTSLayer);
        rtsLayer.setPosition((cellPoint.getX() - rtsLayer.getHalfWidth()).toInt(), (cellPoint.getY() - rtsLayer.getHalfHeight()).toInt(), rtsLayer.getZP());
        this.attemptBuild(associatedRtsLayer2, rtsPlayerLayerInterface, layerManager, (rtsLayer as RTSLayer), itemIndex);
    }
    

    void attemptBuild(RTSLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, RTSLayer layerInterface, int itemIndex) {
        final int cost = layerInterface.getCost();
        final Capital capital = rtsPlayerLayerInterface.getCapital();
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append("Trying to Build: ");
        stringBuffer.append(layerInterface.getName());
        stringBuffer.append(" for: \$");
        stringBuffer.appendint(cost);
        stringBuffer.append(" with ");
        stringBuffer.appendint(capital.getTotalMoney());
        this.logUtil.putF(stringBuffer.toString(), this, "attemptBuild");
        if (cost <= capital.getTotalMoney()) {
            layerInterface.construct(rtsPlayerLayerInterface);
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = CollidableDestroyableDamageableLayer.getNullInstance();
            rtsPlayerLayerInterface.add(BuildingSound.getInstance());
            capital.removeMoney(cost);
            AssignWaypointsUtil.getInstance().set(((layerInterface as dynamic) as UnitLayer), ((associatedRtsLayer as dynamic) as AdvancedRTSGameLayer));
            layerManager.appendAt(layerInterface, PlayersSingletonFactory.total);
            final AdvancedRTSPlayerLayerInterface advancedRTSPlayerLayerInterface = ((rtsPlayerLayerInterface as dynamic) as AdvancedRTSPlayerLayerInterface);
            final AdvancedPlayerOwnedRTSLayers advancedPlayerOwnedRTSLayers = advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers();
            advancedPlayerOwnedRTSLayers.addUnit(layerInterface);
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(this.newUnitGameNotificationEvent);
            }
        } else {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(this.noMoneyGameNotificationEvent);
            }
        }
    }
}

