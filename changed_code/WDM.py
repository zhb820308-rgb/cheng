######## IMPORTS ########
# General purpose imports
import numpy as np
from autograd import numpy as npa
import os
import pickle
import sys
import scipy as sp

# Optimization specific imports
from lum_lib.design_region.topology import TopologyOptimization2D
from lum_lib.lumerical_simu_api.load_lumerical_scripts import load_from_lsf
from lum_lib.figure_of_merit.modematch import ModeMatch
from lum_lib.optimization_problem.continuous_optimization_problem import Continuous_Optimization
from lum_lib.optimizers.continuous_optimizers import Adam_Optimizer
from lum_lib.utils.wavelengths import Wavelengths


######## RUNS TOPOLOGY OPTIMIZATION OF A 2D STRUCTURE ########
def runSim_Adam(params, eps_min, eps_max, x_pos, y_pos, filter_R, objective_function):
    ######## DEFINE A 2D TOPOLOGY OPTIMIZATION REGION ########
    geometry = TopologyOptimization2D(params=params, eps_min=eps_min, eps_max=eps_max, x=x_pos, y=y_pos, z=0,
                                      eta=0.5, beta=1, beta_factor=2, filter_R=filter_R)

    ######## DEFINE FIGURE OF MERIT ########
    # The base simulation script defines a field monitor named 'fom' at the point where we want to modematch to the fundamental TE mode
    # norm_p: power to calculate the average of fom over frequencies

    # Define the wavelength of the source, and the wavelength id for each fom calculation
    source_wavelengths = Wavelengths(start=1310e-9, stop=1550e-9, points=2)
    # source_wavelengths = Wavelengths(start=1260e-9, stop=1600e-9, points=35)

    # fom_wavelength_id should be an array to be consistent with the dimension routine
    # center wavelength @1310
    fom1_wavelengths_id = np.array([0])
    # fom1_wavelengths_id = np.arange(0, 11)

    # center wavelength @1550
    fom2_wavelengths_id = np.array([1])
    # fom2_wavelengths_id = np.arange(24, 35)

    mode_fom_dict = {'names': ['fom1', 'fom2'], 'mode_numbers': ['Fundamental TE mode', 'Fundamental TE mode'],
                     'direction': ['Forward', 'Forward'], 'norm_p': [2, 2], }
    fom1 = ModeMatch(monitor_name=mode_fom_dict['names'][0], mode_number=mode_fom_dict['mode_numbers'][0],
                     direction=mode_fom_dict['direction'][0], norm_p=mode_fom_dict['norm_p'][0])
    fom2 = ModeMatch(monitor_name=mode_fom_dict['names'][1], mode_number=mode_fom_dict['mode_numbers'][1],
                     direction=mode_fom_dict['direction'][1], norm_p=mode_fom_dict['norm_p'][1])

    ######## LOAD TEMPLATE SCRIPT AND SUBSTITUTE PARAMETERS ########
    cur_path = os.path.dirname(os.path.abspath(__file__))
    script = load_from_lsf(os.path.join(cur_path, 'WDM.lsf'))

    fom_list = [fom1, fom2]
    fom_wavelength_id_list = [fom1_wavelengths_id, fom2_wavelengths_id]

    opt = Continuous_Optimization(base_script=script, source_wavelengths=source_wavelengths, fom_list=fom_list,
                                  fom_wavelength_id_list=fom_wavelength_id_list,
                                  geometry=geometry, objective_function=objective_function,
                                  use_deps=False, hide_fdtd_cad=False, plot_history=False)

    ######## RUN THE OPTIMIZER ########
    step_iter_list = [30, 20, 20, 20, 20, 20, 20, 20, 20]
    step_num_list = list()
    for i in range(len(step_iter_list)):
        step_num_list.append(np.sum(step_iter_list[:i + 1]))

    optimizer_adam = Adam_Optimizer(optimization_problem=opt,
                                    step_num_list=step_num_list,
                                    step_size=1e-2,
                                    bounds=(0, 1),
                                    direction='max',
                                    device_name='WDM')
    optimizer_adam.run_optimization_stage()

