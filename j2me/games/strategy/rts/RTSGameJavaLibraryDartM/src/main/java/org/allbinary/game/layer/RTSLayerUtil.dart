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
import 'package:allbinary/org/allbinary/game/identification/GroupCommonFactory.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/direction/DirectionFactory.dart';
import 'package:allbinary/org/allbinary/game/GameInfo.dart';
import 'package:allbinary/org/allbinary/game/combat/weapon/WeaponProperties.dart';
import 'package:allbinary/org/allbinary/game/identification/BasicGroupFactory.dart';
import 'package:allbinary/org/allbinary/game/part/PartInterface.dart';
import 'package:allbinary/org/allbinary/game/part/weapon/BasicWeaponPart.dart';
import 'package:allbinary/org/allbinary/logic/StdUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/BaseRaceTrackGeographicMap.dart';
import 'package:allbinary/org/allbinary/util/ABHashtable.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/FakeLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';

class RTSLayerUtil {
    static final RTSLayerUtil instance = RTSLayerUtil();
    late LogUtil logUtil;
    late GroupCommonFactory groupCommonFactory;
    int MAX_RELOAD_TIME = 0;

    // Java field initializers run after the base constructor
    void initFieldsRTSLayerUtil() {
    this.logUtil = LogUtil.getInstance();
    this.groupCommonFactory = GroupCommonFactory.getInstance();
    this.MAX_RELOAD_TIME = Integer.MAX_VALUE ~/ 100000;
    }

    RTSLayerUtil() {
        this.initFieldsRTSLayerUtil();
    }
    

    static RTSLayerUtil getInstance() {
        return RTSLayerUtil.instance;
    }
    

    WeaponProperties createWeaponProperties(WeaponProperties weaponProperties, int currentLevel, int lastLevel) {
        int reloadTime = weaponProperties.getReloadTime();
        if (lastLevel > currentLevel) {
            reloadTime = (reloadTime + 50) as int;
        } else if (lastLevel < currentLevel) {
            reloadTime = (reloadTime - 50) as int;
        }
        final WeaponProperties newWeaponProperties = WeaponProperties(reloadTime, weaponProperties.getTargetingTime(), weaponProperties.getSpeed().getUnscaled(), (weaponProperties.getDamage() ~/ lastLevel * currentLevel).toInt(), weaponProperties.getDissipation());
        return newWeaponProperties;
    }
    

    void downgrade(RTSLayer rtsLayer) {
        rtsLayer.setLevel((rtsLayer.getLevel() - 1).toInt());
        final List<PartInterface?> partInterfaceArray = rtsLayer.getPartInterfaceArray();
        final int size = partInterfaceArray.length;
        late BasicWeaponPart partInterface;
        for (int index = size; --index >= 0; ) {
            partInterface = (partInterfaceArray[index]! as BasicWeaponPart);
            partInterface.setWeaponProperties(this.createWeaponProperties(partInterface.getWeaponProperties(), rtsLayer.getLevel(), (rtsLayer.getLevel() + 1).toInt()));
        }
        rtsLayer.select();
    }
    

    void upgrade(RTSLayer rtsLayer) {
        rtsLayer.setLevel((rtsLayer.getLevel() + 1).toInt());
        final List<PartInterface?> partInterfaceArray = rtsLayer.getPartInterfaceArray();
        final int size = partInterfaceArray.length;
        late BasicWeaponPart partInterface;
        for (int index = size; --index >= 0; ) {
            partInterface = (partInterfaceArray[index]! as BasicWeaponPart);
            partInterface.setWeaponProperties(this.createWeaponProperties(partInterface.getWeaponProperties(), rtsLayer.getLevel(), (rtsLayer.getLevel() - 1).toInt()));
        }
        rtsLayer.select();
    }
    

    int getCostExponential(int cost) {
        return ((cost * cost * cost) ~/ (cost * 1000));
    }
    

    int getWeaponPropertiesCost(WeaponProperties weaponProperties) {
        int cost = ((weaponProperties.getDamage() + weaponProperties.getRange() + ((this.MAX_RELOAD_TIME ~/ weaponProperties.getReloadTime()) >> 1)).toInt());
        cost = this.getCostExponential(cost);
        return (cost).toSigned(32);
    }
    

