program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bgauss_types
    use m_bgauss_core
    use m_bgauss_inv
    use m_bgauss_val
    implicit none
block
        real(dp) :: dg(3), of(2), rh(3), x(3)
        dg = [4.0_dp, 4.0_dp, 4.0_dp]; of = [-1.0_dp, -1.0_dp]; rh = [3.0_dp, 2.0_dp, 3.0_dp]
        call ldlt_tridiag(dg, of, rh, x, 3)
        call assert_close_dp(x(1), 1.0_dp, 1.0e-11_dp)
        call assert_close_dp(x(2), 1.0_dp, 1.0e-11_dp)
        call assert_close_dp(x(3), 1.0_dp, 1.0e-11_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
