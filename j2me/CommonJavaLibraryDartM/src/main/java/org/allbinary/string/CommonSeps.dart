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
// package org.allbinary.string

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';

class CommonSeps {
    static final CommonSeps instance = CommonSeps();
    late String NEW_LINE;
    late String SEMICOLON;
    late String EQUALS;
    late String SPACE;
    late String COMMA;
    late String COLON;
    late String PERIOD;
    late String UNDERSCORE;
    late String COLON_SEP;
    late String COMMA_SEP;
    late String PARENTHESIS_OPEN;
    late String PARENTHESIS_CLOSE;
    late String BRACE_OPEN;
    late String BRACE_CLOSE;
    late String BRACKET_OPEN;
    late String BRACKET_CLOSE;
    late String DASH;
    late String PERCENT;
    late String AMPERSAND;
    late String FORWARD_SLASH;
    late String BACK_SLASH;
    late String QUESTION;
    late String QUOTE;
    late String QUOTE_END;
    late String COMMENT;
    late String INDENT;

    // Java field initializers run after the base constructor
    void initFieldsCommonSeps() {
    this.NEW_LINE = "\n";
    this.SEMICOLON = ";";
    this.EQUALS = "=";
    this.SPACE = " ";
    this.COMMA = ",";
    this.COLON = ":";
    this.PERIOD = ".";
    this.UNDERSCORE = "_";
    this.COLON_SEP = StringMaker().append(this.COLON).append(this.SPACE).toString();
    this.COMMA_SEP = StringMaker().append(this.COMMA).append(this.SPACE).toString();
    this.PARENTHESIS_OPEN = "(";
    this.PARENTHESIS_CLOSE = ")";
    this.BRACE_OPEN = "{";
    this.BRACE_CLOSE = "}";
    this.BRACKET_OPEN = "[";
    this.BRACKET_CLOSE = "]";
    this.DASH = "-";
    this.PERCENT = "%";
    this.AMPERSAND = "&";
    this.FORWARD_SLASH = "/";
    this.BACK_SLASH = "\\";
    this.QUESTION = "?";
    this.QUOTE = "\"";
    this.QUOTE_END = "\",";
    this.COMMENT = "//";
    this.INDENT = "    ";
    }

    CommonSeps() {
        this.initFieldsCommonSeps();
    }
    

    static CommonSeps getInstance() {
        return CommonSeps.instance;
    }
}

