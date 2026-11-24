module m_bisect_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bisect_types
    use m_bisect_err
    use m_bisect_ifc
    implicit none
contains
pure function bisect_cuberoot(target, lo_in, hi_in, steps) result(mid)
        real(dp), intent(in) :: target, lo_in, hi_in
        integer, intent(in) :: steps
        real(dp) :: lo, hi, mid, fm
        integer :: k
        lo = lo_in; hi = hi_in
        do k = 1, steps
            mid = 0.5_dp * (lo + hi)
            fm = mid**3 - target
            if (fm < 0.0_dp) then
                lo = mid
            else
                hi = mid
            end if
        end do
        mid = 0.5_dp * (lo + hi)
    end function bisect_cuberoot
end module m_bisect_core
