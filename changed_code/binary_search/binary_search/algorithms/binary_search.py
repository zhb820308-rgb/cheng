import numpy as np
import random, os
from lumerical_api.basic_method import *

class Binary_Search(object):
    def __init__(self, Nx, Ny, dx, dy, mat_1, mat_2, mat_3, total_steps):
        """
        constructor of the Binary search algorithm
        :param Nx: the number of pixels along x axis
        :param Ny: the number of pixels along y axis
        :param dx:
        :param dy:
        :return:
        """
        self.Nx = Nx
        self.Ny = Ny
        self.dx = dx
        self.dy = dy
        self.material_1 = mat_1
        self.material_2 = mat_2
        self.material_3 = mat_3
        self.total_steps = total_steps  # 迭代次数

        self.design_mat = np.ones([self.Ny, self.Nx])
        self.initilize_design_region()
        # 不同偏振下折射率, air, Si
        self.p1 = [self.material_1, self.material_2]  # TE mode
        self.p2 = [self.material_1, self.material_3]  # TM mode

    def initilize_design_region(self):
        """
        初始化设计区域折射率分布
        :return:0,1分布的折射率值
        """
        mat = np.random.rand(self.Ny, self.Nx)
        mat[mat > 0.5] = 1
        mat[mat < 0.5] = 0
        self.design_mat = mat
        return mat

    def update_design_mat(self):
        """
        更新设计区域材料参数
        :return:
        """
        update_design_mat = self.design_mat
        for i in range(20):
            for j in range(20):
                if fdtd.getnamed(str(j+i*20), 'index') == self.p1[0]:
                    update_design_mat[i, j] = 0
                else:
                    update_design_mat[i, j] = 1
        return update_design_mat

    def read_mat(self, p):
        """
        从lumerical读取当时材料折射率值, 并设置当前折射率变量为p
        :param p: 折射率变量
        :return:
        """
        Index =[]
        for j in range(self.Ny):
            for k in range(self.Nx):
                switch_to_layout(fdtd)
                index = fdtd.getnamed(str(k + j * self.Nx), 'index')
                if index != p[0]: # if not air, set to silicon (TE or TM)
                    fdtd.setnamed(str(k + j * self.Nx), 'index', p[1])
                index0 = fdtd.getnamed(str(k + j * self.Nx), 'index')
                Index.append(index0)
        return Index

    def set_mat(self, p):
        """
        设置材料折射率分布
        :param p:
        :return:
        """
        for j in range(self.Ny):
            for k in range(self.Nx):
                switch_to_layout(fdtd)
                fdtd.setnamed(str(k + j * self.Nx), 'index', p[k + j * self.Nx])

    def optimize(self):
        index_TE =self.read_mat(self.p1) # 输入TE模式下的折射率分布
        print("index_TE :", index_TE)
        add_TE_source(fdtd)  # 添加TE模式光源
        fom_TE = fom_modeexpansion(fdtd)[0]  # 计算TE模式下通过上臂的透射率
        print("fom_TE :", fom_TE)

        index_TM = self.read_mat(self.p2)  # 输入TM模式下的折射率分布
        print("index_TM :", index_TM)

        add_TM_source(fdtd) # 添加TM模式光源
        fom_TM = fom_modeexpansion(fdtd)[1]   # 计算TM模式下通过下臂的透射率
        print("fom_TM :", fom_TM)

        FOM = fom_TM*fom_TE
        print("fom乘积", FOM)
        last_iteration_FOM = FOM

        mat_TE = index_TE
        mat_TM = index_TM

        stage = 1

        for i in range(self.total_steps):
            with open('pbs_stage_{}_fom.txt'.format(stage), 'w') as f:
                f.write('fom_te\tfom_tm\tFom\n')
            v = [h for h in range(0, self.Nx * self.Ny)]
            random.shuffle(v)
            for l in range(self.Ny):
                for m in range(self.Nx):
                    original_state_TE = mat_TE[v[m + l * self.Nx]]
                    original_state_TM = mat_TM[v[m + l * self.Nx]]
                    state_TE = original_state_TE
                    state_TM = original_state_TM
                    print("初始状态（TE）：", state_TE)
                    print("初始状态（TM）：", state_TM)

                    # 改变材料状态(TE), 输入输出波导
                    self.set_mat(mat_TE)
                    fdtd.setnamed('input', 'index', self.p1[1])
                    fdtd.setnamed('output1', 'index', self.p1[1])
                    fdtd.setnamed('output2', 'index', self.p1[1])
                    if state_TE == self.p1[0]:  # 如果折射率是空气，变为Si(TE)
                        switch_to_layout(fdtd)
                        fdtd.setnamed(str(v[m + l * self.Nx]), 'index', self.p1[1])
                    else:
                        switch_to_layout(fdtd)
                        fdtd.setnamed(str(v[m + l * self.Nx]), 'index', self.p1[0])

                    add_TE_source(fdtd)

                    # 运行仿真，得到波导1的TE模式透射率
                    fom_te = fom_modeexpansion(fdtd)[0]
                    # 设置变化后的TE模式下的折射率，更新mat_TE列表
                    a = fdtd.getnamed(str(v[m + l * self.Nx]), 'index')
                    mat_TE[v[m + l * self.Nx]] = a  #

                    self.set_mat(mat_TM)
                    fdtd.setnamed('input', 'index', self.p2[1])
                    fdtd.setnamed('output1', 'index', self.p2[1])
                    fdtd.setnamed('output2', 'index', self.p2[1])

                    # 改变材料状态(TM)
                    if state_TM == self.p2[0]:
                        switch_to_layout(fdtd)
                        fdtd.setnamed(str(v[m + l * self.Nx]), 'index', self.p2[1])
                    else:
                        switch_to_layout(fdtd)
                        fdtd.setnamed(str(v[m + l * self.Nx]), 'index', self.p2[0])
                    add_TM_source(fdtd)
                    fom_tm = fom_modeexpansion(fdtd)[1]
                    # 设置变化后的TM模式下的折射率，更新mat_TM列表
                    b = fdtd.getnamed(str(v[m + l * self.Nx]), 'index')
                    mat_TM[v[m + l * self.Nx]] = b

                    ############################
                    if fom_te * fom_tm > FOM:  # 如果更新后FOM提高，保持更新
                        fom1 = fom_te
                        fom2 = fom_tm
                        FOM = fom1*fom2
                    else:  # 如果更新后FOM降低，撤销更新，mat_TE和mat_TM维持原状
                        switch_to_layout(fdtd)
                        mat_TE[v[m + (l * self.Nx)]] = state_TE
                        mat_TM[v[m + (l * self.Nx)]] = state_TM
                        print("保持原来状态（TE）：", state_TE)
                        print("保持原来状态（TM）：", state_TM)

                    print("最终状态（TE）：",  mat_TE[v[m + l * self.Nx]])
                    print("最终状态（TM）：",  mat_TM[v[m + l * self.Nx]])
                    print(fom_te, fom_tm)
                    print("Fom =", FOM)
                    print(m + l * self.Nx)
                    fdtd.save("..\\pbs_simu_file\\pbs_current.fsp")
                    with open('pbs_stage_{}_fom.txt'.format(stage), 'a') as f:
                        f.write(str(fom_te) + '\t' + str(fom_tm) + '\t' + str(FOM) + '\n')

            fdtd.save("..\\pbs_simu_file\\pbs_stage_{}.fsp".format(stage))
            stage += 1
            with open('pbs_stage_{}_TE_mat.txt'.format(stage), 'w') as f:
                f.write(str(mat_TE))
            with open('pbs_stage_{}_TM_mat.txt'.format(stage), 'w') as f:
                f.write(str(mat_TM))

            if FOM-last_iteration_FOM < 0.000025:  # 若遍历Nx x Ny 后FOM提升不明显，终止优化过程。
                break
            else:
                last_iteration_FOM = FOM

        return FOM





