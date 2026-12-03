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
// package org.allbinary.game.input.form

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/input/RTSPlayerGameInput.dart';
import 'package:allbinary/org/allbinary/game/layer/DemoLockedWithCostLayerInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/GeographicMapCellPositionAreaBase.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSGameStrings.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSPlayerLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/capital/Capital.dart';
import 'package:allbinary/org/allbinary/game/layer/item/LayerInterfaceFactoryImageItem.dart';
import 'package:allbinary/org/allbinary/graphics/form/item/ABCustomItem.dart';
import 'package:allbinary/org/allbinary/media/audio/BuildingSound.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/java/bool/BooleanFactory.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/LockedFeatureNotificationUtil.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/LockedUtil.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/hud/event/GameNotificationEvent.dart';
import 'package:allbinary/org/allbinary/game/layer/hud/event/GameNotificationEventHandler.dart';
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.dart';
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/logic/math/SmallIntegerSingletonFactory.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/media/audio/ErrorSound.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellTypeFactory.dart';
import 'package:allbinary/org/allbinary/game/input/form/RTSFormInput.dart';

class BuildingRTSFormInput extends RTSFormInput {
    bool isUnitProducer = false;
    late GameNotificationEvent buildOnPathGameNotificationEvent;
    late GameNotificationEvent spotTakenGameNotificationEvent;
    late GameNotificationEvent selectBuildSpotGameNotificationEvent;
    late GameNotificationEvent roadCollisionGameNotificationEvent;
    late GameNotificationEvent noMoneyGameNotificationEvent;
    late GameNotificationEvent buildingCollisionGameNotificationEvent;
    late GameNotificationEvent structureToCloseCollisionGameNotificationEvent;
    late GameNotificationEvent buildingGameNotificationEvent;
    late GameNotificationEvent mapEdgeGameNotificationEvent;
    late DropCellPositionHistory dropCellPositionHistory;

    // Java field initializers run after the base constructor
    void initFieldsBuildingRTSFormInput() {
    
    
    
    
    
    
    
    
    
    
    this.dropCellPositionHistory = DropCellPositionHistory.getInstance();
    }
    

