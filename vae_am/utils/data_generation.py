import numpy as np
import cv2
import matplotlib.pyplot as plt


def get_cross(para_list):
    """
    get the matrix representing a cross shape, the period is 2000
    :param l1: length of arm 1
    :param l2: length of arm 2
    :param w1: width of arm 1
    :param w2: width of arm 2
    :param la: local angle between two arms
    :param ga: global angle of the cross
    :return: a 64 x 64 matrix
    """
    assert len(para_list) == 6
    l1, l2, w1, w2, la, ga = para_list
    # initiate two arms
    p = 2000 # unit cell period
    arm1 = np.zeros([64, 64])
    arm2 = np.zeros([64, 64])

    arm1[int((p-w1)/2 * 64/p) : int((p-w1)/2 * 64/p) + int(w1 * 64/p) + 1, \
         int((p-l1)/2 * 64/p) : int((p-l1)/2 * 64/p) + int(l1 * 64/p) + 1] = np.ones([int(w1 * 64/p) + 1, int(l1 * 64/p) + 1])
    arm2[int((p-w2)/2 * 64/p) : int((p-w2)/2 * 64/p) + int(w2 * 64/p) + 1, \
         int((p-l2)/2 * 64/p) : int((p-l2)/2 * 64/p) + int(l2 * 64/p) + 1] = np.ones([int(w2 * 64/p) + 1, int(l2 * 64/p) + 1])

    # rotate arm2 by local angle la
    M1 = cv2.getRotationMatrix2D((32, 32), angle=la, scale=1)
    arm2_rot = cv2.warpAffine(arm2, M1, (64, 64))

    # combine two arms, the value will be clipped later
    cross = arm1 + arm2_rot

    # rotate the cross
    M2 = cv2.getRotationMatrix2D((32, 32), angle=ga, scale=1)
    cross_rot = cv2.warpAffine(cross, M2, (64, 64))

    cross_rot = np.clip(cross_rot, 0, 1)

    cross_rot[cross_rot > 0.5] = 1
    cross_rot[cross_rot <= 0.5] = 0

    return cross_rot


def get_srr(para_list):
    """
    get the matrix representing a srr shape, the period is 2000
    :param l_bottom: length of bottom bar
    :param l_side: length of side bar
    :param w_side1: width of side bar 1
    :param w_side2: width of side bar 2
    :param w_bottom: width of the bottom bar
    :param angle: global angle of the srr
    :return: a 64 x 64 matrix
    """
    assert len(para_list) == 6
    l_bottom, l_side, w_side1, w_side2, w_bottom, angle =  para_list
    # initiate two blocks, block1 is larger
    p = 2000 # unit cell period
    block1 = np.zeros([64, 64])
    block2 = np.zeros([64, 64])


    block1[int((p-l_side)/2 * 64/p) : int((p-l_side)/2 * 64/p) + int(l_side * 64/p) + 1, \
         int((p-l_bottom)/2 * 64/p) : int((p-l_bottom)/2 * 64/p) + int(l_bottom * 64/p) + 1] = np.ones([int(l_side * 64/p) + 1, int(l_bottom * 64/p) + 1])
    block2[int((p-l_side)/2 * 64/p) : int((p-l_side)/2 * 64/p) + int((l_side - w_bottom) * 64/p) + 1, \
    int((p/2 + (-l_bottom/2 + w_side1)) * 64/p) : int((p/2 + (-l_bottom/2 + w_side1)) * 64/p) + int((l_bottom - w_side1 - w_side2) * 64/p) + 1] =\
        np.ones([int((l_side - w_bottom) * 64/p) + 1, int((l_bottom - w_side1 - w_side2) * 64/p) + 1])

    # minus block1 and block2
    srr = block1 - block2

    # rotate the srr
    M = cv2.getRotationMatrix2D((32, 32), angle=angle, scale=1)
    srr_rot = cv2.warpAffine(srr, M, (64, 64))

    srr_rot = np.clip(srr_rot, 0, 1)

    srr_rot[srr_rot > 0.5] = 1
    srr_rot[srr_rot <= 0.5] = 0

    return srr_rot


