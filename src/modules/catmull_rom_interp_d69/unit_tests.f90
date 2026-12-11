program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_crm69_types
    use m_crm69_core
    use m_crm69_inv
    use m_crm69_val
    implicit none
type(catmull_res_t) :: r
    r = catmull_segment(0.0_dp, 1.0_dp, 2.0_dp, 3.0_dp, 0.0_dp)
    call assert_close_dp(r%value, 1.0_dp, 1.0e-12_dp)
    r = catmull_segment(0.0_dp, 1.0_dp, 2.0_dp, 3.0_dp, 1.0_dp)
    call assert_close_dp(r%value, 2.0_dp, 1.0e-12_dp)
    r = catmull_segment(0.0_dp, 1.0_dp, 2.0_dp, 3.0_dp, 0.5_dp)
    call assert_close_dp(r%value, 1.5_dp, 1.0e-12_dp)
    r = catmull_segment(0.0_dp, 1.0_dp, 4.0_dp, 9.0_dp, 0.5_dp)
    call assert_close_dp(r%value, 2.25_dp, 1.0e-12_dp)
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