    BuildingRTSFormInput(List<Group?> groupInterface, bool isUnitProducer) : super(groupInterface) {
        this.initFieldsBuildingRTSFormInput();
        
        this.isUnitProducer = isUnitProducer;
        final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        final BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        this.buildOnPathGameNotificationEvent = GameNotificationEvent(this, RTSGameStrings.getInstance().BUILD_ON_PATH, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        this.spotTakenGameNotificationEvent = GameNotificationEvent(this, RTSGameStrings.getInstance().SPOT_TAKEN, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        this.selectBuildSpotGameNotificationEvent = GameNotificationEvent(this, RTSGameStrings.getInstance().SELECT_BUILD_SPOT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        this.roadCollisionGameNotificationEvent = GameNotificationEvent(this, RTSGameStrings.getInstance().ROAD_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        this.noMoneyGameNotificationEvent = GameNotificationEvent(this, RTSGameStrings.getInstance().NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        this.buildingCollisionGameNotificationEvent = GameNotificationEvent(this, RTSGameStrings.getInstance().BUILDING_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        this.structureToCloseCollisionGameNotificationEvent = GameNotificationEvent(this, RTSGameStrings.getInstance().STRUCTURE_TO_CLOSE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        this.buildingGameNotificationEvent = GameNotificationEvent(this, RTSGameStrings.getInstance().BUILDING, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        this.mapEdgeGameNotificationEvent = GameNotificationEvent(this, RTSGameStrings.getInstance().MAP_EDGE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
    }
    

    @override
    void setAllBinaryGameLayerManager(covariant AllBinaryGameLayerManager allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        final GeographicMapCompositeInterface geographicMapCompositeInterface = ((allBinaryGameLayerManager as dynamic) as GeographicMapCompositeInterface);
        final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
        this.buildOnPathGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.spotTakenGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.selectBuildSpotGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.roadCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.buildingCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.structureToCloseCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.buildingGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.mapEdgeGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
    }
    

    @override
    void processGameSpecific(covariant CollidableDestroyableDamageableLayer associatedRtsLayer, covariant RTSPlayerLayerInterface rtsPlayerLayerInterface, covariant AllBinaryLayerManager layerManager, covariant ABCustomItem item, int itemIndex) {
        super.process(layerManager);
        this.buildFromMotionInput(rtsPlayerLayerInterface, layerManager, item, itemIndex);
    }
    

    bool isPositionBlocked() {
        return this.dropCellPositionHistory.isCellPositionWithDrop(this.getSelectedGeographicCellPosition());
    }
    

    bool isDemoLocked(ABCustomItem item) {
        final LayerInterfaceFactoryImageItem factoryItem = ((item as dynamic) as LayerInterfaceFactoryImageItem);
        final DemoLockedWithCostLayerInterfaceFactoryInterface layerInterfaceFactoryInterface = (factoryItem.getLayerInterfaceFactoryInterface() as DemoLockedWithCostLayerInterfaceFactoryInterface);
        if (LockedUtil.getInstance().isLocked() && layerInterfaceFactoryInterface.isDemoLocked()) {
            return true;
        } else {
            return false;
        }
    }
    

    void buildFromMotionInput(RTSPlayerLayerInterface rtsPlayerLayerInterface, dynamic layerManager, ABCustomItem item, int itemIndex) {
        final CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(commonStrings.START, this, "buildFromMotionInput");
        if (layerManager == null) {
            throw JException('RuntimeException', '');
        }
        final GeographicMapCompositeInterface geographicMapCompositeInterface = ((layerManager as dynamic) as GeographicMapCompositeInterface);
        final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
        if (this.isDemoLocked(item)) {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance());
            LockedFeatureNotificationUtil.getInstance().fireWithColor(geographicMapInterface.getForegroundBasicColor());
            return;
        }
        final GeographicMapCellPosition geographicMapCellPosition = this.getSelectedGeographicCellPosition();
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            if (!this.isPositionBlocked()) {
                final GeographicMapCellType geographicMapCellType = geographicMapInterface.getCellTypeAt(geographicMapCellPosition);
                final RaceTrackGeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory = (geographicMapInterface.getGeographicMapCellTypeFactory() as RaceTrackGeographicMapCellTypeFactory);
                if (!raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType)) {
                    if (this.newUnconstructedRTSLayerInterfaceArray[itemIndex]! == CollidableDestroyableDamageableLayer.getNullInstance()) {
                        this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = this.getInstance3(layerManager, item, geographicMapCellPosition);
                    } else {
                        final RTSLayer positionedLayer = (this.newUnconstructedRTSLayerInterfaceArray[itemIndex]! as RTSLayer);
                        final GPoint cellPoint = geographicMapCellPosition.getPoint();
                        positionedLayer.setPosition(cellPoint.getX(), cellPoint.getY(), cellPoint.getZ());
                        positionedLayer.geographicMapCellPositionAreaBase.update(geographicMapInterface);
                    }
                    final RTSLayer rtsLayer = (this.newUnconstructedRTSLayerInterfaceArray[itemIndex]! as RTSLayer);
                    this.attemptBuild(rtsPlayerLayerInterface, layerManager, rtsLayer, itemIndex);
                } else {
                    rtsPlayerLayerInterface.add(ErrorSound.getInstance());
                    if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                        GameNotificationEventHandler.getInstance().fireEvent(this.buildOnPathGameNotificationEvent);
                    }
                }
            } else {
                rtsPlayerLayerInterface.add(ErrorSound.getInstance());
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                    GameNotificationEventHandler.getInstance().fireEvent(this.spotTakenGameNotificationEvent);
                }
            }
        } else {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(this.selectBuildSpotGameNotificationEvent);
            }
        }
    }
    

    bool attemptBuild(RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, RTSLayer layerInterface, int itemIndex) {
        this.logUtil.putF(StringMaker().append("Layer: ").append(StringUtil.getInstance().toString1(layerInterface)).toString(), this, "attemptBuild");
        final GeographicMapCellPositionAreaBase geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        final BasicArrayList occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        if (!this.isBuildAttemptValid(rtsPlayerLayerInterface, layerInterface)) {
            return false;
        }
        late GeographicMapCellType geographicMapCellType;
        for (int index = (occupyList.size() - 1).toInt(); index >= 0; index--) {
            final GeographicMapCompositeInterface geographicMapCompositeInterface = ((layerManager as dynamic) as GeographicMapCompositeInterface);
            final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
            geographicMapCellType = geographicMapInterface.getCellTypeAt((occupyList.get(index) as GeographicMapCellPosition));
            final RaceTrackGeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory = (geographicMapInterface.getGeographicMapCellTypeFactory() as RaceTrackGeographicMapCellTypeFactory);
            if (raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType)) {
                rtsPlayerLayerInterface.add(ErrorSound.getInstance());
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                    GameNotificationEventHandler.getInstance().fireEvent(this.roadCollisionGameNotificationEvent);
                }
                return false;
            }
        }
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
            capital.removeMoney(cost);
            this.add(rtsPlayerLayerInterface, layerManager, layerInterface);
            return true;
        } else {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(this.noMoneyGameNotificationEvent);
            }
            return false;
        }
    }
    

    bool isBuildAttemptValid(RTSPlayerLayerInterface rtsPlayerLayerInterface, RTSLayer layerInterface) {
        final GeographicMapCellPositionAreaBase geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        final BasicArrayList occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        if (this.dropCellPositionHistory.anyCellPositionWithDrop(occupyList)) {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(this.buildingCollisionGameNotificationEvent);
            }
            return false;
        }
        if (this.isUnitProducer && this.dropCellPositionHistory.anyCellPositionWithDrop(geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList())) {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(this.structureToCloseCollisionGameNotificationEvent);
            }
            return false;
        } else {
            if (this.isSurroundingCellsOffMap(layerInterface)) {
                rtsPlayerLayerInterface.add(ErrorSound.getInstance());
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                    GameNotificationEventHandler.getInstance().fireEvent(this.mapEdgeGameNotificationEvent);
                }
                return false;
            }
        }
        return true;
    }
    

    void add(RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, RTSLayer layerInterface) {
        final GeographicMapCellPositionAreaBase geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        final BasicArrayList occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        this.dropCellPositionHistory.addAll(occupyList, layerInterface);
        final RTSPlayerGameInput rtsPlayerGameInput = (rtsPlayerLayerInterface.getPlayerGameInput() as RTSPlayerGameInput);
        rtsPlayerGameInput.setSelectedRTSLayer(layerInterface, this.getSelectedGeographicCellPosition());
        layerManager.append(layerInterface);
        rtsPlayerLayerInterface.add(BuildingSound.getInstance());
        if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
            GameNotificationEventHandler.getInstance().fireEvent(this.buildingGameNotificationEvent);
        }
    }
    

    bool isSurroundingCellsOffMap(RTSLayer layerInterface) {
        GeographicMapCellPositionAreaBase geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        BasicArrayList occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        BasicArrayList surroundList = geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList();
        int occupySize = occupyList.size();
        int surroundSize = surroundList.size();
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append("occupySize: ");
        stringBuffer.appendint(occupySize);
        stringBuffer.append(" surroundSize: ");
        stringBuffer.appendint(surroundSize);
        stringBuffer.append(" surroundList: ");
        stringBuffer.append(StringUtil.getInstance().toString1(surroundList));
        this.logUtil.putF(stringBuffer.toString(), this, "isSurroundingCellsOffMap");
        bool isSurroundOffMap = false;
        if (occupySize == 1 && surroundSize != 8) {
            isSurroundOffMap = true;
        } else if (occupySize == 4 && surroundSize != 12) {
            isSurroundOffMap = true;
        }
        if (occupySize == 0 || isSurroundOffMap) {
            return true;
        } else {
            return false;
        }
    }
}

