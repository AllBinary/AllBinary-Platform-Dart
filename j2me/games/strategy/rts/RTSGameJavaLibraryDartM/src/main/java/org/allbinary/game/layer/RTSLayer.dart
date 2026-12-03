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
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/input/form/RTSFormInput.dart';
import 'package:allbinary/org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.dart';
import 'package:allbinary/org/allbinary/animation/Animation.dart';
import 'package:allbinary/org/allbinary/animation/AnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/IndexedAnimation.dart';
import 'package:allbinary/org/allbinary/animation/NullAnimationFactory.dart';
import 'package:allbinary/org/allbinary/animation/NullIndexedAnimationFactory.dart';
import 'package:allbinary/org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/RotationAnimation.dart';
import 'package:allbinary/org/allbinary/animation/caption/CaptionAnimationHelperBase.dart';
import 'package:allbinary/org/allbinary/game/combat/destroy/DestroyedLayerProcessor.dart';
import 'package:allbinary/org/allbinary/game/health/Health.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/identification/GroupFactory.dart';
import 'package:allbinary/org/allbinary/game/input/GameInputInterface.dart';
import 'package:allbinary/org/allbinary/game/input/GameInputProcessor.dart';
import 'package:allbinary/org/allbinary/game/input/GameInputProcessorUtil.dart';
import 'package:allbinary/org/allbinary/game/input/GameKeyEventSourceInterface.dart';
import 'package:allbinary/org/allbinary/game/input/InputFactory.dart';
import 'package:allbinary/org/allbinary/game/input/form/NullRTSFormInputFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/Waypoint2LogHelper.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointLogHelper.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointRunnableLogHelper.dart';
import 'package:allbinary/org/allbinary/game/tick/TickableInterface.dart';
import 'package:allbinary/org/allbinary/game/tracking/TrackingEvent.dart';
import 'package:allbinary/org/allbinary/game/view/TileLayerPositionIntoViewPosition.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
import 'package:allbinary/org/allbinary/graphics/RectangleFactory.dart';
import 'package:allbinary/org/allbinary/graphics/form/ScrollSelectionForm.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/time/TimeDelayHelper.dart';
import 'package:allbinary/org/allbinary/view/event/ViewPositionEventHandler.dart';
import 'package:allbinary/org/allbinary/game/multiplayer/layer/RemoteInfo.dart';
import 'package:allbinary/org/allbinary/logic/StdUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/math/LayerDistanceUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.dart';
import 'package:allbinary/org/allbinary/util/ABHashtable.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/view/ViewPositionBase.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer2LogHelper.dart';
import 'package:allbinary/org/allbinary/game/layer/GeographicMapCellPositionAreaBase.dart';
import 'package:allbinary/org/allbinary/game/layer/GeographicMapCellPositionArea.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSPlayerLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayerUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/WaypointBehaviorBase.dart';
import 'package:allbinary/org/allbinary/game/layer/SelectionHudPaintable.dart';

