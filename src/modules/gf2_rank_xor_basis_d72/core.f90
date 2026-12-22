module m_gfr72_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gfr72_types
    use m_gfr72_err
    use m_gfr72_ifc
    implicit none
contains
pure function gf2_rank_bits(rows_bits, ncols) result(res)
        integer, intent(in) :: rows_bits(:), ncols
        type(gf2_rank_res_t) :: res
        integer :: basis(0:31)
        integer :: i, col, v, rank
        res%rows = size(rows_bits)
        res%cols = ncols
        res%rank = 0
        if (ncols <= 0 .or. ncols > 30) return
        basis = 0
        rank = 0
        do i = 1, size(rows_bits)
            v = rows_bits(i)
            do col = ncols - 1, 0, -1
                if (btest(v, col)) then
                    if (basis(col) /= 0) then
                        v = ieor(v, basis(col))
                    else
                        basis(col) = v
                        rank = rank + 1
                        exit
                    end if
                end if
            end do
        end do
        res%rank = rank
    end function gf2_rank_bits

    pure function gfr_demo() result(s)
        real(dp) :: s
        type(gf2_rank_res_t) :: r
        r = gf2_rank_bits([3, 6, 5], 3)
        s = real(r%rank + r%rows + r%cols, dp)
    end function gfr_demo
end module m_gfr72_core
