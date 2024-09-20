within ORNLSupercomputing.Systems.CentralEnergyPlant.Systems.CoolingTowerLoop.BaseClasses.BaseClasses_A;
partial model PartialModel_A
  extends BaseClasses.PartialModel;
  extends ExaDigiT_AutoCSM.BaseClasses.Fluids.PartialTwoPort_across(
                                           final port_a, final
      port_b);
  extends ExaDigiT_AutoCSM.BaseClasses.Fluids.Interface_TwoPort;
end PartialModel_A;
