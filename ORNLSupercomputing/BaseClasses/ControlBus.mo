within ORNLSupercomputing.BaseClasses;
expandable connector ControlBus
  extends ExaDigiT_AutoCSM.BaseClasses.PartialControlBus;
  outer Structure structure
annotation (Placement(transformation(extent={{-10,60},{10,80}})));

//   parameter Integer nDatacenters=1;
//   parameter Integer nCentralEnergyPlants=1;
//
//   Systems.CentralEnergyPlant.BaseClasses.ControlBus CentralEnergyPlant[nCentralEnergyPlants]
//     annotation (Dialog(enable=false));
//   Systems.Datacenter.BaseClasses.ControlBus Datacenter[nDatacenters]
//     annotation (Dialog(enable=false));
end ControlBus;
