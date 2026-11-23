module m_chebf_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_chebf_types
    use m_chebf_err
    use m_chebf_ifc
    implicit none
contains
pure function cheb_tk(k, x) result(val)
        integer, intent(in) :: k
        real(dp), intent(in) :: x
        real(dp) :: t0, t1, tn, val
        integer :: i
        if (k == 0) then
            val = 1.0_dp
            return
        else if (k == 1) then
            val = x
            return
        end if
        t0 = 1.0_dp; t1 = x
        do i = 2, k
            tn = 2.0_dp * x * t1 - t0
            t0 = t1
            t1 = tn
        end do
        val = t1
    end function cheb_tk
end module m_chebf_core
