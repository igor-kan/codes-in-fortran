program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gfr72_types
    use m_gfr72_core
    use m_gfr72_inv
    use m_gfr72_val
    implicit none
type(gf2_rank_res_t) :: r
    r = gf2_rank_bits([3, 1], 2)
    if (r%rank /= 2) error stop 'gf2 2x2 rank'
    if (r%rows /= 2 .or. r%cols /= 2) error stop 'gf2 dims'
    r = gf2_rank_bits([3, 6, 5], 3)
    if (r%rank /= 2) error stop 'gf2 dependent rows'
    r = gf2_rank_bits([7], 3)
    if (r%rank /= 1) error stop 'gf2 single row'
    r = gf2_rank_bits([0, 0, 0], 3)
    if (r%rank /= 0) error stop 'gf2 zero matrix'
    r = gf2_rank_bits([1, 2, 4], 3)
    if (r%rank /= 3) error stop 'gf2 identity rank'
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
