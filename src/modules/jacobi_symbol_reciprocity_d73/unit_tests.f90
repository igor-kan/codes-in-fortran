program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_js7_types
    use m_js7_core
    use m_js7_inv
    use m_js7_val
    implicit none
type(jacobi_res_t) :: r
    r = jacobi_symbol(1, 7)
    if (r%value /= 1) error stop 'jacobi one'
    r = jacobi_symbol(2, 3)
    if (r%value /= -1) error stop 'jacobi 2/3'
    r = jacobi_symbol(2, 5)
    if (r%value /= -1) error stop 'jacobi 2/5'
    r = jacobi_symbol(2, 7)
    if (r%value /= 1) error stop 'jacobi 2/7'
    r = jacobi_symbol(2, 9)
    if (r%value /= 1) error stop 'jacobi 2/9'
    r = jacobi_symbol(2, 11)
    if (r%value /= -1) error stop 'jacobi 2/11'
    r = jacobi_symbol(3, 7)
    if (r%value /= -1) error stop 'jacobi 3/7'
    r = jacobi_symbol(3, 13)
    if (r%value /= 1) error stop 'jacobi 3/13'
    r = jacobi_symbol(5, 9)
    if (r%value /= 1) error stop 'jacobi 5/9'
    r = jacobi_symbol(6, 15)
    if (r%value /= 0) error stop 'jacobi 6/15'
    r = jacobi_symbol(2, 4)
    if (r%value /= 0) error stop 'jacobi even modulus'
    if (r%a /= 2 .or. r%n /= 4) error stop 'jacobi fields'
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
