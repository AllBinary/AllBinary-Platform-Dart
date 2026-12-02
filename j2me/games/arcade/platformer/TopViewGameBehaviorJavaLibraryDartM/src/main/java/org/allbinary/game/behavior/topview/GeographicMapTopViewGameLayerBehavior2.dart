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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast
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
    void gravity(VelocityProperties velocityProperties, List<BasicGeographicMap?> geographicMapInterfaceArray, List<GeographicMapCellType?> geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition) {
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
        final int xCellPosition = layer.getXP() + -x;
        final int yCellPosition = layer.getYP() + -y;
        return geographicMapInterfaceArray[0]!.getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    GeographicMapCellPosition getPositionTopRight(List<BasicGeographicMap?> geographicMapInterfaceArray, AllBinaryLayer layer, int x, int y) {
        final int xCellPosition = layer.getXP() + -x + layer.getWidth();
        final int yCellPosition = layer.getYP() + -y;
        return geographicMapInterfaceArray[0]!.getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    GeographicMapCellPosition getPositionBottomLeft(List<BasicGeographicMap?> geographicMapInterfaceArray, AllBinaryLayer layer, int x, int y) {
        final int xCellPosition = layer.getXP() + -x;
        final int yCellPosition = layer.getYP() + -y + layer.getHeight();
        return geographicMapInterfaceArray[0]!.getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    GeographicMapCellPosition getPositionBottomRight(List<BasicGeographicMap?> geographicMapInterfaceArray, AllBinaryLayer layer, int x, int y) {
        final int xCellPosition = layer.getXP() + -x + layer.getWidth();
        final int yCellPosition = layer.getYP() + -y + layer.getHeight();
        return geographicMapInterfaceArray[0]!.getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    GeographicMapCellPosition getLeftPosition(List<BasicGeographicMap?> geographicMapInterfaceArray, AllBinaryLayer layer) {
        final int xCellPosition = layer.getXP();
        final int yCellPosition = layer.getYP() + layer.getHeight();
        return geographicMapInterfaceArray[0]!.getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    GeographicMapCellPosition getRightPosition(List<BasicGeographicMap?> geographicMapInterfaceArray, AllBinaryLayer layer) {
        final int xCellPosition = layer.getXP() + layer.getWidth();
        final int yCellPosition = layer.getYP() + layer.getHeight();
        return geographicMapInterfaceArray[0]!.getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    @override
    GeographicMapCellPosition getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(List<BasicGeographicMap?> geographicMapInterfaceArray, List<GeographicMapCellType?> geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y) {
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
    GeographicMapCellPosition getGeographicMapCellPositionIfNotSolidBlockOrOffMap(List<BasicGeographicMap?> geographicMapInterfaceArray, List<GeographicMapCellType?> geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition, VelocityProperties velocityProperties, AllBinaryLayer layer) {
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
    void moveAndLand(List<BasicGeographicMap?> geographicMapInterfaceArray, List<GeographicMapCellType?> geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y) {
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            final TopViewCharacterInterface topViewCharacterInterface = ((layer as TopViewCharacterInterface));
            topViewCharacterInterface.terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y);
        } else {
        }
    }
    

    @override
    bool move(List<BasicGeographicMap?> geographicMapInterfaceArray, List<GeographicMapCellType?> geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y) {
        final GeographicMapCellPosition geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y);
        this.moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y);
        if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return false;
        } else {
            return true;
        }
    }
    

    @override
    void left(List<BasicGeographicMap?> geographicMapInterfaceArray, List<GeographicMapCellType?> geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer) {
        final GeographicMapCellPosition geographicMapCellPosition = this.getLeftPosition(geographicMapInterfaceArray, layer);
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            final GeographicMapCellPosition possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0]!.getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1);
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            final bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    final TopViewCharacterInterface topViewCharacterInterface = ((layer as TopViewCharacterInterface));
                    topViewCharacterInterface.leftp();
                } else {
                    velocityProperties.getVelocityXBasicDecimalP().setint(0);
                }
            } else {
                final TopViewCharacterInterface topViewCharacterInterface = ((layer as TopViewCharacterInterface));
                topViewCharacterInterface.leftp();
            }
        }
    }
    

    @override
    void right(List<BasicGeographicMap?> geographicMapInterfaceArray, List<GeographicMapCellType?> geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer) {
        final GeographicMapCellPosition geographicMapCellPosition = this.getRightPosition(geographicMapInterfaceArray, layer);
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            final GeographicMapCellPosition possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0]!.getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1);
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            final bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    final TopViewCharacterInterface topViewCharacterInterface = ((layer as TopViewCharacterInterface));
                    topViewCharacterInterface.rightp();
                } else {
                    velocityProperties.getVelocityXBasicDecimalP().setint(0);
                }
            } else {
                final TopViewCharacterInterface topViewCharacterInterface = ((layer as TopViewCharacterInterface));
                topViewCharacterInterface.rightp();
            }
        }
    }
}

