import lumapi
import os
fdtd = lumapi.FDTD(hide=False)

# lumerical 建立仿真模型
def buliding_structure_init_(fdtd, p, init_simu_path):
    """
    p: a list of index [air, Si]
    """
    # INPUT WAVEGUIDE
    fdtd.addrect()
    fdtd.set('name', 'input')
    fdtd.set('x span', 3.1e-6)
    fdtd.set('y span', 0.5e-6)
    fdtd.set('z span', 0.3e-6)
    fdtd.set('x', -2.55e-6)
    fdtd.set('y', 0)
    fdtd.set('z', 0)
    fdtd.set('material', "<Object defined dielectric>")
    fdtd.set('index', p[1])

    # OUTPUT1 WAVEGUIDES
    fdtd.addrect()
    fdtd.set('name', 'output1')
    fdtd.set('x span', 3.1e-6)
    fdtd.set('y span', 0.5e-6)
    fdtd.set('z span', 0.3e-6)
    fdtd.set('x', 2.55e-6)
    fdtd.set('y', 0.75e-6)
    fdtd.set('z', 0)
    fdtd.set('material', "<Object defined dielectric>")
    fdtd.set('index', p[1])

    # OUTPUT2 WAVEGUIDES
    fdtd.addrect()
    fdtd.set('name', 'output2')
    fdtd.set('x span', 3.1e-6)
    fdtd.set('y span', 0.5e-6)
    fdtd.set('z span', 0.3e-6)
    fdtd.set('x', 2.55e-6)
    fdtd.set('y', -0.75e-6)
    fdtd.set('z', 0)
    fdtd.set('material', "<Object defined dielectric>")
    fdtd.set('index', p[1])

    # ADD FDTD
    fdtd.addfdtd()
    fdtd.set('dimension', '2D')
    fdtd.set('x span', 6e-6)
    fdtd.set('y span', 3.4e-6)
    fdtd.set('x', -0.45e-6)
    fdtd.set('y', 0)
    fdtd.set("allow symmetry on all boundaries",1)
    #fdtd.set("same settings on all boundaries", 0)
    #fdtd.set("pml layers", 26)
    fdtd.set("index",1.44)
    fdtd.set("mesh type","uniform")
    fdtd.set("dx",0.02e-6)
    fdtd.set("dy", 0.02e-6)

    # add time monitor
    fdtd.addtime(name="time")

    # add field monitor
    fdtd.addpower(name="T1", monitor_type=3, x=1.6e-6, y=0.7e-6, z=0, y_span=1e-6)
    fdtd.addpower(name="T2", monitor_type=3, x=1.6e-6, y=-0.7e-6, z=0, y_span=1e-6)
    fdtd.addprofile(name="E_field", monitor_type=7, x=-0.3e-6, y=0, z=0, x_span=5.5e-6, y_span=2.8e-6)

    # 添加模式分析器
    fdtd.addmodeexpansion()
    fdtd.set("name", "mode_exp1")
    fdtd.set("mode selection", "fundamental TE mode")
    fdtd.set("x", 1.3e-6)
    fdtd.set("y", 0.7e-6)
    fdtd.set("z", 0)
    fdtd.set("y span", 1e-6)
    fdtd.set("z span", 0)
    # set the field monitor to be used by the expansion monitor
    fdtd.select("mode_exp1")
    fdtd.setexpansion("out_1", "T1")

    fdtd.addmodeexpansion()
    fdtd.set("name", "mode_exp2")
    fdtd.set("mode selection", "fundamental TM mode")
    fdtd.set("x", 1.3e-6)
    fdtd.set("y", -0.7e-6)
    fdtd.set("z", 0)
    fdtd.set("y span", 1e-6)
    fdtd.set("z span", 0)
    # set the field monitor to be used by the expansion monitor
    fdtd.select("mode_exp2")
    fdtd.setexpansion("out_2", "T2")
    #set mode sources, initialized as TM source
    fdtd.addmode(name="TM", mode_selection=3, x=-3.1e-6, y=0, y_span=5.6e-6, z=0, z_span=6.12e-6,\
                 wavelength_start=1.31e-6, wavelength_stop=1.31e-6)
    # save
    fdtd.save(os.path.join(init_simu_path,'init_simu.fsp'))

def fom_modeexpansion(fdtd):
    """
    get result from modeexpansion
    """
    fdtd.run()
    expansion_1 = fdtd.getresult("mode_exp1", "expansion for out_1") # TE mode
    fom1 = fdtd.getattribute(expansion_1, "T_forward")
    expansion_2 = fdtd.getresult("mode_exp2", "expansion for out_2") # TM mode
    fom2 = fdtd.getattribute(expansion_2, "T_forward")
    return fom1, fom2

def switch_to_layout(fdtd):
    """
        lum切换到可编辑模式
        """
    fdtd.switchtolayout()

# def calculate_fom(fdtd):
#     """
#     计算fom值并替换相应的光源
#     """
#     fom = fom_modeexpansion(fdtd)
#     add_TM_source(fdtd)
#     fom_tm = fom[1]
#     add_TE_source(fdtd)
#     fom_te =fom[0]
#     FOM = fom_te * fom_tm
#     return FOM,fom_te,fom_tm

def add_TM_source(fdtd):
    switch_to_layout(fdtd)
    fdtd.select("TE")
    fdtd.delete()
    fdtd.addmode(name="TM", mode_selection=3, x=-3.1e-6, y=0, y_span=5.6e-6, z=0, z_span=6.12e-6,\
                 wavelength_start=1.31e-6, wavelength_stop=1.31e-6)

def add_TE_source(fdtd):
    switch_to_layout(fdtd)
    fdtd.select("TM")
    fdtd.delete()
    fdtd.addmode(name="TE", mode_selection=2, x=-3.1e-6, y=0,\
                 y_span=5.6e-6, z=0, z_span=6.12e-6, wavelength_start=1.31e-6, wavelength_stop=1.31e-6)




if __name__ == "__main__":
    fdtd = lumapi.FDTD(hide=False)
    buliding_structure_init_(fdtd, p=[1, 2.926197])
    input('Press Enter to escape...')
