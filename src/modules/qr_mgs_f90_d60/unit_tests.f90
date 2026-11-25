program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_qmgs_types
    use m_qmgs_core
    use m_qmgs_inv
    use m_qmgs_val
    implicit none
block
        real(dp) :: a(3, 2), q(3, 2), r(2, 2), rec(3, 2)
        a = reshape([1.0_dp, 1.0_dp, 0.0_dp, 1.0_dp, 0.0_dp, 1.0_dp], [3, 2])
        call mgs_qr(3, 2, a, q, r)
        rec = matmul(q, r)
        call assert_close_dp(maxval(abs(rec - a)), 0.0_dp, 1.0e-12_dp)
        call assert_close_dp(dot_product(q(:, 1), q(:, 2)), 0.0_dp, 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