def get_simu_results(eps_path, eps_min, eps_max, x_pos, y_pos, filter_R, objective_function):
    ######## DEFINE A 2D TOPOLOGY OPTIMIZATION REGION ########
    geometry = TopologyOptimization2D(params=None, eps_min=eps_min, eps_max=eps_max, x=x_pos, y=y_pos, z=0,
                                      eta=0.5, beta=1, beta_factor=2, filter_R=filter_R)

    ######## DEFINE FIGURE OF MERIT ########
    # The base simulation script defines a field monitor named 'fom' at the point where we want to modematch to the fundamental TE mode
    # norm_p: power to calculate the average of fom over frequencies

    # Define the wavelength of the source, and the wavelength id for each fom calculation
    source_wavelengths = Wavelengths(start=1310e-9, stop=1550e-9, points=2)
    # source_wavelengths = Wavelengths(start=1260e-9, stop=1600e-9, points=35)

    # fom_wavelength_id should be an array to be consistent with the dimension routine
    # center wavelength @1310
    fom1_wavelengths_id = np.array([0])
    # fom1_wavelengths_id = np.arange(0, 11)

    # center wavelength @1550
    fom2_wavelengths_id = np.array([1])
    # fom2_wavelengths_id = np.arange(24, 35)

    mode_fom_dict = {'names': ['fom1', 'fom2'], 'mode_numbers': ['Fundamental TE mode', 'Fundamental TE mode'],
                     'direction': ['Forward', 'Forward'], 'norm_p': [2, 2], }
    fom1 = ModeMatch(monitor_name=mode_fom_dict['names'][0], mode_number=mode_fom_dict['mode_numbers'][0],
                     direction=mode_fom_dict['direction'][0], norm_p=mode_fom_dict['norm_p'][0])
    fom2 = ModeMatch(monitor_name=mode_fom_dict['names'][1], mode_number=mode_fom_dict['mode_numbers'][1],
                     direction=mode_fom_dict['direction'][1], norm_p=mode_fom_dict['norm_p'][1])

    ######## LOAD TEMPLATE SCRIPT AND SUBSTITUTE PARAMETERS ########
    cur_path = os.path.dirname(os.path.abspath(__file__))
    script = load_from_lsf(os.path.join(cur_path, 'WDM.lsf'))

    fom_list = [fom1, fom2]
    fom_wavelength_id_list = [fom1_wavelengths_id, fom2_wavelengths_id]

    opt = Continuous_Optimization(base_script=script, source_wavelengths=source_wavelengths, fom_list=fom_list,
                                  fom_wavelength_id_list=fom_wavelength_id_list,
                                  geometry=geometry, objective_function=objective_function,
                                  use_deps=False, hide_fdtd_cad=False, plot_history=False)

    opt.initialize()
    with open(os.path.join(eps_path, 'continuous_eps_189.pkl'), 'rb') as file:
        eps_final = pickle.load(file)

    # binarize
    eps_final[eps_final > (eps_min+eps_max)/2] = eps_max
    eps_final[eps_final <= (eps_min+eps_max)/2] = eps_min

    opt.make_final_sim(eps_final, save_path='../')

