program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bm65_types
    use m_bm65_core
    use m_bm65_inv
    use m_bm65_val
    implicit none
block
        integer :: s(20), i
        type(bm_res_t) :: r
        s(1) = 1
        s(2) = 0
        s(3) = 1
        do i = 4, 20
            s(i) = mod(s(i - 1) + s(i - 3), 2)
        end do
        r = berlekamp_massey(s)
        if (r%lfsr_len /= 3) error stop 'wrong linear complexity'
        if (r%conn(0) /= 1) error stop 'connection constant must be one'
        if (r%conn(1) /= 1 .or. r%conn(2) /= 0 .or. r%conn(3) /= 1) error stop 'wrong connection polynomial'
        if (bm_residual(s, r%conn, r%lfsr_len) /= 0) error stop 'recurrence does not reproduce sequence'
        if (bm_residual(s, r%conn, r%lfsr_len - 1) /= 1) error stop 'recurrence is not minimal'
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
