program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_hct68_types
    use m_hct68_core
    use m_hct68_inv
    use m_hct68_val
    implicit none
call assert_close_dp(hermite_cubic(0.0_dp, 1.0_dp, 0.0_dp, 1.0_dp, 0.0_dp, 3.0_dp, 0.5_dp), 0.125_dp, 1.0e-12_dp)
    call assert_close_dp(hermite_cubic(0.0_dp, 2.0_dp, 0.0_dp, 8.0_dp, 0.0_dp, 12.0_dp, 1.5_dp), 3.375_dp, 1.0e-12_dp)
    call assert_close_dp(hermite_cubic(0.0_dp, 1.0_dp, 1.0_dp, 3.0_dp, 2.0_dp, 2.0_dp, 0.5_dp), 2.0_dp, 1.0e-12_dp)
    call assert_close_dp(hermite_cubic(0.0_dp, 1.0_dp, 4.0_dp, 7.0_dp, -1.0_dp, 5.0_dp, 0.0_dp), 4.0_dp, 1.0e-12_dp)
    call assert_close_dp(hermite_cubic(0.0_dp, 1.0_dp, 4.0_dp, 7.0_dp, -1.0_dp, 5.0_dp, 1.0_dp), 7.0_dp, 1.0e-12_dp)
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
