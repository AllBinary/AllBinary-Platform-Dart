// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.media.graphics.geography.pathfinding

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/util/cache/BaseBasicArrayListCache.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListS.dart';

class BasicGeographicMapExtractedPathCacheFactory extends BaseBasicArrayListCache {
    static final BasicGeographicMapExtractedPathCacheFactory instance = BasicGeographicMapExtractedPathCacheFactory();
    int maxConcurrentPaths = 0;
    int maxPaths = 0;

    // Java field initializers run after the base constructor
    void initFieldsBasicGeographicMapExtractedPathCacheFactory() {
    this.maxConcurrentPaths = 0;
    this.maxPaths = 0;
    }
    

    static BasicGeographicMapExtractedPathCacheFactory getInstance() {
        return BasicGeographicMapExtractedPathCacheFactory.instance;
    }
    

    BasicGeographicMapExtractedPathCacheFactory() {
        this.initFieldsBasicGeographicMapExtractedPathCacheFactory();
    }
    

    void init(int maxConcurrentPaths, int maxPaths) {
        if (maxConcurrentPaths != this.maxConcurrentPaths) {
            for (int index = maxConcurrentPaths; index >= this.maxConcurrentPaths; index--) {
                this.list.add(BasicArrayListS(maxPaths));
            }
            this.maxConcurrentPaths = maxConcurrentPaths;
        }
        this.maxPaths = maxPaths;
    }
    

    BasicArrayList getPath() {
        if (this.list.size() > 0) {
            return (this.list.removeAt(0) as BasicArrayList);
        } else {
            return BasicArrayListS(this.maxPaths);
        }
    }
    

    void release(BasicArrayList list) {
        list.clear();
        this.list.add(list);
    }
}

