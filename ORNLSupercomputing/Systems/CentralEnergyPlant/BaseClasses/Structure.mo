within ORNLSupercomputing.Systems.CentralEnergyPlant.BaseClasses;
record Structure
  extends ExaDigiT_AutoCSM.Icons.Structure;
  parameter ExaDigiT_AutoCSM.Templates.Structure hotWaterLoop
    annotation (Placement(transformation(extent={{-30,-6},{-10,14}})));
  parameter ExaDigiT_AutoCSM.Templates.Structure coolingTowerLoop
    annotation (Placement(transformation(extent={{10,-6},{30,14}})));
end Structure;
