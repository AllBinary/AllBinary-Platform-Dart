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

abstract interface class RTSInterface {
    

    bool isSelfUpgradeable();
    

    bool isCompleted();
    

    int getPercentComplete();
    

    int getLevel();
    

    int getMaxLevel();
    

    int getCost();
    

    void downgrade();
    

    int getDowngradeCost();
    

    bool isDowngradeable();
    

    int getUpgradeCost();
    

    bool isUpgradeable();
    

    void upgrade();
}

