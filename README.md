# Datacenter Cooling model

A thermo-fluid modeling framework developed using open-source Modelica libraries using the 
commercial Dymola IDE to model the cooling system for the Frontier supercomputer at Oak 
Ridge National Laboratory. This framework can be extended to other liquid-cooled systems 
and is part of ExaDigit—an open-source framework for developing comprehensive digital twins 
of liquid-cooled supercomputers. The model is dependent on the AutoCSM workflow wherein the 
Dymola Python interface is used to create a Functional MockUp Interface (FMU) of templated 
models from the cooling library using a JSON-based input specification file. The exported 
FMU can be run with either default values of required inputs or time-series values. 24 hour 
timeseries data of the central energy plant for 04/07/24 has been provided to validate the 
model. Please note that the system load data is calculated using the heat load from the 
central energy plant data. A more accurate representation of the system load is not 
publicly available.

## Requirements
- Dymola IDE
- Modelica Libraries
  - ORNL [TRANSFORM Library](https://github.com/ORNL-Modelica/TRANSFORM-Library)
  - ORNL [AutoCSM Library](https://code.ornl.gov/exadigit/AutoCSM)
  - LBNL [Buildings Library](https://github.com/lbl-srg/modelica-buildings)

# To Run
- Clone the repository
- Open `setup.mos` in a text editor and update the library locations (if needed).
- Open Dymola
  - On the `Simulation` tab, run the script `setup.mos` or load the libraries manually
- Export the FMU: python run_auto_csm.py
- Run the FMU: python run_fmu.py

## Recommended Dymola Flags
 _Note these are automatically set via AutoCSM._
- Copy paste to Dymola command line for performance improvement in editor
```
Advanced.Define.GlobalOptimizations = 2;
Advanced.Translation.SparseActivate = true;
Advanced.Translation.SparseActivateIntegrator = true;
Advanced.Translation.SparseActivateSystems = true;
Advanced.Translation.ODEJacobianForDiscrete = true;
```

## Authors:
Vineet Kumar (kumarv@ornl.gov), Oak Ridge National Laboratory.\
Michael Scott Greenwood (greenwoodms@ornl.gov), Oak Ridge National Laboratory.

## Acknowledgements:
Wesley Brewer (brewerwh@ornl.gov), Oak Ridge National Laboratory.\
Wesley Williams (williamswc@ornl.gov), Oak Ridge National Laboratory. \
Nathan Parkison (parkisonjn@ornl.gov), Oak Ridge National Laboratory. \
David Grant (grantdr@ornl.gov), Oak Ridge National Laboratory.

# Citation:
**Paper**:  V. Kumar et al., “Thermo-Fluid Modeling Framework for Supercomputer Digital Twins: Part 1, Demonstration at Exascale.” In Proceedings of the 2024 American Modelica Conference, Mansfield, CT, USA, October 2024.

**Software**: V. Kumar and M. S. Greenwood. datacenterCoolingModel. Computer Software. https://code.ornl.gov/exadigit/datacenterCoolingModel. USDOE Office of Science (SC), Advanced Scientific Computing Research (ASCR). Web. doi:10.11578/dc.20240628.5.

## License:

ExaDigiT/datacenterCoolingModel is distributed under the terms of both the MIT license and the Apache License (Version 2.0).  
Users may choose either license, at their discretion.  

All new contributions must be made under both the MIT and Apache-2.0 licenses.  
See LICENSE-MIT, LICENSE-APACHE, and COPYRIGHT.txt for details.  

SPDX-License-Identifier: (Apache-2.0 OR MIT)  