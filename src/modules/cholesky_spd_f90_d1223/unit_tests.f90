program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_chold_types
    use m_chold_core
    use m_chold_inv
    use m_chold_val
    implicit none
block
        real(dp) :: a(3, 3), l(3, 3), rec(3, 3)
        a = reshape([4.0_dp, 12.0_dp, -16.0_dp, &
                     12.0_dp, 37.0_dp, -43.0_dp, &
                     -16.0_dp, -43.0_dp, 98.0_dp], [3, 3])
        call cholesky_factor(3, a, l)
        rec = matmul(l, transpose(l))
        call assert_close_dp(maxval(abs(rec - a)), 0.0_dp, 1.0e-11_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