def check_grad(params, eps_min, eps_max, x_pos, y_pos, filter_R, objective_function):
    ######## DEFINE A 2D TOPOLOGY OPTIMIZATION REGION ########
    geometry = TopologyOptimization2D(params=params, eps_min=eps_min, eps_max=eps_max, x=x_pos, y=y_pos, z=0,
                                      eta=0.5, beta=1, filter_R=filter_R)

    ######## DEFINE FIGURE OF MERIT ########
    # The base simulation script defines a field monitor named 'fom' at the point where we want to modematch to the fundamental TE mode
    # norm_p: power to calculate the average of fom over frequencies

    # Define the wavelength of the source, and the wavelength id for each fom calculation
    source_wavelengths = Wavelengths(start=1310e-9, stop=1550e-9, points=2)
    # source_wavelengths = Wavelengths(start=1260e-9, stop=1600e-9, points=35)

    # fom_wavelength_id should be an array to be consistent with the dimension routine
    # center wavelength @1310
    fom1_wavelengths_id = np.array([0])
    # fom1_wavelengths_id = np.arange(0, 11)
    # center wavelength @1550
    fom2_wavelengths_id = np.array([1])
    # fom2_wavelengths_id = np.arange(24, 35)

    mode_fom_dict = {'names': ['fom1', 'fom2'], 'mode_numbers': ['Fundamental TE mode', 'Fundamental TE mode'],
                     'direction': ['Forward', 'Forward'], 'norm_p': [2, 2], }
    fom1 = ModeMatch(monitor_name=mode_fom_dict['names'][0], mode_number=mode_fom_dict['mode_numbers'][0],
                     direction=mode_fom_dict['direction'][0], norm_p=mode_fom_dict['norm_p'][0])
    fom2 = ModeMatch(monitor_name=mode_fom_dict['names'][1], mode_number=mode_fom_dict['mode_numbers'][1],
                     direction=mode_fom_dict['direction'][1], norm_p=mode_fom_dict['norm_p'][1])

    ######## LOAD TEMPLATE SCRIPT AND SUBSTITUTE PARAMETERS ########
    cur_path = os.path.dirname(os.path.abspath(__file__))
    script = load_from_lsf(os.path.join(cur_path, 'WDM.lsf'))

    fom_list = [fom1, fom2]
    fom_wavelength_id_list = [fom1_wavelengths_id, fom2_wavelengths_id]

    opt = Continuous_Optimization(base_script=script, source_wavelengths=source_wavelengths, fom_list=fom_list,
                                  fom_wavelength_id_list=fom_wavelength_id_list,
                                  geometry=geometry, objective_function=objective_function,
                                  use_deps=False, hide_fdtd_cad=False, plot_history=False)

    ######## Check gradient ########
    # test_para = params * (eps_max - eps_min) + eps_min

    test_para = params

    opt.check_gradient_random(test_params=test_para, dx=1e-2, num_gradients=5, working_dir=None)



if __name__ == '__main__':
    def J(alpha1, alpha2):
        """
        objective function
        """
        return npa.abs(alpha1) + npa.abs(alpha2)

    size_x = 3000  # < Length of the device (in nm). Longer devices typically lead to better performance
    delta_x = 20  # < Size of a pixel along x-axis (in nm)

    size_y = 3000  # < Since we use symmetry, this is only have the extent along the y-axis (in nm)
    delta_y = 20  # < Size of a pixel along y-axis (in nm)

    filter_R = 100  # < Radius of the smoothing filter which removes small features and sharp corners (in nm)

    eps_max = 2.8 ** 2  # < Effective permittivity for a Silicon waveguide with a thickness of 220nm
    eps_min = 2.093  # < Permittivity of the SiO2 cladding

    x_points = int(size_x / delta_x) + 1
    y_points = int(size_y / delta_y) + 1

    x_pos = np.linspace(-size_x / 2, size_x / 2, x_points) * 1e-9
    y_pos = np.linspace(-size_y / 2, size_y / 2, y_points) * 1e-9

    seed = 666
    np.random.seed(seed)
    initial_cond = np.random.rand(x_points*y_points)

    # check_grad(initial_cond, eps_min, eps_max, x_pos, y_pos, filter_R * 1e-9, objective_function=J)

    # runSim_Adam(initial_cond, eps_min, eps_max, x_pos, y_pos, filter_R * 1e-9, objective_function=J)

    eps_path = 'E:\\za\\Course\\adjoint\\adjoint_lumerical\\WDM\\opts_0\\results\\saved_eps'
    get_simu_results(eps_path, eps_min, eps_max, x_pos, y_pos, filter_R * 1e-9, objective_function=J)
