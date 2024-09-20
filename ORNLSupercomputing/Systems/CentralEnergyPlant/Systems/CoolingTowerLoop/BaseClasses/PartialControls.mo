within ORNLSupercomputing.Systems.CentralEnergyPlant.Systems.CoolingTowerLoop.BaseClasses;
partial model PartialControls
  extends ExaDigiT_AutoCSM.BaseClasses.Systems.PartialControls(
      redeclare final ControlBus controlBus, redeclare replaceable
      PartialData data constrainedby PartialData);
  outer Structure structure
    annotation (Placement(transformation(extent={{-70,-100},{-50,-80}})));
end PartialControls;
