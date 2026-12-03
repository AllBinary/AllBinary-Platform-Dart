/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.media.graphics.geography.map

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/direction/Direction.dart';
import 'package:allbinary/org/allbinary/direction/DirectionFactory.dart';
import 'package:allbinary/org/allbinary/graphics/CellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';

class GeographicMapDirectionUtil {
    static final GeographicMapDirectionUtil instance = GeographicMapDirectionUtil();
    late String MESSAGE;
    late String ERROR;
    late String EQUAL;

    // Java field initializers run after the base constructor
    void initFieldsGeographicMapDirectionUtil() {
    this.MESSAGE = "Cell Position should have been cached!!!";
    this.ERROR = "Error: ";
    this.EQUAL = " == ";
    }
    

    static GeographicMapDirectionUtil getInstance() {
        return GeographicMapDirectionUtil.instance;
    }
    

    GeographicMapDirectionUtil() {
        this.initFieldsGeographicMapDirectionUtil();
    }
    

    Direction getDirectionFromCellPositionToAdjacentCellPosition(GeographicMapCellPosition fromGeographicMapCellPosition, GeographicMapCellPosition toGeographicMapCellPosition) {
        int fromColumn = fromGeographicMapCellPosition.getColumn();
        int fromRow = fromGeographicMapCellPosition.getRow();
        int goColumn = toGeographicMapCellPosition.getColumn();
        int goRow = toGeographicMapCellPosition.getRow();
        DirectionFactory directionFactory = DirectionFactory.getInstance();
        if (fromColumn - 1 == goColumn) {
            return directionFactory.LEFT;
        } else if (fromColumn + 1 == goColumn) {
            return directionFactory.RIGHT;
        } else if (fromRow - 1 == goRow) {
            return directionFactory.UP;
        } else if (fromRow + 1 == goRow) {
            return directionFactory.DOWN;
        } else if (identical(fromGeographicMapCellPosition, toGeographicMapCellPosition)) {
            return directionFactory.NO_DIRECTION;
        } else if (fromRow == goRow && fromColumn == goColumn) {
            throw JException('Exception', this.MESSAGE);
        }
        return directionFactory.NOT_BORDERED_WITH;
    }
    

    Direction getEightDirectionFromCellPositionToAdjacentCellPosition(GeographicMapCellPosition fromGeographicMapCellPosition, GeographicMapCellPosition toGeographicMapCellPosition) {
        int fromColumn = fromGeographicMapCellPosition.getColumn();
        int fromRow = fromGeographicMapCellPosition.getRow();
        int goColumn = toGeographicMapCellPosition.getColumn();
        int goRow = toGeographicMapCellPosition.getRow();
        DirectionFactory directionFactory = DirectionFactory.getInstance();
        if (fromRow == goRow) {
            if (fromColumn - 1 == goColumn) {
                return directionFactory.LEFT;
            } else if (fromColumn + 1 == goColumn) {
                return directionFactory.RIGHT;
            }
        } else if (fromRow - 1 == goRow) {
            if (fromColumn == goColumn) {
                return directionFactory.UP;
            }
            if (fromColumn - 1 == goColumn) {
                return directionFactory.UP_LEFT;
            } else if (fromColumn + 1 == goColumn) {
                return directionFactory.UP_RIGHT;
            }
        } else if (fromRow + 1 == goRow) {
            if (fromColumn == goColumn) {
                return directionFactory.DOWN;
            }
            if (fromColumn - 1 == goColumn) {
                return directionFactory.DOWN_LEFT;
            } else if (fromColumn + 1 == goColumn) {
                return directionFactory.DOWN_RIGHT;
            }
        } else if (identical(fromGeographicMapCellPosition, toGeographicMapCellPosition)) {
            return directionFactory.NO_DIRECTION;
        } else if (fromRow == goRow && fromColumn == goColumn) {
            throw JException('Exception', this.MESSAGE);
        }
        return directionFactory.NOT_BORDERED_WITH;
    }
    

    Direction getDirectionFromCellPositionToCellPosition(GeographicMapCellPosition fromGeographicMapCellPosition, GeographicMapCellPosition toGeographicMapCellPosition) {
        int fromColumn = fromGeographicMapCellPosition.getColumn();
        int fromRow = fromGeographicMapCellPosition.getRow();
        int goColumn = toGeographicMapCellPosition.getColumn();
        int goRow = toGeographicMapCellPosition.getRow();
        DirectionFactory directionFactory = DirectionFactory.getInstance();
        if (fromColumn > goColumn) {
            return directionFactory.LEFT;
        } else if (fromColumn < goColumn) {
            return directionFactory.RIGHT;
        } else if (fromRow > goRow) {
            return directionFactory.UP;
        } else if (fromRow < goRow) {
            return directionFactory.DOWN;
        }
        final StringMaker stringMaker = StringMaker();
        final String string = stringMaker.append(CellPosition.toStringCellPosition(fromGeographicMapCellPosition)).append(" == ").append(CellPosition.toStringCellPosition(toGeographicMapCellPosition)).toString();
        stringMaker.delete(0, stringMaker.length());
        throw JException('Exception', stringMaker.append("Error: ").append(string).toString());
    }
    

    Direction getEightDirectionFromCellPositionToCellPosition(GeographicMapCellPosition fromGeographicMapCellPosition, GeographicMapCellPosition toGeographicMapCellPosition) {
        int fromColumn = fromGeographicMapCellPosition.getColumn();
        int fromRow = fromGeographicMapCellPosition.getRow();
        int goColumn = toGeographicMapCellPosition.getColumn();
        int goRow = toGeographicMapCellPosition.getRow();
        DirectionFactory directionFactory = DirectionFactory.getInstance();
        if (identical(fromGeographicMapCellPosition, toGeographicMapCellPosition)) {
            return directionFactory.NO_DIRECTION;
        } else if (fromRow == goRow) {
            if (fromColumn > goColumn) {
                return directionFactory.LEFT;
            } else if (fromColumn < goColumn) {
                return directionFactory.RIGHT;
            }
        } else if (fromRow > goRow) {
            if (fromColumn > goColumn) {
                return directionFactory.UP_LEFT;
            } else if (fromColumn < goColumn) {
                return directionFactory.UP_RIGHT;
            } else if (fromColumn == goColumn) {
                return directionFactory.UP;
            }
        } else if (fromRow < goRow) {
            if (fromColumn > goColumn) {
                return directionFactory.DOWN_LEFT;
            } else if (fromColumn < goColumn) {
                return directionFactory.DOWN_RIGHT;
            } else if (fromColumn == goColumn) {
                return directionFactory.DOWN;
            }
        }
        StringMaker stringBuffer = StringMaker();
        stringBuffer.append(this.ERROR);
        stringBuffer.append(CellPosition.toStringCellPosition(fromGeographicMapCellPosition));
        stringBuffer.append(this.EQUAL);
        stringBuffer.append(CellPosition.toStringCellPosition(toGeographicMapCellPosition));
        throw JException('Exception', stringBuffer.toString());
    }
}

