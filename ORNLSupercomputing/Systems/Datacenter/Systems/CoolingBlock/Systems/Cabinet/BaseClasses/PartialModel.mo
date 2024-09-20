within ORNLSupercomputing.Systems.Datacenter.Systems.CoolingBlock.Systems.Cabinet.BaseClasses;
partial model PartialModel
  extends ExaDigiT_AutoCSM.BaseClasses.Systems.PartialModel(
    redeclare Summary summary,
    redeclare final ControlBus controlBus,
    redeclare replaceable PartialData data constrainedby
      PartialData,
    redeclare replaceable PartialControls controls
      constrainedby PartialControls,
    redeclare replaceable PartialSources sources
      constrainedby PartialSources);

  inner parameter Structure structure annotation (Placement(
        transformation(extent={{-110,120},{-90,140}})));
end PartialModel;
