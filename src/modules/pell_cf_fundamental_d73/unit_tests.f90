program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_sp7_types
    use m_sp7_core
    use m_sp7_inv
    use m_sp7_val
    implicit none
type(pell_res_t) :: r
    r = pell_fundamental(2)
    if (r%x /= 3 .or. r%y /= 2) error stop 'pell d=2'
    r = pell_fundamental(3)
    if (r%x /= 2 .or. r%y /= 1) error stop 'pell d=3'
    r = pell_fundamental(5)
    if (r%x /= 9 .or. r%y /= 4) error stop 'pell d=5'
    r = pell_fundamental(6)
    if (r%x /= 5 .or. r%y /= 2) error stop 'pell d=6'
    r = pell_fundamental(10)
    if (r%x /= 19 .or. r%y /= 6) error stop 'pell d=10'
    r = pell_fundamental(13)
    if (r%x /= 649 .or. r%y /= 180) error stop 'pell d=13'
    r = pell_fundamental(4)
    if (r%x /= 0 .or. r%y /= 0) error stop 'pell square'
    if (r%steps /= 0) error stop 'pell square steps'
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
