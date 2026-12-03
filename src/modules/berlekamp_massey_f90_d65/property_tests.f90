program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bm65_types
    use m_bm65_core
    use m_bm65_conc
    use m_bm65_inv
    implicit none
integer :: zeros(9), ones(9), alt(9), k
    type(bm_res_t) :: r
    zeros = 0
    ones = 1
    do k = 1, 9
        alt(k) = mod(k, 2)
    end do
    r = berlekamp_massey(zeros)
    if (r%lfsr_len /= 0) error stop 'zero sequence complexity'
    r = berlekamp_massey(ones)
    if (r%lfsr_len /= 1 .or. r%conn(1) /= 1) error stop 'constant sequence complexity'
    r = berlekamp_massey(alt)
    if (r%lfsr_len /= 2 .or. r%conn(2) /= 1) error stop 'alternating sequence complexity'

    block
        integer :: seq(60), seed, trial
        type(bm_res_t) :: w
        seed = 17
        do trial = 1, 12
            do k = 1, 60
                seed = mod(seed * 251 + 97, 65521)
                seq(k) = mod(seed, 2)
            end do
            w = berlekamp_massey(seq)
            if (w%lfsr_len > 60) error stop 'complexity exceeds sequence length'
            if (bm_residual(seq, w%conn, w%lfsr_len) /= 0) error stop 'random recurrence mismatch'
            if (w%lfsr_len > 0 .and. w%lfsr_len < 60) then
                if (bm_residual(seq, w%conn, w%lfsr_len - 1) /= 1) error stop 'random recurrence not minimal'
            end if
        end do
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