def get_hshape(para_list):
    """
    get the matrix representing a hshape, the period is 2000, with restrictions when generating
    :param l_middle: length of the middle bar, 600-1100
    :param l_left: length of the left bar, 500-1200
    :param l_right: length of the right bar, 500-1200
    :param w_middle: width of the middle bar, 100-300
    :param w_left: width of the left bar, 100-300
    :param w_right: width of the right bar, 100-300
    :param l_angle: rotation angle of the left bar, -45-45
    :param r_angle: rotation angle of the right bar, -45-45
    :param g_angle: global rotation angle, 0-180
    :return:
    """
    assert len(para_list) == 9
    l_middle, l_left, l_right, w_middle, w_left, w_right, l_angle, r_angle, g_angle =  para_list
    # initiate two 3 bars
    p = 2000 # unit cell period
    bar_middle = np.zeros([64, 64])
    bar_left = np.zeros([64, 64])
    bar_right = np.zeros([64, 64])

    bar_middle[int((p - w_middle) / 2 * 64 / p): int((p - w_middle) / 2 * 64 / p) + int(w_middle * 64 / p) + 1, \
    int((p - l_middle) / 2 * 64 / p): int((p - l_middle) / 2 * 64 / p) + int(l_middle * 64 / p) + 1] = \
        np.ones([int(w_middle * 64/p) + 1, int(l_middle * 64/p) + 1])

    bar_left[int((p - l_left) / 2 * 64 / p): int((p - l_left) / 2 * 64 / p) + int(l_left * 64 / p) + 1, \
    int((p - w_left) / 2 * 64 / p): int((p - w_left) / 2 * 64 / p) + int(w_left * 64 / p) + 1] = \
        np.ones([int(l_left * 64/p) + 1, int(w_left * 64/p) + 1])

    bar_right[int((p - l_right) / 2 * 64 / p): int((p - l_right) / 2 * 64 / p) + int(l_right * 64 / p) + 1, \
    int((p - w_right) / 2 * 64 / p): int((p - w_right) / 2 * 64 / p) + int(w_right * 64 / p) + 1] = \
        np.ones([int(l_right * 64/p) + 1, int(w_right * 64/p) + 1])

    # rotate, translate left and right bars
    M_rot_left = cv2.getRotationMatrix2D((32, 32), angle=l_angle, scale=1)
    bar_left_rot = cv2.warpAffine(bar_left, M_rot_left, (64, 64))
    M_trans_left = np.float32([[1, 0, -l_middle/2 * 64/p], [0, 1, 0]])
    bar_left_trans = cv2.warpAffine(bar_left_rot, M_trans_left, (64, 64))

    M_rot_right = cv2.getRotationMatrix2D((32, 32), angle=r_angle, scale=1)
    bar_right_rot = cv2.warpAffine(bar_right, M_rot_right, (64, 64))
    M_trans_right = np.float32([[1, 0, l_middle/2 * 64/p], [0, 1, 0]])
    bar_right_trans = cv2.warpAffine(bar_right_rot, M_trans_right, (64, 64))

    # add three bars
    hshape = bar_middle + bar_left_trans + bar_right_trans

    # rotate the hshape
    M = cv2.getRotationMatrix2D((32, 32), angle=g_angle, scale=1)
    hshape_rot = cv2.warpAffine(hshape, M, (64, 64))

    hshape_rot = np.clip(hshape_rot, 0, 1)

    hshape_rot[hshape_rot > 0.5] = 1
    hshape_rot[hshape_rot <= 0.5] = 0

    return hshape_rot

def get_geo(geo_name):
    # function to regulate hshape generation
    def judge_out_of_bound(l_side, l_middle, angle):
        max_radius = ((l_middle/2)**2 + (l_side/2)**2 - 2*(l_middle/2)*(l_side/2)*np.cos((90-angle)/180*np.pi))**0.5 + 200
        if max_radius < 1000:
            return True
        else:
            return False

    def judege_side_intersect(l_left, l_right, l_angle, r_angle, l_middle):
        left_x = np.abs(l_left/2 * np.sin(l_angle / 180 * np.pi))
        right_x = np.abs(l_right / 2 * np.sin(r_angle / 180 * np.pi))
        if l_angle * r_angle > 0: # angles have the same sign
            if np.max([left_x, right_x]) < l_middle - 200: # 200 margin
                return True
            else:
                return False
        else:
            if left_x + right_x < l_middle -300:
                return True
            else:
                return False

    # get a random geometry by name
    if geo_name == 'cross':
        l1 = np.random.randint(700, 1700+1)
        l2 = np.random.randint(700, 1700+1)
        w1 = np.random.randint(100, 500+1)
        w2 = np.random.randint(100, 500+1)
        la = np.random.randint(30, 90+1)
        ga = np.random.randint(0, 360+1) # original 90
        par_list = [l1, l2, w1, w2, la, ga]
        geo = get_cross(par_list)
        return geo
    elif geo_name == 'srr':
        l_bottom = np.random.randint(700, 1300 + 1)
        l_side = np.random.randint(700, 1300 + 1)
        w_side1 = np.random.randint(100, 300 + 1)
        w_side2 = np.random.randint(100, 300 + 1)
        w_bottom = np.random.randint(100, 500 + 1)
        angle = np.random.randint(0, 360 + 1) # original 180
        par_list = [l_bottom, l_side, w_side1, w_side2, w_bottom, angle]
        geo = get_srr(par_list)
        return geo
    elif geo_name == 'hshape':
        while True:
            l_middle = np.random.randint(500, 1200 + 1)
            l_left = np.random.randint(500, 1200 + 1)
            l_right = np.random.randint(500, 1200 + 1)
            w_middle = np.random.randint(100, 300 + 1)
            w_left = np.random.randint(100, 300 + 1)
            w_right = np.random.randint(100, 300 + 1)
            l_angle = np.random.randint(-45, 45 + 1)
            r_angle = np.random.randint(-45, 45 + 1)
            g_angle = np.random.randint(0, 360 + 1) # original 180
            par_list = [l_middle, l_left, l_right, w_middle, w_left, w_right, l_angle, r_angle, g_angle]

            # drop condition: middle to outer point larger than p/2, two side bars connect
            if judge_out_of_bound(l_left, l_middle, l_angle) and judge_out_of_bound(l_right, l_middle, r_angle) \
                    and judege_side_intersect(l_left, l_right, l_angle, r_angle, l_middle):
                geo = get_hshape(par_list)
                return geo
            else:
                continue
    else:
        raise Exception('wrong geometry name')


if __name__ == '__main__':

    geo_names = ['cross', 'hshape', 'srr']
    geo_name = geo_names[0]

    while True:
        geo = get_geo(geo_name)

        # plot an save the pattern
        plt.figure()
        # full_frame()
        ax = plt.axes([0, 0, 1, 1], frameon=False)  # left, bottom, width, height
        ax.get_xaxis().set_visible(False)
        ax.get_yaxis().set_visible(False)
        plt.imshow(geo, cmap='gray')
        plt.show()

        np.savetxt(f"../data_collect/1_{geo_name}.txt", geo.flatten(), fmt='%i')


