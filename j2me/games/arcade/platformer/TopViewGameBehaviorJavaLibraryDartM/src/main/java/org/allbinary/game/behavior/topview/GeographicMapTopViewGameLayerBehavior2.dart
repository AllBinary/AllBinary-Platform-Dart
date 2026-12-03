/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.behavior.topview

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/MultiGeographicMapBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/game/physics/acceleration/GravityUtil.dart';
import 'package:allbinary/org/allbinary/game/physics/velocity/VelocityProperties.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/game/behavior/topview/GeographicMapTopViewLayerBehavior.dart';
import 'package:allbinary/org/allbinary/game/behavior/topview/TopViewCharacterInterface.dart';

class GeographicMapTopViewGameLayerBehavior2 extends GeographicMapTopViewLayerBehavior {
    late GravityUtil gravityUtil;
    late MultiGeographicMapBehavior geographicMapBehavior;
    bool autoStepBlocks = false;
    int offsetY = 0;
    late GeographicMapCellPosition previousGeographicMapCellPosition;

    // Java field initializers run after the base constructor
    void initFieldsGeographicMapTopViewGameLayerBehavior2() {
    this.gravityUtil = GravityUtil.getInstance();
    this.geographicMapBehavior = MultiGeographicMapBehavior();
    
    
    this.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    

    GeographicMapTopViewGameLayerBehavior2(int maxGravityActionIndex, bool autoStepBlocks, int offsetY) : super(maxGravityActionIndex) {
        this.initFieldsGeographicMapTopViewGameLayerBehavior2();
        
        this.autoStepBlocks = autoStepBlocks;
        this.offsetY = offsetY;
    }
    

    @override
    void gravity([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone, dynamic p3 = jnone]) {
        if (!identical(p3, jnone) && p0 is VelocityProperties && jIsList(p1) && jIsList(p2) && p3 is GeographicMapCellPosition) {
            this.gravity$4(p0, p1, p2, p3);
            return;
        }
        if (identical(p0, jnone)) {
            this.gravity$0();
            return;
        }
        throw JException('NoSuchMethodError', 'gravity');
    }

    dynamic gravity$0() {
        throw JException('AbstractMethodError', 'gravity');
    }

    void gravity$4(covariant VelocityProperties velocityProperties, covariant List<BasicGeographicMap?> geographicMapInterfaceArray, covariant List<GeographicMapCellType?> geographicMapCellTypeArray, covariant GeographicMapCellPosition geographicMapCellPosition) {
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition);
            final bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (!hasSolidBlock) {
                this.gravityUtil.process(velocityProperties, this.gravityUtil.GAME_GRAVITY_VELOCITY);
                velocityProperties.limitXYToForwardAndReverseMaxVelocity();
                this.gravity();
            } else {
            }
        }
    }
    

    GeographicMapCellPosition getPositionTopLeft(List<BasicGeographicMap?> geographicMapInterfaceArray, AllBinaryLayer layer, int x, int y) {
        final int xCellPosition = (layer.getXP() + -x).toInt();
        final int yCellPosition = (layer.getYP() + -y).toInt();
        return geographicMapInterfaceArray[0]!.getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    GeographicMapCellPosition getPositionTopRight(List<BasicGeographicMap?> geographicMapInterfaceArray, AllBinaryLayer layer, int x, int y) {
        final int xCellPosition = (layer.getXP() + -x + layer.getWidth()).toInt();
        final int yCellPosition = (layer.getYP() + -y).toInt();
        return geographicMapInterfaceArray[0]!.getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    GeographicMapCellPosition getPositionBottomLeft(List<BasicGeographicMap?> geographicMapInterfaceArray, AllBinaryLayer layer, int x, int y) {
        final int xCellPosition = (layer.getXP() + -x).toInt();
        final int yCellPosition = (layer.getYP() + -y + layer.getHeight()).toInt();
        return geographicMapInterfaceArray[0]!.getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    GeographicMapCellPosition getPositionBottomRight(List<BasicGeographicMap?> geographicMapInterfaceArray, AllBinaryLayer layer, int x, int y) {
        final int xCellPosition = (layer.getXP() + -x + layer.getWidth()).toInt();
        final int yCellPosition = (layer.getYP() + -y + layer.getHeight()).toInt();
        return geographicMapInterfaceArray[0]!.getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    GeographicMapCellPosition getLeftPosition(List<BasicGeographicMap?> geographicMapInterfaceArray, AllBinaryLayer layer) {
        final int xCellPosition = layer.getXP();
        final int yCellPosition = (layer.getYP() + layer.getHeight()).toInt();
        return geographicMapInterfaceArray[0]!.getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    GeographicMapCellPosition getRightPosition(List<BasicGeographicMap?> geographicMapInterfaceArray, AllBinaryLayer layer) {
        final int xCellPosition = (layer.getXP() + layer.getWidth()).toInt();
        final int yCellPosition = (layer.getYP() + layer.getHeight()).toInt();
        return geographicMapInterfaceArray[0]!.getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    @override
    GeographicMapCellPosition getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(covariant List<BasicGeographicMap?> geographicMapInterfaceArray, covariant List<GeographicMapCellType?> geographicMapCellTypeArray, covariant VelocityProperties velocityProperties, covariant AllBinaryLayer layer, int x, int y) {
        GeographicMapCellPosition geographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        final GeographicMapCellPosition topLeftGeographicMapCellPosition = this.getPositionTopLeft(geographicMapInterfaceArray, layer, x, y);
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, topLeftGeographicMapCellPosition, velocityProperties, layer);
        if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
        final GeographicMapCellPosition topRightGeographicMapCellPosition = this.getPositionTopRight(geographicMapInterfaceArray, layer, x, y);
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, topRightGeographicMapCellPosition, velocityProperties, layer);
        if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
        final GeographicMapCellPosition bottomLeftGeographicMapCellPosition = this.getPositionBottomLeft(geographicMapInterfaceArray, layer, x, y);
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, bottomLeftGeographicMapCellPosition, velocityProperties, layer);
        if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
        final GeographicMapCellPosition bottomRightGeographicMapCellPosition = this.getPositionBottomRight(geographicMapInterfaceArray, layer, x, y);
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, bottomRightGeographicMapCellPosition, velocityProperties, layer);
        if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
        } else {
        }
        return geographicMapCellPosition;
    }
    

    @override
    GeographicMapCellPosition getGeographicMapCellPositionIfNotSolidBlockOrOffMap(covariant List<BasicGeographicMap?> geographicMapInterfaceArray, covariant List<GeographicMapCellType?> geographicMapCellTypeArray, covariant GeographicMapCellPosition geographicMapCellPosition, covariant VelocityProperties velocityProperties, covariant AllBinaryLayer layer) {
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            final GeographicMapCellPosition possibleStepGeographicMapCellPosition = geographicMapCellPosition;
            final AllBinaryTiledLayer tiledLayer = geographicMapInterfaceArray[0]!.getAllBinaryTiledLayer();
            if (possibleStepGeographicMapCellPosition.getColumn() > 0 && possibleStepGeographicMapCellPosition.getRow() > 0 && possibleStepGeographicMapCellPosition.getColumn() < tiledLayer.getColumns() && possibleStepGeographicMapCellPosition.getRow() < tiledLayer.getRows()) {
                this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
                final bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
                final bool hasOffMap = this.isOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray);
                if (hasSolidBlock || hasOffMap) {
                    this.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                } else {
                    this.previousGeographicMapCellPosition = possibleStepGeographicMapCellPosition;
                    return possibleStepGeographicMapCellPosition;
                }
            }
        } else {
        }
        this.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    

    @override
    void moveAndLand(covariant List<BasicGeographicMap?> geographicMapInterfaceArray, covariant List<GeographicMapCellType?> geographicMapCellTypeArray, covariant GeographicMapCellPosition geographicMapCellPosition, covariant VelocityProperties velocityProperties, covariant AllBinaryLayer layer, int x, int y) {
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            final TopViewCharacterInterface topViewCharacterInterface = (((layer as dynamic) as TopViewCharacterInterface));
            topViewCharacterInterface.terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y);
        } else {
        }
    }
    

    @override
    bool move(covariant List<BasicGeographicMap?> geographicMapInterfaceArray, covariant List<GeographicMapCellType?> geographicMapCellTypeArray, covariant VelocityProperties velocityProperties, covariant AllBinaryLayer layer, int x, int y) {
        final GeographicMapCellPosition geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y);
        this.moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y);
        if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return false;
        } else {
            return true;
        }
    }
    

    @override
    void left(covariant List<BasicGeographicMap?> geographicMapInterfaceArray, covariant List<GeographicMapCellType?> geographicMapCellTypeArray, covariant VelocityProperties velocityProperties, covariant AllBinaryLayer layer) {
        final GeographicMapCellPosition geographicMapCellPosition = this.getLeftPosition(geographicMapInterfaceArray, layer);
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            final GeographicMapCellPosition possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0]!.getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), (geographicMapCellPosition.getRow() - 1).toInt());
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            final bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    final TopViewCharacterInterface topViewCharacterInterface = (((layer as dynamic) as TopViewCharacterInterface));
                    topViewCharacterInterface.leftp();
                } else {
                    velocityProperties.getVelocityXBasicDecimalP().setint(0);
                }
            } else {
                final TopViewCharacterInterface topViewCharacterInterface = (((layer as dynamic) as TopViewCharacterInterface));
                topViewCharacterInterface.leftp();
            }
        }
    }
    

    @override
    void right(covariant List<BasicGeographicMap?> geographicMapInterfaceArray, covariant List<GeographicMapCellType?> geographicMapCellTypeArray, covariant VelocityProperties velocityProperties, covariant AllBinaryLayer layer) {
        final GeographicMapCellPosition geographicMapCellPosition = this.getRightPosition(geographicMapInterfaceArray, layer);
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            final GeographicMapCellPosition possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0]!.getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), (geographicMapCellPosition.getRow() - 1).toInt());
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            final bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    final TopViewCharacterInterface topViewCharacterInterface = (((layer as dynamic) as TopViewCharacterInterface));
                    topViewCharacterInterface.rightp();
                } else {
                    velocityProperties.getVelocityXBasicDecimalP().setint(0);
                }
            } else {
                final TopViewCharacterInterface topViewCharacterInterface = (((layer as dynamic) as TopViewCharacterInterface));
                topViewCharacterInterface.rightp();
            }
        }
    }
}

