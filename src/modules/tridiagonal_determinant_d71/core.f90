module m_tdd71_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_tdd71_types
    use m_tdd71_err
    use m_tdd71_ifc
    implicit none
contains
pure function tridiag_det(lo, di, up) result(res)
        real(dp), intent(in) :: lo(:), di(:), up(:)
        type(tridiag_res_t) :: res
        real(dp), allocatable :: detv(:)
        integer :: n, i
        n = size(di)
        res%n = n
        res%empty = (n == 0)
        if (n == 0) then
            res%determinant = 0.0_dp
            return
        end if
        allocate(detv(n))
        detv(1) = di(1)
        if (n >= 2) detv(2) = di(2) * detv(1) - lo(1) * up(1)
        do i = 3, n
            detv(i) = di(i) * detv(i - 1) - lo(i - 1) * up(i - 1) * detv(i - 2)
        end do
        res%determinant = detv(n)
    end function tridiag_det

    pure function tdd_demo() result(s)
        real(dp) :: s
        type(tridiag_res_t) :: r
        r = tridiag_det([1.0_dp, 1.0_dp], [2.0_dp, 2.0_dp, 2.0_dp], [1.0_dp, 1.0_dp])
        s = r%determinant + real(r%n, dp)
    end function tdd_demo
end module m_tdd71_core
