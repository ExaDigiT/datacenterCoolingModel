within ORNLSupercomputing.Systems.CentralEnergyPlant.BaseClasses;
expandable connector ControlBus
  extends ExaDigiT_AutoCSM.BaseClasses.PartialControlBus;
  outer Structure structure
    annotation (Placement(transformation(extent={{-10,60},{10,80}})));
  Systems.HotWaterLoop.BaseClasses.ControlBus intermediateLoop
    annotation (Dialog(enable=false));
  Systems.CoolingTowerLoop.BaseClasses.ControlBus coolingTowerLoop
    annotation (Dialog(enable=false));
    // Issues of strangeness arrise if these are vectors - perhaps a bug in IDE...
//   Systems.IntermediateLoop.BaseClasses.ControlBus intermediateLoop[structure.intermediateLoop.n_int]
//     annotation (Dialog(enable=false));
//   Systems.CoolingTowerLoop.BaseClasses.ControlBus coolingTowerLoop[structure.coolingTowerLoop.n_int]
//     annotation (Dialog(enable=false));

end ControlBus;
