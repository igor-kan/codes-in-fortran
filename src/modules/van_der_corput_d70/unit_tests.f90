program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_vdc70_types
    use m_vdc70_core
    use m_vdc70_inv
    use m_vdc70_val
    implicit none
type(vdc_res_t) :: r
    r = vdc_sequence(4, 2)
    if (r%n /= 4) error stop 'vdc n'
    if (r%base /= 2) error stop 'vdc base'
    call assert_close_dp(r%values(1), 0.5_dp, 1.0e-15_dp)
    call assert_close_dp(r%values(2), 0.25_dp, 1.0e-15_dp)
    call assert_close_dp(r%values(3), 0.75_dp, 1.0e-15_dp)
    call assert_close_dp(r%values(4), 0.125_dp, 1.0e-15_dp)
    r = vdc_sequence(3, 10)
    call assert_close_dp(r%values(1), 0.1_dp, 1.0e-14_dp)
    call assert_close_dp(r%values(2), 0.2_dp, 1.0e-14_dp)
    call assert_close_dp(r%values(3), 0.3_dp, 1.0e-14_dp)
    r = vdc_sequence(0, 2)
    if (size(r%values) /= 0) error stop 'vdc empty'
    r = vdc_sequence(5, 1)
    if (size(r%values) /= 0) error stop 'vdc bad base'
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
