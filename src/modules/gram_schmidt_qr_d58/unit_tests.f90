program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gsqr_types
    use m_gsqr_core
    use m_gsqr_inv
    use m_gsqr_val
    implicit none
block
        real(dp) :: a(3, 2), q(3, 2), r(2, 2), rec(3, 2), orth
        a = reshape([1.0_dp, 1.0_dp, 0.0_dp, 1.0_dp, 0.0_dp, 1.0_dp], [3, 2])
        call mgs_qr_3x2(a, q, r)
        rec = matmul(q, r)
        orth = dot_product(q(:, 1), q(:, 2))
        call assert_close_dp(orth, 0.0_dp, 1.0e-12_dp)
        call assert_close_dp(rec(2, 2), a(2, 2), 1.0e-12_dp)
        call assert_close_dp(rec(3, 2), a(3, 2), 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
