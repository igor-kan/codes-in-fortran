program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gseid_types
    use m_gseid_core
    use m_gseid_inv
    use m_gseid_val
    implicit none
block
        real(dp) :: a(3, 3), b(3), x(3)
        a = reshape([10.0_dp, 1.0_dp, -1.0_dp, &
                     -1.0_dp, 10.0_dp, 2.0_dp, &
                     2.0_dp, -1.0_dp, 10.0_dp], [3, 3])
        b = [11.0_dp, 10.0_dp, 11.0_dp]
        call gauss_seidel_solve(3, a, b, x, 40)
        call assert_close_dp(maxval(abs(matmul(a, x) - b)), 0.0_dp, 1.0e-10_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
