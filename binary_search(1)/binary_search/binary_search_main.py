import sys, os
sys.path.append("D:\\Program Files\\Lumerical\\v202\\api\\python") #默认windows lumapi路径
sys.path.append(os. path.dirname(__file__)) #当前目录import os
from algorithms.binary_search import Binary_Search
from lumerical_api.basic_method import *

mat_etch = '1'   # 空气折射率
mat_Si_TE = '2.926197'  # 2d有效折射率（TE模式下）
mat_Si_TM ='2.387184'  # 2d有效折射率（TM模式下）
p_TE = [mat_etch, mat_Si_TE]
p_TM = [mat_etch, mat_Si_TM]
Nx=20 # X方向被划分多少个格子
Ny=20 # Y方向被划分多少个格子
length = 2e-6 # 设计区域长度
width = 2e-6 # 设计区域宽度
dx = length/Nx
dy = length/Ny

def run_optimization():
    fdtd.switchtolayout()
    fdtd.selectall()
    fdtd.delete()
    binary_search = Binary_Search(Nx=Nx, Ny=Ny, dx=dx, dy=dy, mat_1=mat_etch, mat_2=mat_Si_TE,
                                  mat_3=mat_Si_TM, total_steps=100)

 # Randomly generate 400 pixels
    for j in range(20):
        for k in range(20):
            fdtd.addrect()
            fdtd.set('name', k + j * 20)
            fdtd.set('x span', 0.1e-6)
            fdtd.set('y span', 0.1e-6)
            fdtd.set('z span', 0.3e-6)
            fdtd.set('x', -0.95e-6 + k * 0.1e-6)
            fdtd.set('y', 0.95e-6 - 0.1e-6 * j)
            fdtd.set('z', 0)
            mat = binary_search.initilize_design_region()
            index = int(mat[j, k])
            fdtd.set('material', "<Object defined dielectric>")
            fdtd.set('index', p_TE[index])

    #  building fdtd structure
    buliding_structure_init_(fdtd, p_TE)

    #   optimize
    FOM = binary_search.optimize()
    # 最终设计矩阵
    mat = binary_search.update_design_mat()
    return FOM, mat

# 迭代优化
def iteration_optimize():
    update_particle = []
    Fom = 0
    for i in range(5):
        c = run_optimization()
        fom = c[0]
        update_particle1 = [n for a in c[1] for n in a]
        update_particle.append(update_particle1)
        with open('out_2x2um.txt', 'a') as f1:
            f1.write('\n')
            f1.write('\n' + str(c[1]))
            f1.write('\n' + str(fom))
        if fom > Fom :
            Fom = fom
            with open('out_best_2x2um.txt', 'w') as f2:
                f2.write('\n')
                f2.write('\n' + str(update_particle[i]))
                f2.write('\n'+str(Fom))

if __name__ == '__main__':
    fom, mat = run_optimization()
    with open('out_2x2um.txt', 'w') as f:
        f.write('\n' + str(mat))
        f.write('\n' + str(fom))
    # iteration_optimize()
    #input('Press Enter to escape...')