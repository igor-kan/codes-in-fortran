module m_gl7_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gl7_types
    use m_gl7_err
    use m_gl7_ifc
    implicit none
contains
pure function quad2d_tensor(f, ax, bx, ay, by) result(res)
        procedure(func2_fn) :: f
        real(dp), intent(in) :: ax, bx, ay, by
        type(quad2d_res_t) :: res
        real(dp) :: xn(3), w(3), hx, hy, acc
        integer :: i, j
        res%value = 0.0_dp
        res%nodes = 0
        res%ok = .false.
        if (bx <= ax .or. by <= ay) return
        xn = [-sqrt(0.6_dp), 0.0_dp, sqrt(0.6_dp)]
        w = [5.0_dp / 9.0_dp, 8.0_dp / 9.0_dp, 5.0_dp / 9.0_dp]
        hx = 0.5_dp * (bx - ax)
        hy = 0.5_dp * (by - ay)
        acc = 0.0_dp
        do j = 1, 3
            do i = 1, 3
                acc = acc + w(i) * w(j) * f( &
                    ax + hx * (xn(i) + 1.0_dp), &
                    ay + hy * (xn(j) + 1.0_dp))
            end do
        end do
        res%value = acc * hx * hy
        res%nodes = 9
        res%ok = .true.
    end function quad2d_tensor

    pure function quad_f_xy(x, y) result(z)
        real(dp), intent(in) :: x, y
        real(dp) :: z
        z = x * y
    end function quad_f_xy

    pure function quad_f_one(x, y) result(z)
        real(dp), intent(in) :: x, y
        real(dp) :: z
        z = 1.0_dp + 0.0_dp * (x + y)
    end function quad_f_one

    pure function quad_f_x2y2(x, y) result(z)
        real(dp), intent(in) :: x, y
        real(dp) :: z
        z = x * x * y * y
    end function quad_f_x2y2

    pure function gl7_demo() result(s)
        real(dp) :: s
        type(quad2d_res_t) :: r
        r = quad2d_tensor(quad_f_x2y2, 0.0_dp, 1.0_dp, 0.0_dp, 1.0_dp)
        s = r%value + 0.001_dp * real(r%nodes, dp)
    end function gl7_demo
end module m_gl7_core