class RTSLayer extends MultiPlayerGameLayer implements TickableInterface, GameInputInterface, GameKeyEventSourceInterface, RTSInterface, PathFindingLayerInterface {
    static const int id = 0;
    static const int MAIN_INDEX = 0;
    static const int SECONDARY_INDEX = 1;
    bool debug = false;
    bool showMoreCaptionStates = false;
    late List<GameInputProcessor?> inputProcessorArray;
    late RTSLayer2LogHelper rtsLayer2LogHelper;
    late WaypointLogHelper waypointLogHelperP;
    late Waypoint2LogHelper waypoint2LogHelperP;
    late WaypointRunnableLogHelper waypointRunnableLogHelperP;
    late RTSFormInput rtsFormInput;
    late IndexedAnimation verticleBuildAnimationInterface;
    late Animation rangeAnimation;
    late Animation initRangeAnimation;
    late Animation sensorRangeAnimation;
    late Animation initSensorRangeAnimation;
    late Animation baseAnimationInterface;
    late TimeDelayHelper buildFrameTimeHelper;
    late Animation buildAnimationInterface;
    late Animation animationInterface;
    late IndexedAnimation initAnimationInterface;
    late IndexedAnimation indexedButShouldBeRotationAnimationInterface;
    late IndexedAnimation emptyAnimationInterface;
    late IndexedAnimation destroyAnimationInterface;
    late TimeDelayHelper fireTimeHelper;
    late String rootName;
    late ABHashtable hashtable;
    int BUILD_VALUE = 0;
    late GeographicMapCellPositionAreaBase geographicMapCellPositionAreaBase;
    late Health healthInterface;
    int level = 0;
    int maxLevel = 0;
    int hackVerticleBuild = 0;
    int slightAngle = 0;
    int percentCompleteP = 0;
    bool destroyed = false;
    bool selected = false;
    late RTSLayerUtil rtsLayerUtil;
    late LayerDistanceUtil layerDistanceUtil;

    // Java field initializers run after the base constructor
    void initFieldsRTSLayer() {
    this.debug = true;
    this.showMoreCaptionStates = this.debug;
    this.inputProcessorArray = List<GameInputProcessor?>.filled(InputFactory.getInstance().MAX, null);
    this.rtsLayer2LogHelper = RTSLayer2LogHelper.getInstance();
    this.waypointLogHelperP = WaypointLogHelper.getInstance();
    this.waypoint2LogHelperP = Waypoint2LogHelper.getInstance();
    this.waypointRunnableLogHelperP = WaypointRunnableLogHelper.getInstance();
    
    
    
    
    
    
    
    this.buildFrameTimeHelper = TimeDelayHelper(50);
    
    
    
    
    
    
    this.fireTimeHelper = TimeDelayHelper(700);
    
    this.hashtable = StdUtil.getInstance().createHashtable();
    this.BUILD_VALUE = 63;
    
    this.healthInterface = Health.NULL_HEALTH;
    this.level = 1;
    this.maxLevel = 1;
    this.hackVerticleBuild = this.BUILD_VALUE;
    this.slightAngle = 0;
    this.percentCompleteP = 0;
    this.destroyed = false;
    this.selected = false;
    this.rtsLayerUtil = RTSLayerUtil.getInstance();
    this.layerDistanceUtil = LayerDistanceUtil.getInstance();
    }
    

