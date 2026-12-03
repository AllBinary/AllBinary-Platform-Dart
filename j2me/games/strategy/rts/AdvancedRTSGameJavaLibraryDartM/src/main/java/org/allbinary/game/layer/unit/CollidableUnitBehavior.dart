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
import 'package:allbinary/javax/microedition/lcdui/Canvas.dart';
import 'package:allbinary/org/allbinary/game/layer/SteeringVisitor.dart';
import 'package:allbinary/org/allbinary/game/layer/AdvancedRTSGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/CollidableCompositeLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/CollidableRTSBehavior.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/input/event/GameKeyEventFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/TiledLayerUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/geographic/map/LayerPartialCellPositionsUtil.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/java/bool/BooleanFactory.dart';
import 'package:allbinary/org/allbinary/math/AngleInfo.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/game/layer/unit/UnitLayer.dart';

class CollidableUnitBehavior extends CollidableRTSBehavior {
    late LayerPartialCellPositionsUtil layerPartialCellPositionsUtil;
    late SimpleSteeringVisitor simpleSteeringVisitor;

    // Java field initializers run after the base constructor
    void initFieldsCollidableUnitBehavior() {
    this.layerPartialCellPositionsUtil = LayerPartialCellPositionsUtil.getInstance();
    this.simpleSteeringVisitor = SimpleSteeringVisitor(this);
    }
    

    CollidableUnitBehavior(bool collidable) : super(collidable) {
        this.initFieldsCollidableUnitBehavior();
        
    }
    

    @override
    void collideNone(covariant CollidableCompositeLayer ownerLayer, covariant CollidableCompositeLayer collidableInterfaceCompositeInterface) {
        this.chase(ownerLayer, collidableInterfaceCompositeInterface);
        final AdvancedRTSGameLayer rtsLayer = ((collidableInterfaceCompositeInterface as dynamic) as AdvancedRTSGameLayer);
        if (rtsLayer.getType() == UnitLayer.getStaticType()) {
            this.collideUnit(ownerLayer, (rtsLayer as UnitLayer));
        }
    }
    

    bool steer(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface) {
        final UnitLayer ownerUnitLayer = ((ownerLayer as dynamic) as UnitLayer);
        final UnitLayer unitLayer = ((collidableInterfaceCompositeInterface as dynamic) as UnitLayer);
        final AngleInfo angleInfo2 = unitLayer.getRotationAnimationInterface().getAngleInfoP();
        final AngleInfo angleInfo = ownerUnitLayer.getRotationAnimationInterface().getAngleInfoP();
        final int angle = (angleInfo.getAngle() - angleInfo2.getAngle()).toInt();
        if (angle < 90 || angle > 270) {
            return true;
        } else if (angle >= 90 || angle <= 270) {
            ownerUnitLayer.getGameKeyEventList().add(GameKeyEventFactory.getInstance().getInstanceForKey(ownerUnitLayer, Canvas.RIGHT));
            return false;
        }
        throw JException('Exception', "Error");
    }
    

    void chase(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface) {
        final AdvancedRTSGameLayer rtsLayer = ((collidableInterfaceCompositeInterface as dynamic) as AdvancedRTSGameLayer);
        if (rtsLayer.getType() == UnitLayer.getStaticType()) {
            if (!this.simpleSteeringVisitor.getList().contains(collidableInterfaceCompositeInterface)) {
                this.simpleSteeringVisitor.getList().add(collidableInterfaceCompositeInterface);
            }
            final UnitLayer ownerUnitLayer = ((ownerLayer as dynamic) as UnitLayer);
            final BasicArrayList list = ownerUnitLayer.getUnitWaypointBehavior().getSteeringVisitorList();
            if (!list.contains(this.simpleSteeringVisitor)) {
                list.add(this.simpleSteeringVisitor);
            }
        }
    }
    

    void collideUnit(CollidableCompositeLayer ownerLayer, UnitLayer unitLayer) {
        final UnitLayer ownerUnitLayer = ((ownerLayer as dynamic) as UnitLayer);
        final BasicArrayList partialPositionList = UnitLayer.getPartialpositionlist();
        final GeographicMapCompositeInterface geographicMapCompositeInterface = (ownerUnitLayer.allBinaryGameLayerManagerP as GeographicMapCompositeInterface);
        final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
        final BasicGeographicMap basicGeographicMap = geographicMapInterface;
        final DropCellPositionHistory dropCellPositionHistory = DropCellPositionHistory.getInstance();
        final TiledLayerUtil tiledLayerUtil = TiledLayerUtil.getInstance();
        final AllBinaryTiledLayer tiledLayer = basicGeographicMap.getAllBinaryTiledLayer();
        if (ownerLayer.getXP() < unitLayer.getXP() && ownerLayer.getX2() > unitLayer.getXP()) {
            final int diff = (ownerLayer.getWidth() + 1).toInt();
            this.layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, ownerLayer, -diff, 0, partialPositionList);
            if (!dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)) {
                int x = (unitLayer.getXP() - diff).toInt();
                int y = ownerLayer.getYP();
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, ownerLayer.getWidth());
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, ownerLayer.getHeight());
                ownerLayer.setPosition(x, y, ownerLayer.getZP());
            }
            this.layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, unitLayer, diff, 0, partialPositionList);
            if (!dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)) {
                int x = (unitLayer.getXP() + diff).toInt();
                int y = unitLayer.getYP();
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, unitLayer.getWidth());
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, unitLayer.getHeight());
                unitLayer.setPosition(x, y, unitLayer.getZP());
            }
        }
        if (ownerLayer.getYP() < unitLayer.getYP() && ownerLayer.getY2() > unitLayer.getYP()) {
            int diff = (ownerLayer.getHeight() + 1).toInt();
            this.layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, ownerLayer, 0, -diff, partialPositionList);
            if (!dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)) {
                int x = ownerLayer.getXP();
                int y = (unitLayer.getYP() - diff).toInt();
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, ownerLayer.getWidth());
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, ownerLayer.getHeight());
                ownerLayer.setPosition(x, y, ownerLayer.getZP());
            }
            this.layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, unitLayer, 0, diff, partialPositionList);
            if (!dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)) {
                int x = unitLayer.getXP();
                int y = (unitLayer.getYP() + diff).toInt();
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, unitLayer.getWidth());
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, unitLayer.getHeight());
                unitLayer.setPosition(x, y, unitLayer.getZP());
            }
        }
    }
}

class SimpleSteeringVisitor extends SteeringVisitor {
    covariant late CollidableUnitBehavior jouter;


    SimpleSteeringVisitor(this.jouter);
        

        @override
        Object visit(dynamic anyType) {
            final LogUtil logUtil = LogUtil.getInstance();
            try {
                final CollidableCompositeLayer ownerLayer = ((anyType as dynamic) as CollidableCompositeLayer);
                if (this.getList().size() > 0) {
                    final CollidableCompositeLayer allbinaryLayer = (this.getList().get(0) as CollidableCompositeLayer);
                    bool clear = this.jouter.steer(ownerLayer, allbinaryLayer);
                    if (clear) {
                        this.getList().clear();
                        return NullUtil.getInstance().NULL_OBJECT;
                    }
                    return BooleanFactory.getInstance().TRUE;
                }
                return NullUtil.getInstance().NULL_OBJECT;
            } catch (jcaught) {
                {
                    final dynamic e = jcaught;
                final CommonStrings commonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, "visit", e);
                return NullUtil.getInstance().NULL_OBJECT;
                }
            }
        }
}

