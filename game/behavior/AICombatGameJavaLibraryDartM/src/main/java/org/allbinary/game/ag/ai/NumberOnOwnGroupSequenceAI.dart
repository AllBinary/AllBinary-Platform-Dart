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
// package org.allbinary.game.ag.ai

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/ai/ArtificialIntelligenceInterface.dart';
import 'package:allbinary/org/allbinary/game/ag/ai/sequence/SequenceAI.dart';
import 'package:allbinary/org/allbinary/game/input/GameInput.dart';
import 'package:allbinary/org/allbinary/game/layer/identification/GroupLayerManagerListener.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';

class NumberOnOwnGroupSequenceAI extends SequenceAI {
    late List<int?> numberOnSameTeam;

    // Java field initializers run after the base constructor
    void initFieldsNumberOnOwnGroupSequenceAI() {
    
    }
    

    NumberOnOwnGroupSequenceAI(List<int?> numberOnSameTeam, List<ArtificialIntelligenceInterface?> artificialIntelligenceInterface, AllBinaryLayer ownerLayerInterface, GameInput gameInput) : super(artificialIntelligenceInterface, ownerLayerInterface, gameInput) {
        this.initFieldsNumberOnOwnGroupSequenceAI();
        
        this.numberOnSameTeam = numberOnSameTeam;
    }
    

    @override
    void processAI(covariant AllBinaryLayerManager allBinaryLayerManager) {
        final AllBinaryLayer layerInterface = this.getOwnerLayerInterface();
        int index = this.getIndex();
        if (this.numberOnSameTeam.length > index) {
            final int size = GroupLayerManagerListener.getInstance().getGroupSizeFromInterface(layerInterface);
            if ((this.numberOnSameTeam[index]!).toInt() > size) {
                this.next();
            }
        }
        super.processAI(allBinaryLayerManager);
    }
}

