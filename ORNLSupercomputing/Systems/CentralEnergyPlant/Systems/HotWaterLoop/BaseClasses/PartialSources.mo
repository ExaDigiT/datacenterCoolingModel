within ORNLSupercomputing.Systems.CentralEnergyPlant.Systems.HotWaterLoop.BaseClasses;
partial model PartialSources
  extends ExaDigiT_AutoCSM.BaseClasses.Systems.PartialSources(
      redeclare final ControlBus controlBus, redeclare replaceable
      PartialData data constrainedby PartialData);
  outer Structure structure
    annotation (Placement(transformation(extent={{-70,-100},{-50,-80}})));
end PartialSources;
