program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_heun24_types
    use m_heun24_core
    use m_heun24_inv
    use m_heun24_val
    implicit none
block
        real(dp) :: got, exact
        got = heun_decay(1.0_dp, 1.0_dp, 0.01_dp, 100)
        exact = exp(-1.0_dp)
        call assert_close_dp(got, exact, 1.0e-4_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
