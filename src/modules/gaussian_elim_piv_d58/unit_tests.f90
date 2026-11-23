program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gepp_types
    use m_gepp_core
    use m_gepp_inv
    use m_gepp_val
    implicit none
block
        real(dp) :: a(2, 2), b(2), x(2)
        a = reshape([0.0_dp, 2.0_dp, 1.0_dp, 1.0_dp], [2, 2])
        b = [3.0_dp, 5.0_dp]
        call gepp_solve(a, b, x, 2)
        call assert_close_dp(x(1), 1.0_dp, 1.0e-11_dp)
        call assert_close_dp(x(2), 3.0_dp, 1.0e-11_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
