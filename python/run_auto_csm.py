# -*- coding: utf-8 -*-
"""
Created on Tue Jun 11 12:31:03 2024

@author: Scott Greenwood
"""

import os
import sys
base_path = os.path.dirname(os.path.abspath(__file__))
sys.path.append(os.path.join(base_path,r'../../AutoCSM/AutoCSM'))
from auto_csm import AutoCSM

if __name__ == "__main__":
    # JSON file path
    json_file_path = 'data/input_specification_frontier_test.json'
    
    # Output Modelica file
    output_path = 'temp'

    # Path to ExaDigiT based project
    project_path = os.path.join(base_path,r"../ORNLSupercomputing/package.mo")
    # Model dependecies
    dependencies = [os.path.join(base_path,r"../../../../Modelica/TRANSFORM-Library/TRANSFORM/package.mo"),
          		    os.path.join(base_path,r"../../../../Modelica/modelica-buildings/Buildings/package.mo")]

    # Example usage
    csm = AutoCSM(language='modelica', architecture='nested', terminal_animation=True)
    csm.input_specification = json_file_path
    csm.output_path = output_path
    # This line creates a project with a file structure for the specified language and architecture
    # csm.create_architecture() # Useful if a project is being created from scratch
    csm.project_path = project_path
    csm.create_model(uniform=[False,False])
    csm.create_fmu(dependencies, experimentSettings={'solver':'Sdirk34hw','tolerance':1e-5})