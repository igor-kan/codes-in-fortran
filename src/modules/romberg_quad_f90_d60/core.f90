module m_romb_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_romb_types
    use m_romb_err
    use m_romb_ifc
    implicit none
contains
function romberg_integrate(fn, a, b, max_k) result(res)
        procedure(scalar_fn) :: fn
        real(dp), intent(in) :: a, b
        integer, intent(in) :: max_k
        real(dp) :: res, r(12, 12), h, s
        integer :: i, j, m, nstep, pow4
        nstep = 1
        h = b - a
        r(1, 1) = 0.5_dp * h * (fn(a) + fn(b))
        do i = 2, max_k
            h = 0.5_dp * h
            s = 0.0_dp
            do m = 1, nstep
                s = s + fn(a + dble(2*m - 1) * h)
            end do
            r(i, 1) = 0.5_dp * r(i - 1, 1) + h * s
            nstep = nstep * 2
            pow4 = 4
            do j = 2, i
                r(i, j) = r(i, j - 1) + (r(i, j - 1) - r(i - 1, j - 1)) / dble(pow4 - 1)
                pow4 = pow4 * 4
            end do
        end do
        res = r(max_k, max_k)
    end function romberg_integrate
end module m_romb_core
