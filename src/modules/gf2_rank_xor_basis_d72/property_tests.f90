program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gfr72_types
    use m_gfr72_core
    use m_gfr72_conc
    use m_gfr72_inv
    implicit none
type(gf2_rank_res_t) :: r, r2, r3
    integer :: rows(4), trans(4), rows2(8), trial, i, j
    do trial = 1, 6
        do i = 1, 4
            rows(i) = mod(trial * 5 + i * 3, 16)
        end do
        r = gf2_rank_bits(rows, 4)
        if (r%rank < 0 .or. r%rank > 4) error stop 'gf2 prop bounds'
        if (r%rows /= 4 .or. r%cols /= 4) error stop 'gf2 prop dims'
        trans = 0
        do i = 1, 4
            do j = 1, 4
                if (btest(rows(i), j - 1)) trans(j) = ibset(trans(j), i - 1)
            end do
        end do
        r2 = gf2_rank_bits(trans, 4)
        if (r%rank /= r2%rank) error stop 'gf2 prop transpose'
        rows2(1:4) = rows
        rows2(5:8) = rows
        r3 = gf2_rank_bits(rows2, 4)
        if (r%rank /= r3%rank) error stop 'gf2 prop duplicate rows'
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
