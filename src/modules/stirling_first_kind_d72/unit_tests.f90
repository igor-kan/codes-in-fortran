program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_stf72_types
    use m_stf72_core
    use m_stf72_inv
    use m_stf72_val
    implicit none
type(stir1_res_t) :: r
    r = stirling_first(0, 0)
    if (r%value /= 1) error stop 'stirling zero'
    r = stirling_first(4, 1)
    if (r%value /= -6) error stop 'stirling 4 1'
    r = stirling_first(4, 2)
    if (r%value /= 11) error stop 'stirling 4 2'
    r = stirling_first(4, 3)
    if (r%value /= -6) error stop 'stirling 4 3'
    r = stirling_first(4, 4)
    if (r%value /= 1) error stop 'stirling 4 4'
    r = stirling_first(5, 2)
    if (r%value /= -50) error stop 'stirling 5 2'
    r = stirling_first(5, 5)
    if (r%value /= 1) error stop 'stirling 5 5'
    r = stirling_first(6, 3)
    if (r%value /= -225) error stop 'stirling 6 3'
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
