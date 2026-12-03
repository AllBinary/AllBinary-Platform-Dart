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
// package org.allbinary.logic.communication.xmlrpc

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/rand/MyRandomFactory.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/ForcedLogUtil.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.dart';
import 'package:allbinary/org/allbinary/string/CommonLabels.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/apache/xmlrpc/NullXmlRpcHandler.dart';
import 'package:allbinary/org/apache/xmlrpc/XmlRpcClient.dart';
import 'package:allbinary/org/apache/xmlrpc/XmlRpcHandler.dart';

class XmlRpcAbeClient {
    static bool isOnline = true;
    late LogUtil logUtil;
    late CommonStrings commonStrings;
    late String remoteMethod;
    late AbeClientInformationInterface clientInfo;
    late XmlRpcHandler client;
    int server = 0;
    int start = 0;
    int maxServers = 0;
    bool isDone = false;
    late String START_SERVER;
    late String TRYING;
    late String SEP;
    late String CLIENT_INFO;
    late String RESULT;
    late String INVALID;
    late String EXCEPTION_IN_CLIENT;
    late String SERVER_REPORTED_ERROR;
    late String UNKNOWN_ERROR;
    late String TRYING_OTHER_SERVERS;
    late String HOST_NOT_RESOLVED_MSG;
    late String HOST_NOT_RESOLVED;
    late MyRandomFactory myRandomFactory;

    // Java field initializers run after the base constructor
    void initFieldsXmlRpcAbeClient() {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    
    
    this.client = NullXmlRpcHandler.NULL_XML_RPC_HANDLER;
    
    this.start = 0;
    this.maxServers = 0;
    
    this.START_SERVER = "Start With Server #";
    this.TRYING = "Trying Server #";
    this.SEP = CommonLabels.getInstance().COLON_SEP;
    this.CLIENT_INFO = "Client Info: \n";
    this.RESULT = CommonLabels.getInstance().RESULT_ + CommonSeps.getInstance().NEW_LINE;
    this.INVALID = "License data is Invalid Trying Other Servers";
    this.EXCEPTION_IN_CLIENT = "Exception in client";
    this.SERVER_REPORTED_ERROR = "Server reported error";
    this.UNKNOWN_ERROR = "Unknown License Retrieval Failure";
    this.TRYING_OTHER_SERVERS = "IOException Trying Other Servers";
    this.HOST_NOT_RESOLVED_MSG = "Not Trying Again Since Host Unresolved";
    this.HOST_NOT_RESOLVED = "Host is unresolved";
    this.myRandomFactory = MyRandomFactory.getInstance();
    }
    

    XmlRpcAbeClient(AbeClientInformationInterface clientInfo, String remoteMethod) {
        this.initFieldsXmlRpcAbeClient();
        this.remoteMethod = remoteMethod;
        this.clientInfo = clientInfo;
        if (clientInfo.getNumberOfLicenseServers() > 1) {
            this.maxServers = ((clientInfo.getNumberOfLicenseServers() - 2).toInt()) as int;
            this.start = ((this.myRandomFactory.getAbsoluteNextInt(this.maxServers) + 1).toInt()) as int;
        } else if (clientInfo.getNumberOfLicenseServers() == 1) {
            this.maxServers = 0;
            this.start = 0;
        }
        this.isDone = false;
        this.server = this.start;
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append(this.START_SERVER);
        stringBuffer.appendint(this.getServer());
        stringBuffer.append(this.SEP);
        stringBuffer.append(clientInfo.getLicenseServer(this.getServer()));
        this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.CONSTRUCTOR);
    }
    

    Object get(dynamic anyType) {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
        return NullUtil.getInstance().NULL_OBJECT;
    }
    

    Object tryAnother(dynamic anyType) {
        if (this.getServer() < this.getMaxServers()) {
            this.setServer((this.getServer() + 1).toInt());
        } else {
            this.setServer(0);
        }
        if (this.getServer() != this.getStart() && !this.isIsDone()) {
            return this.get(anyType);
        } else {
            this.setIsDone(true);
        }
        throw JException('Exception', "Tried All Servers But Still Failed");
    }
    

    AbeClientInformationInterface getClientInfo() {
        return this.clientInfo;
    }
    

    XmlRpcHandler getClient() {
        return this.client;
    }
    

    void setClient(XmlRpcClient client) {
        this.client = client;
    }
    

    int getServer() {
        return this.server;
    }
    

    void setServer(int server) {
        this.server = server;
    }
    

    int getStart() {
        return this.start;
    }
    

    void setStart(int start) {
        this.start = start;
    }
    

    int getMaxServers() {
        return this.maxServers;
    }
    

    void setMaxServers(int maxServers) {
        this.maxServers = maxServers;
    }
    

    bool isIsDone() {
        return this.isDone;
    }
    

    void setIsDone(bool isDone) {
        this.isDone = isDone;
    }
    

    String getRemoteMethod() {
        return this.remoteMethod;
    }
}

