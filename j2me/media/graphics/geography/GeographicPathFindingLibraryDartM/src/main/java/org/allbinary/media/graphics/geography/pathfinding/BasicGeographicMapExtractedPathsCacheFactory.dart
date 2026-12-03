// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.media.graphics.geography.pathfinding

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/logic/util/cache/BaseBasicArrayListCache.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListS.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/pathfinding/BasicGeographicMapExtractedPathCacheFactory.dart';

class BasicGeographicMapExtractedPathsCacheFactory extends BaseBasicArrayListCache {
    static final BasicGeographicMapExtractedPathsCacheFactory instance = BasicGeographicMapExtractedPathsCacheFactory();
    int maxConcurrentPaths = 0;
    int maxPaths = 0;

    // Java field initializers run after the base constructor
    void initFieldsBasicGeographicMapExtractedPathsCacheFactory() {
    this.maxConcurrentPaths = 0;
    this.maxPaths = 0;
    }
    

    static BasicGeographicMapExtractedPathsCacheFactory getInstance() {
        return BasicGeographicMapExtractedPathsCacheFactory.instance;
    }
    

    BasicGeographicMapExtractedPathsCacheFactory() {
        this.initFieldsBasicGeographicMapExtractedPathsCacheFactory();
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
    

    BasicArrayList getPaths() {
        if (this.list.size() > 0) {
            return (this.list.removeAt(0) as BasicArrayList);
        } else {
            return BasicArrayListS(this.maxPaths);
        }
    }
    

    void release(BasicArrayList list) {
        for (int index = (list.size() - 1).toInt(); index >= 0; index--) {
            BasicGeographicMapExtractedPathCacheFactory.getInstance().release((list.get(index) as BasicArrayList));
        }
        list.clear();
        this.list.add(list);
    }
}

