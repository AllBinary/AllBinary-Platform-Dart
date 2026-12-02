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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/thread/ARunnable.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/MultipassState.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/WaypointPathRunnableBase.dart';
import 'package:allbinary/org/allbinary/game/layer/WaypointBehaviorBase.dart';

class MultipassWaypointPathRunnable extends WaypointPathRunnableBase {
    late LogUtil logUtil;
    late BasicArrayListUtil basicArrayListUtil;
    late MultipassState multipassState;
    bool done = false;
    late BasicArrayList list;
    late Object pathFindingInfo;
    late Runnable FIRST_RUNNABLE;
    late Runnable SECOND_RUNNABLE;
    late Runnable END_RUNNABLE;
    late Runnable ALREADY_ENDED_RUNNABLE;
    late Runnable currentPassRunnable;

    // Java field initializers run after the base constructor
    void initFieldsMultipassWaypointPathRunnable() {
    this.logUtil = LogUtil.getInstance();
    this.basicArrayListUtil = BasicArrayListUtil.getInstance();
    this.multipassState = MultipassState();
    this.done = false;
    this.list = this.basicArrayListUtil.getImmutableInstance();
    this.pathFindingInfo = NullUtil.getInstance().NULL_OBJECT;
    this.FIRST_RUNNABLE = FirstRunnable(this);
    this.SECOND_RUNNABLE = SecondRunnable(this);
    this.END_RUNNABLE = EndRunnable(this);
    this.ALREADY_ENDED_RUNNABLE = ARunnable() /* Java anonymous class body: implement it as a named subclass
        

        @override
        void run() {
            throw JException('RuntimeException', '');
        } */;
    this.currentPassRunnable = this.FIRST_RUNNABLE;
    }
    

    MultipassWaypointPathRunnable() {
        this.initFieldsMultipassWaypointPathRunnable();
    }
    

    @override
    void setRunning(bool isRunning) {
        this.runningP = isRunning;
        if (this.runningP) {
            this.reset();
            this.done = false;
        }
    }
    

    @override
    void run() {
        final LogUtil logUtil = LogUtil.getInstance();
        try {
            this.currentPassRunnable.run();
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            final CommonStrings commonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
            }
        }
    }
    

    void reset2() {
        this.multipassState.step = 0;
        this.multipassState.iteration = 0;
        this.multipassState.iteration2 = 0;
        this.pathFindingInfo = NullUtil.getInstance().NULL_OBJECT;
    }
    

    void finish() {
        this.reset2();
        this.currentPassRunnable = this.ALREADY_ENDED_RUNNABLE;
        this.done = true;
    }
    

    @override
    bool isDone() {
        return this.done;
    }
    

    @override
    void reset() {
        this.reset2();
        this.currentPassRunnable = this.FIRST_RUNNABLE;
        this.done = false;
    }
    

    void processFirstRunnable() {
        try {
            this.pathFindingLayer.getWaypointRunnableLogHelper().start(this.pathFindingLayer);
            this.reset2();
            final GeographicMapCellPosition geographicMapCellPosition = this.pathFindingLayer.getCurrentGeographicMapCellPosition();
            if (geographicMapCellPosition == null) {
                throw JException('Exception', "Should never be running here");
            }
            this.pathFindingInfo = this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathFindingInfo(geographicMapCellPosition);
            final PathFindingInfo localPathFindingInfo = (this.pathFindingInfo as PathFindingInfo);
            this.list = this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathsList(geographicMapCellPosition, localPathFindingInfo, this.multipassState);
            if (this.list != this.basicArrayListUtil.getImmutableInstance()) {
                this.END_RUNNABLE.run();
            } else {
                this.currentPassRunnable = this.SECOND_RUNNABLE;
            }
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            final CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
            this.finish();
            }
        }
    }
    

    void processSecondRunnable() {
        try {
            final GeographicMapCellPosition geographicMapCellPosition = this.pathFindingLayer.getCurrentGeographicMapCellPosition();
            final PathFindingInfo localPathFindingInfo = (this.pathFindingInfo as PathFindingInfo);
            this.list = this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathsList(geographicMapCellPosition, localPathFindingInfo, this.multipassState);
            if (this.list != this.basicArrayListUtil.getImmutableInstance()) {
                this.END_RUNNABLE.run();
            }
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            final CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
            this.finish();
            }
        }
    }
    

    void processEndRunnable() {
        try {
            final WaypointBehaviorBase waypointBehavior = this.pathFindingLayer.getWaypointBehavior();
            waypointBehavior.setWaypointPathsList(this.list);
            this.pathFindingLayer.getWaypointRunnableLogHelper().end(this.pathFindingLayer);
        } catch (jcaught) {
            {
                final dynamic e = jcaught;
            final CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
            }
        }
        this.finish();
    }
}

class FirstRunnable extends ARunnable {
    late MultipassWaypointPathRunnable multipassWaypointPathRunnable;

    // Java field initializers run after the base constructor
    void initFieldsFirstRunnable() {
        
    }
        

        FirstRunnable(MultipassWaypointPathRunnable multipassWaypointPathRunnable) {
            this.initFieldsFirstRunnable();
            this.multipassWaypointPathRunnable = multipassWaypointPathRunnable;
        }
        

        @override
        void run() {
            this.multipassWaypointPathRunnable.processFirstRunnable();
        }
}

//    private boolean first = true;
class SecondRunnable extends ARunnable {
    late MultipassWaypointPathRunnable multipassWaypointPathRunnable;

    // Java field initializers run after the base constructor
    void initFieldsSecondRunnable() {
        
    }
        

        SecondRunnable(MultipassWaypointPathRunnable multipassWaypointPathRunnable) {
            this.initFieldsSecondRunnable();
            this.multipassWaypointPathRunnable = multipassWaypointPathRunnable;
        }
        

        @override
        void run() {
            this.multipassWaypointPathRunnable.processSecondRunnable();
        }
}

class EndRunnable extends ARunnable {
    late MultipassWaypointPathRunnable multipassWaypointPathRunnable;

    // Java field initializers run after the base constructor
    void initFieldsEndRunnable() {
        
    }
        

        EndRunnable(MultipassWaypointPathRunnable multipassWaypointPathRunnable) {
            this.initFieldsEndRunnable();
            this.multipassWaypointPathRunnable = multipassWaypointPathRunnable;
        }
        

        @override
        void run() {
            this.multipassWaypointPathRunnable.processEndRunnable();
        }
}

