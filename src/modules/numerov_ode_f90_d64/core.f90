module m_nv64_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_nv64_types
    use m_nv64_err
    use m_nv64_ifc
    implicit none
contains
pure function numerov_cos(k, h, steps) result(res)
        real(dp), intent(in) :: k, h
        integer, intent(in) :: steps
        type(numerov_res_t) :: res
        real(dp) :: a, y0, y1, y2, kh
        integer :: i
        allocate(res%y(0:steps))
        res%n = steps
        kh = k * h
        a = kh * kh / 12.0_dp
        y0 = 1.0_dp
        y1 = 1.0_dp - 0.5_dp * kh * kh + kh**4 / 24.0_dp - kh**6 / 720.0_dp
        res%y(0) = y0
        if (steps >= 1) res%y(1) = y1
        do i = 1, steps - 1
            y2 = (2.0_dp * (1.0_dp - 5.0_dp * a) * y1 - (1.0_dp + a) * y0) / (1.0_dp + a)
            res%y(i + 1) = y2
            y0 = y1
            y1 = y2
        end do
    end function numerov_cos

    pure function numerov_demo(h, steps) result(s)
        real(dp), intent(in) :: h
        integer, intent(in) :: steps
        real(dp) :: s
        type(numerov_res_t) :: r
        r = numerov_cos(1.0_dp, h, steps)
        s = r%y(steps)
    end function numerov_demo
end module m_nv64_core
