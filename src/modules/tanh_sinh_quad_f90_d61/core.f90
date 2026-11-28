module m_tsq_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_tsq_types
    use m_tsq_err
    use m_tsq_ifc
    implicit none
contains
pure function tanh_sinh(fn, level) result(res)
        procedure(scalar_fn) :: fn
        integer, intent(in) :: level
        type(quad_res_t) :: res
        real(dp) :: h, t, x, w, u, ch, pi
        integer :: j, npts
        pi = acos(-1.0_dp)
        h = 1.0_dp / real(2 ** level, dp)
        npts = 6 * 2 ** level
        res%val = 0.0_dp
        res%level = level
        do j = -npts, npts
            t = real(j, dp) * h
            u = 0.5_dp * pi * sinh(t)
            ch = cosh(t)
            x = tanh(u)
            w = 0.5_dp * pi * ch / (cosh(u) * cosh(u)) * h
            if (w > 0.0_dp .and. abs(x) < 1.0_dp) then
                res%val = res%val + w * fn(x)
            end if
        end do
    end function tanh_sinh
end module m_tsq_core
