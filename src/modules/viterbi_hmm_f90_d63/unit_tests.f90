module m_vit63_ut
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
end module m_vit63_ut
program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_vit63_types
    use m_vit63_core
    use m_vit63_inv
    use m_vit63_val
    implicit none
block
        use m_vit63_ut, only: path_score
        real(dp) :: pi2(2), a2(2, 2), b2(2, 2)
        real(dp) :: pi1(2), b1(2, 1)
        type(viterbi_res_t) :: res
        pi2 = [log(0.8_dp), log(0.2_dp)]
        a2 = log(reshape([0.7_dp, 0.4_dp, 0.3_dp, 0.6_dp], [2, 2]))
        b2 = log(reshape([0.9_dp, 0.1_dp, 0.05_dp, 0.95_dp], [2, 2]))
        res = viterbi_decode(pi2, a2, b2)
        if (size(res%path) /= 2) error stop 'bad path length'
        if (res%path(1) /= 1) error stop 'first state should be rain'
        if (res%path(2) /= 2) error stop 'second state should be sun'
        call assert_close_dp(res%score, path_score(a2, b2, pi2, res%path), 1.0e-12_dp)
        pi1 = [log(0.1_dp), log(0.9_dp)]
        b1 = reshape([log(0.2_dp), log(0.8_dp)], [2, 1])
        res = viterbi_decode(pi1, reshape([0.0_dp, 0.0_dp, 0.0_dp, 0.0_dp], [2, 2]), b1)
        if (res%path(1) /= 2) error stop 'single observation state mismatch'
        call assert_close_dp(res%score, log(0.9_dp) + log(0.8_dp), 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
