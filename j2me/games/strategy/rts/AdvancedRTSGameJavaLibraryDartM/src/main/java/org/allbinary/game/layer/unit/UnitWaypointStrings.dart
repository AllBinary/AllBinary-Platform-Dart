/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import 'package:allbinary/org/allbinary/string/CommonLabels.dart';

class UnitWaypointStrings {
    static final UnitWaypointStrings instance = UnitWaypointStrings();
    late String PATHING;
    late String WANDERING;
    late String THINKING;
    late String THINKING_ABOUT_TARGET;
    late String TARGET;
    late String KILL;
    late String STOP;
    late String WAYPOINT_DESTROYED_SHORT;
    late String WAYPOINT_DESTROYED;
    late String ALL_VISITED_SHORT;
    late String ALL_VISITED;
    late String ALREADY_THERE_SHORT;
    late String ALREADY_THERE;
    late String NEXT_PATH_NODE;
    late String u_ALL_VISITED_SHORT;
    late String u_ALREADY_THERE_SHORT;
    late String VISITED_MOST_OF_THE_PATH;
    late String RETURNING_AS_WAYPOINT_PATH_LIST;

    // Java field initializers run after the base constructor
    void initFieldsUnitWaypointStrings() {
    this.PATHING = "Pathing";
    this.WANDERING = "Order?";
    this.THINKING = "Thinking";
    this.THINKING_ABOUT_TARGET = "Hmmm";
    this.TARGET = "Target";
    this.KILL = "Kill!";
    this.STOP = "Stop";
    this.WAYPOINT_DESTROYED_SHORT = "Uh Oh";
    this.WAYPOINT_DESTROYED = "Waypoint Destroyed";
    this.ALL_VISITED_SHORT = "Arrived";
    this.ALL_VISITED = "All Visited";
    this.ALREADY_THERE_SHORT = "Again?";
    this.ALREADY_THERE = "Already There";
    this.NEXT_PATH_NODE = CommonLabels.getInstance().NEXT + " Path Node";
    this.u_ALL_VISITED_SHORT = " Arrived";
    this.u_ALREADY_THERE_SHORT = " Again?";
    this.VISITED_MOST_OF_THE_PATH = " visited most of the path";
    this.RETURNING_AS_WAYPOINT_PATH_LIST = " returning as waypointPathsList was runningWaypointPathList";
    }

    UnitWaypointStrings() {
        this.initFieldsUnitWaypointStrings();
    }
    

    static UnitWaypointStrings getInstance() {
        return UnitWaypointStrings.instance;
    }
}