    int getCost(RTSLayer rtsLayer) {
        int total = 0;
        final List<PartInterface?> partInterfaceArray = rtsLayer.getPartInterfaceArray();
        final int size = partInterfaceArray.length;
        late BasicWeaponPart partInterface;
        late WeaponProperties weaponProperties;
        for (int index = size - 1; index >= 0; index--) {
            partInterface = (partInterfaceArray[index]! as BasicWeaponPart);
            weaponProperties = partInterface.getWeaponProperties();
            total += (this.getWeaponPropertiesCost(weaponProperties)) as int;
        }
        return total;
    }
    

    int getDowngradeCost(RTSLayer rtsLayer) {
        final List<PartInterface?> partInterfaceArray = rtsLayer.getPartInterfaceArray();
        final int size = partInterfaceArray.length;
        int downgradeCost = 0;
        late BasicWeaponPart partInterface;
        late WeaponProperties weaponProperties;
        int downgradeWeaponCost = 0;
        int currentWeaponCost = 0;
        for (int index = size - 1; index >= 0; index--) {
            partInterface = (partInterfaceArray[index]! as BasicWeaponPart);
            weaponProperties = partInterface.getWeaponProperties();
            downgradeWeaponCost = this.getWeaponPropertiesCost(this.createWeaponProperties(weaponProperties, (rtsLayer.getLevel() - 1).toInt(), rtsLayer.getLevel()));
            currentWeaponCost = this.getWeaponPropertiesCost(weaponProperties);
            downgradeCost += ((currentWeaponCost - downgradeWeaponCost)) as int;
        }
        downgradeCost = downgradeCost * 9 ~/ 10;
        this.logUtil.putF(StringMaker().append("Total Cost: ").appendint(downgradeCost).toString(), this, "getDowngradeCost");
        return downgradeCost;
    }
    

    int getUpgradeCost(RTSLayer rtsLayer) {
        int upgradeCost = 0;
        final List<PartInterface?> partInterfaceArray = rtsLayer.getPartInterfaceArray();
        final int size = partInterfaceArray.length;
        late BasicWeaponPart partInterface;
        late WeaponProperties weaponProperties;
        int upgradedWeaponCost = 0;
        int currentWeaponCost = 0;
        for (int index = size - 1; index >= 0; index--) {
            partInterface = (partInterfaceArray[index]! as BasicWeaponPart);
            weaponProperties = partInterface.getWeaponProperties();
            upgradedWeaponCost = this.getWeaponPropertiesCost(this.createWeaponProperties(weaponProperties, (rtsLayer.getLevel() + 1).toInt(), rtsLayer.getLevel()));
            currentWeaponCost = this.getWeaponPropertiesCost(weaponProperties);
            upgradeCost += ((upgradedWeaponCost - currentWeaponCost)) as int;
        }
        this.logUtil.putF(StringMaker().append("Total Cost: ").appendint(upgradeCost).toString(), this, "getUpgradeCost");
        return upgradeCost;
    }
    

    void destroyAndClear(BasicArrayList list) {
        late RTSLayer rtsLayer;
        for (int index = (list.size() - 1).toInt(); index >= 0; index--) {
            rtsLayer = (list.get(index) as RTSLayer);
            rtsLayer.setDestroyed(true);
        }
        list.clear();
    }
    

    ABHashtable createFakeRTSLayerHashtable(BaseRaceTrackGeographicMap baseRaceTrackGeographicMap) {
        final ABHashtable hashtable = StdUtil.getInstance().createHashtable();
        final FakeLayerManager layerManager = FakeLayerManager(GameInfo.NONE);
        layerManager.setGeographicMapInterface(<BasicGeographicMap?>[baseRaceTrackGeographicMap]);
        hashtable.put(AllBinaryGameLayerManager.ID, layerManager);
        hashtable.put(DirectionFactory.getInstance().NAME, DirectionFactory.getInstance().LEFT);
        hashtable.put(this.groupCommonFactory.ID, BasicGroupFactory.getInstance().NONE_ARRAY);
        return hashtable;
    }
}

