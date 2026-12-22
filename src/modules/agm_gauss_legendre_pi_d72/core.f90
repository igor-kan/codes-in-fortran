module m_agm72_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_agm72_types
    use m_agm72_err
    use m_agm72_ifc
    implicit none
contains
pure function agm_pi(tol, max_it) result(res)
        real(dp), intent(in) :: tol
        integer, intent(in) :: max_it
        type(agm_res_t) :: res
        real(dp) :: a, b, t, p, an, bn
        integer :: k
        a = 1.0_dp
        b = 1.0_dp / sqrt(2.0_dp)
        t = 0.25_dp
        p = 1.0_dp
        res%iterations = 0
        do k = 1, max_it
            an = 0.5_dp * (a + b)
            bn = sqrt(a * b)
            t = t - p * (a - an) ** 2
            a = an
            b = bn
            p = 2.0_dp * p
            res%iterations = k
            if (abs(a - b) <= tol) exit
        end do
        res%value = (a + b) ** 2 / (4.0_dp * t)
        res%residual = abs(a - b)
    end function agm_pi

    pure function agm_demo() result(s)
        real(dp) :: s
        type(agm_res_t) :: r
        r = agm_pi(1.0e-14_dp, 20)
        s = r%value + 0.001_dp * real(r%iterations, dp)
    end function agm_demo
end module m_agm72_core
