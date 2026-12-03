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
// package org.allbinary.graphics.opengles.shader

import 'package:allbinary/allbinary_java.dart';

class ShaderStrings {
    static final ShaderStrings instance = ShaderStrings();
    late String NO_PROGRAM_HANDLE;
    late String UNIFORM_BLOCK_HANDLE;
    late String UNIFORM_HANDLE;
    late String UNIFORM_ATTRIBUTE_HANDLE;

    // Java field initializers run after the base constructor
    void initFieldsShaderStrings() {
    this.NO_PROGRAM_HANDLE = "No program handle";
    this.UNIFORM_BLOCK_HANDLE = "Uniform Block Handle: ";
    this.UNIFORM_HANDLE = "Uniform Handle: ";
    this.UNIFORM_ATTRIBUTE_HANDLE = "Uniform Attribute Handle: ";
    }

    ShaderStrings() {
        this.initFieldsShaderStrings();
    }
    

    static ShaderStrings getInstance() {
        return ShaderStrings.instance;
    }
}

