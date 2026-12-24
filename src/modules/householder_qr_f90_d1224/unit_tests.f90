program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_hqr24_types
    use m_hqr24_core
    use m_hqr24_inv
    use m_hqr24_val
    implicit none
block
        real(dp) :: a(3, 2), q(3, 3), r(3, 2), rec(3, 2)
        a = reshape([1.0_dp, 1.0_dp, 0.0_dp, 1.0_dp, 0.0_dp, 1.0_dp], [3, 2])
        call hh_qr(3, 2, a, q, r)
        rec = matmul(q, r)
        call assert_close_dp(maxval(abs(rec - a)), 0.0_dp, 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