    static RTSLayer createSimulatedInstance(RemoteInfo remoteInfo) {
        final AnimationInterfaceFactoryInterface nullAnimationInterfaceFactoryInterface = NullAnimationFactory.getFactoryInstance();
        final AnimationInterfaceFactoryInterface nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.getFactoryInstance();
        return RTSLayer(RemoteInfo.REMOTE_INFO, GroupFactory.getInstance().NULL_GROUP_ARRAY, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, Health.NULL_HEALTH, NullRTSFormInputFactory.getInstance(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance(), RectangleFactory.SINGLETON, 0, 0, TileLayerPositionIntoViewPosition());
    }
    

    RTSLayer(RemoteInfo remoteInfo, List<Group?> groupInterface, String rootName, String name, Health healthInterface, RTSFormInput rtsFormInput, AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, int x, int y, ViewPositionBase viewPosition) : super(remoteInfo, groupInterface, name, rectangle, viewPosition) {
        this.initFieldsRTSLayer();
        
        this.initInputProcessors();
        this.rootName = rootName;
        this.healthInterface = healthInterface;
        this.rtsFormInput = rtsFormInput;
        this.setPosition(x, y, this.z);
        this.verticleBuildAnimationInterface = (verticleBuildAnimationInterfaceFactoryInterface.getInstance1(0) as IndexedAnimation);
        this.buildAnimationInterface = buildAnimationInterfaceFactoryInterface.getInstance1(0);
        this.baseAnimationInterface = baseAnimationInterfaceFactoryInterface.getInstance1(0);
        this.emptyAnimationInterface = (emptyAnimationInterfaceFactoryInterface.getInstance1(0) as IndexedAnimation);
        this.indexedButShouldBeRotationAnimationInterface = (animationInterfaceFactoryInterface.getInstance1(0) as IndexedAnimation);
        this.initAnimationInterface = this.indexedButShouldBeRotationAnimationInterface;
        this.destroyAnimationInterface = (proceduralAnimationInterfaceFactoryInterface.getInstanceAnimation(this.indexedButShouldBeRotationAnimationInterface) as IndexedAnimation);
        final Animation animation = NullAnimationFactory.getFactoryInstance().getInstance1(0);
        this.rangeAnimation = animation;
        this.initRangeAnimation = animation;
        this.sensorRangeAnimation = animation;
        this.initSensorRangeAnimation = animation;
        this.animationInterface = this.initAnimationInterface;
        this.geographicMapCellPositionAreaBase = GeographicMapCellPositionArea(this);
    }
    

    @override
    void setAllBinaryGameLayerManager(covariant AllBinaryGameLayerManager allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        final GeographicMapCompositeInterface geographicMapCompositeInterface = (this.allBinaryGameLayerManagerP as GeographicMapCompositeInterface);
        final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
        final AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        final TileLayerPositionIntoViewPosition viewPosition2 = (this.getViewPosition() as TileLayerPositionIntoViewPosition);
        viewPosition2.setTiledLayer(tiledLayer);
        this.updateWaypointBehavior(geographicMapInterface);
    }
    

    void updateWaypointBehavior(BasicGeographicMap geographicMapInterface) {
        this.geographicMapCellPositionAreaBase.update(geographicMapInterface);
    }
    

    void construct(RTSPlayerLayerInterface rtsPlayerLayerInterface) {
        ViewPositionEventHandler.getInstance().addListener((this as AllBinaryLayer));
        this.animationInterface = this.buildAnimationInterface;
        this.hackVerticleBuild = 0;
    }
    

    void select() {
        this.rangeAnimation = this.initRangeAnimation;
        this.sensorRangeAnimation = this.initSensorRangeAnimation;
        this.setSelected(true);
    }
    

    void deselect() {
        final Animation animation = NullAnimationFactory.getFactoryInstance().getInstance1(0);
        this.rangeAnimation = animation;
        this.sensorRangeAnimation = animation;
        this.setSelected(false);
    }
    

    void setSelected(bool selected) {
        this.selected = selected;
    }
    

    @override
    bool isSelected() {
        return this.selected;
    }
    

    @override
    int getPercentComplete() {
        return this.percentCompleteP;
    }
    

    ScrollSelectionForm getScrollSelectionForm() {
        return ScrollSelectionForm.getNullScrollSelectionForm();
    }
    

    @override
    void initInputProcessors() {
        GameInputProcessorUtil.init(this.inputProcessorArray);
    }
    

    void processBuiltTick(AllBinaryLayerManager allBinaryLayerManager) {
        this.animationInterface = this.indexedButShouldBeRotationAnimationInterface;
    }
    

    @override
    void processTick(covariant AllBinaryLayerManager allBinaryLayerManager) {
        try {
            if (this.isCompleted()) {
                this.processBuiltTick(allBinaryLayerManager);
            } else {
                this.build();
            }
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "processTick", e);
            }
        }
    }
    

    @override
    void processInput(covariant AllBinaryLayerManager layerManager) {
    }
    

    void reload() {
    }
    

    void onMovement(TrackingEvent trackingEvent) {
    }
    

    void onMovementFound(TrackingEvent trackingEvent) {
    }
    

    @override
    void paint(covariant Graphics graphics) {
        super.paintFirst(graphics);
        final ViewPositionBase viewPosition = this.getViewPosition();
        final int viewX = viewPosition.getX();
        final int viewY = viewPosition.getY();
        this.getAnimationInterface().paintXY(graphics, viewX, viewY);
    }
    

    @override
    void damage(int damage, int damageType) {
    }
    

    @override
    int getSourceId() {
        return RTSLayer.id;
    }
    

    @override
    void downgrade() {
        this.rtsLayerUtil.downgrade(this);
    }
    

    @override
    void upgrade() {
        this.rtsLayerUtil.upgrade(this);
    }
    

    @override
    bool isCompleted() {
        if (this.hackVerticleBuild < this.BUILD_VALUE) {
            return false;
        } else {
            return true;
        }
    }
    

    void build() {
        if (this.buildFrameTimeHelper.isTimeTNT()) {
            this.animationInterface = this.buildAnimationInterface;
            this.verticleBuildAnimationInterface.nextFrame();
            this.hackVerticleBuild++;
        }
        this.percentCompleteP = 100 * this.hackVerticleBuild ~/ this.BUILD_VALUE;
        this.getHudPaintable().updateInfo();
    }
    

    @override
    bool isSelfUpgradeable() {
        return true;
    }
    

    @override
    int getCost() {
        return this.rtsLayerUtil.getCost(this);
    }
    

    @override
    int getDowngradeCost() {
        return this.rtsLayerUtil.getDowngradeCost(this);
    }
    

    @override
    int getUpgradeCost() {
        return this.rtsLayerUtil.getUpgradeCost(this);
    }
    

    @override
    bool isUpgradeable() {
        if (this.getLevel() < this.getMaxLevel()) {
            return true;
        } else {
            return false;
        }
    }
    

    @override
    bool isDowngradeable() {
        if (this.getLevel() > 1) {
            return true;
        } else {
            return false;
        }
    }
    

    @override
    int getLevel() {
        return this.level;
    }
    

    void setLevel(int level) {
        this.level = level;
    }
    

    Animation getVerticleBuildAnimationInterface() {
        return this.verticleBuildAnimationInterface;
    }
    

    Animation getAnimationInterface() {
        return this.animationInterface;
    }
    

    void setAnimationInterface(Animation animationInterface) {
        this.animationInterface = animationInterface;
    }
    

    @override
    void setTarget(covariant PathFindingLayerInterface targetGameLayer) {
        final int anotherTargetDistance = this.layerDistanceUtil.getDistance((this as AllBinaryLayer), ((targetGameLayer as dynamic) as AllBinaryLayer));
        final WaypointBehaviorBase waypointBehaviorBase = this.getWaypointBehavior();
        waypointBehaviorBase.setTargetWithDistance(((targetGameLayer as dynamic) as PathFindingLayerInterface), anotherTargetDistance);
    }
    

    SelectionHudPaintable createHudPaintable() {
        throw JException('RuntimeException', '');
    }
    

    @override
    SelectionHudPaintable getHudPaintable() {
        throw JException('RuntimeException', '');
    }
    

    @override
    int getMaxLevel() {
        return this.maxLevel;
    }
    

    void setMaxLevel(int maxLevel) {
        this.maxLevel = maxLevel;
    }
    

    Health getHealthInterface() {
        return this.healthInterface;
    }
    

    void setHealthInterface(Health healthInterface) {
        this.healthInterface = healthInterface;
    }
    

    RTSFormInput getRTSFormInput() {
        return this.rtsFormInput;
    }
    

    @override
    bool isDestroyed() {
        return this.destroyed;
    }
    

    void setDestroyed(bool destroyed) {
        this.destroyed = destroyed;
        if (this.isDestroyed()) {
            DestroyedLayerProcessor.getInstance().add(this);
            ViewPositionEventHandler.getInstance().removeListener(this);
        }
    }
    

    @override
    BasicArrayList getEndGeographicMapCellPositionList() {
        return this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
    }
    

    @override
    GeographicMapCellPositionAreaBase getGeographicMapCellPositionArea() {
        return this.geographicMapCellPositionAreaBase;
    }
    

    @override
    bool shouldHandleStartSameAsEnd() {
        return true;
    }
    

    @override
    void handleCost(covariant PathFindingLayerInterface ownerLayer) {
    }
    

    @override
    WaypointBehaviorBase getWaypointBehavior() {
        throw JException('RuntimeException', '');
    }
    

    @override
    PathFindingLayerInterface getParentLayer() {
        throw JException('RuntimeException', '');
    }
    

    @override
    RTSLayer2LogHelper getRTSLayer2LogHelper() {
        return this.rtsLayer2LogHelper;
    }
    

    @override
    WaypointLogHelper getWaypointLogHelper() {
        return this.waypointLogHelperP;
    }
    

    @override
    Waypoint2LogHelper getWaypoint2LogHelper() {
        return this.waypoint2LogHelperP;
    }
    

    @override
    WaypointRunnableLogHelper getWaypointRunnableLogHelper() {
        return this.waypointRunnableLogHelperP;
    }
    

    @override
    bool shouldAddWaypointFromBuilding() {
        return false;
    }
    

    @override
    CaptionAnimationHelperBase getCaptionAnimationHelper() {
        throw JException('RuntimeException', '');
    }
    

    @override
    bool isShowMoreCaptionStates() {
        return this.showMoreCaptionStates;
    }
    

    @override
    void init(covariant GeographicMapCellHistory geographicMapCellHistory, covariant BasicArrayList geographicMapCellPositionBasicArrayList) {
    }
    

    @override
    GeographicMapCellPosition getCurrentGeographicMapCellPosition() {
        throw JException('RuntimeException', '');
    }
    

    @override
    GeographicMapCellPosition getTopLeftGeographicMapCellPosition() {
        throw JException('RuntimeException', '');
    }
    

    @override
    BasicArrayList getMoveOutOfBuildAreaPath(covariant GeographicMapCellPosition geographicMapCellPosition) {
        throw JException('RuntimeException', '');
    }
    

    @override
    void setClosestGeographicMapCellHistory(covariant BasicArrayList pathsList) {
    }
    

    @override
    void teleportTo(covariant GeographicMapCellPosition geographicMapCellPosition) {
    }
    

    @override
    void setLoad(int resource) {
    }
    

    @override
    BasicArrayList getSurroundingGeographicMapCellPositionList() {
        throw JException('RuntimeException', '');
    }
    

    @override
    void trackTo(covariant String reason) {
    }
    

    @override
    void trackToDXY(int dx, int dy) {
    }
    

    @override
    bool isWaypointListEmptyOrOnlyTargets() {
        return false;
    }
    

    @override
    TrackingEvent getTrackingEvent() {
        throw JException('RuntimeException', '');
    }
    

    @override
    bool buildingChase(covariant AllBinaryLayer allbinaryLayer, covariant GeographicMapCellPosition cellPosition) {
        return false;
    }
    

    @override
    void allStop() {
    }
    

    static int getMinStaticType() {
        return 1;
    }
    

    static int getMaxStaticType() {
        return 4;
    }
    

    static bool isRTSLayer(AllBinaryLayer layerInterface) {
        if (layerInterface.getType() >= RTSLayer.getMinStaticType() && layerInterface.getType() <= RTSLayer.getMaxStaticType()) {
            return true;
        }
        return false;
    }
    

    @override
    bool implmentsTickableInterface() {
        return true;
    }
    

    @override
    bool implmentsGameInputInterface() {
        return true;
    }
    

    String getRootName() {
        return this.rootName;
    }
    

    RotationAnimation getRotationAnimationInterface() {
        return (this.indexedButShouldBeRotationAnimationInterface as RotationAnimation);
    }
    

    void setFrame(int index) {
        this.getRotationAnimationInterface().setFrame(index);
    }
    

    void setRotationAnimationInterface(RotationAnimation rotationAnimationInterface) {
        this.indexedButShouldBeRotationAnimationInterface = rotationAnimationInterface;
    }
}

