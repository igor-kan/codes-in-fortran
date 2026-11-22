module m_gl3_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gl3_types
    use m_gl3_err
    use m_gl3_ifc
    implicit none
contains
pure function gl3_integrate_p4(a, b) result(val)
        real(dp), intent(in) :: a, b
        real(dp) :: val, mid, half, nodes(3), wts(3), t, fval
        integer :: i
        nodes = [-sqrt(0.6_dp), 0.0_dp, sqrt(0.6_dp)]
        wts = [5.0_dp/9.0_dp, 8.0_dp/9.0_dp, 5.0_dp/9.0_dp]
        mid = 0.5_dp * (a + b)
        half = 0.5_dp * (b - a)
        val = 0.0_dp
        do i = 1, 3
            t = mid + half * nodes(i)
            fval = t**4 + 3.0_dp * (t**2) + 2.0_dp
            val = val + wts(i) * fval
        end do
        val = val * half
    end function gl3_integrate_p4
end module m_gl3_core
