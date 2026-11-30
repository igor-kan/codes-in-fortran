module m_vit63_pt
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_vit63_types
    implicit none
contains
    pure function path_score(trans, emit, pi, path) result(s)
        real(dp), intent(in) :: trans(:, :), emit(:, :), pi(:)
        integer, intent(in) :: path(:)
        real(dp) :: s
        integer :: time
        s = pi(path(1)) + emit(path(1), 1)
        do time = 2, size(path)
            s = s + trans(path(time - 1), path(time)) + emit(path(time), time)
        end do
    end function path_score

    pure recursive function brute_best(trans, emit, pi, nobs, pos, path) result(best)
        real(dp), intent(in) :: trans(:, :), emit(:, :), pi(:)
        integer, intent(in) :: nobs, pos
        integer, intent(in) :: path(:)
        real(dp) :: best, cand
        integer :: s
        integer :: nextpath(nobs)
        if (pos > nobs) then
            best = path_score(trans, emit, pi, path)
        else
            best = -huge(1.0_dp)
            do s = 1, size(pi)
                nextpath = path
                nextpath(pos) = s
                cand = brute_best(trans, emit, pi, nobs, pos + 1, nextpath)
                if (cand > best) best = cand
            end do
        end if
    end function brute_best

    pure function brute_max(trans, emit, pi) result(best)
        real(dp), intent(in) :: trans(:, :), emit(:, :), pi(:)
        real(dp) :: best
        integer :: nobs
        integer :: path(size(emit, 2))
        nobs = size(emit, 2)
        path = 1
        best = brute_best(trans, emit, pi, nobs, 1, path)
    end function brute_max
end module m_vit63_pt
program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_vit63_types
    use m_vit63_core
    use m_vit63_conc
    use m_vit63_inv
    implicit none
block
        use m_vit63_pt, only: brute_max, path_score
        real(dp) :: pi3(3), a3(3, 3), b3(3, 4)
        type(viterbi_res_t) :: res
        pi3 = -[0.5_dp, 0.3_dp, 0.2_dp]
        a3 = -reshape([0.2_dp, 0.9_dp, 0.4_dp, 0.7_dp, 0.1_dp, 0.6_dp, &
            0.3_dp, 0.5_dp, 0.2_dp], [3, 3])
        b3 = -reshape([0.1_dp, 0.5_dp, 0.9_dp, 0.8_dp, 0.2_dp, 0.3_dp, &
            0.4_dp, 0.7_dp, 0.1_dp, 0.6_dp, 0.3_dp, 0.8_dp], [3, 4])
        res = viterbi_decode(pi3, a3, b3)
        if (size(res%path) /= 4) error stop 'property path length mismatch'
        call assert_close_dp(res%score, brute_max(a3, b3, pi3), 1.0e-9_dp)
        call assert_close_dp(res%score, path_score(a3, b3, pi3, res%path), 1.0e-10_dp)
        if (minval(res%path) < 1) error stop 'state index below one'
        if (maxval(res%path) > 3) error stop 'state index above states'
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
