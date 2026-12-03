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
// package org.allbinary.media.graphics.geography.pathfinding

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/StdUtil.dart';
import 'package:allbinary/org/allbinary/util/ABHashtable.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListUtil.dart';

class PathCacheFactory {
    static PathCacheFactory pathFactory = PathCacheFactory();
    late BasicArrayListUtil basicArrayListUtil;
    late ABHashtable hashtable;

    // Java field initializers run after the base constructor
    void initFieldsPathCacheFactory() {
    this.basicArrayListUtil = BasicArrayListUtil.getInstance();
    this.hashtable = StdUtil.getInstance().createHashtable();
    }
    

    PathCacheFactory() {
        this.initFieldsPathCacheFactory();
    }
    

    static PathCacheFactory getInstance() {
        return PathCacheFactory.pathFactory;
    }
    

    int getSize() {
        return this.hashtable.size();
    }
    

    void add(int pathId, BasicArrayList list) {
        this.hashtable.put(pathId, list);
    }
    

    void remove(int pathId) {
        this.hashtable.remove(pathId);
    }
    

    void removeAll() {
        this.hashtable.clear();
        if (this.hashtable.size() > 0) {
            throw JException('Exception', "Did not clear");
        }
    }
    

    BasicArrayList getOrCreate(int pathIdInteger) {
        dynamic listCanBeNull = this.hashtable.get(pathIdInteger);
        if (listCanBeNull == null) {
            listCanBeNull = this.basicArrayListUtil.getImmutableInstance();
        }
        return (listCanBeNull as BasicArrayList);
    }
}

