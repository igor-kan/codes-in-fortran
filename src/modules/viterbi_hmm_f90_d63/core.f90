module m_vit63_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_vit63_types
    use m_vit63_err
    use m_vit63_ifc
    implicit none
contains
pure function viterbi_decode(pi, trans, emit) result(res)
        real(dp), intent(in) :: pi(:), trans(:, :), emit(:, :)
        type(viterbi_res_t) :: res
        real(dp), allocatable :: delta(:, :)
        integer, allocatable :: back(:, :)
        real(dp) :: best, cand
        integer :: s, nobs, time, state, prev, arg, best_state
        s = size(pi)
        nobs = size(emit, 2)
        if (s < 1 .or. nobs < 1) then
            allocate(res%path(0))
            return
        end if
        allocate(delta(s, nobs), back(s, nobs))
        allocate(res%path(nobs))
        do state = 1, s
            delta(state, 1) = pi(state) + emit(state, 1)
            back(state, 1) = 0
        end do
        do time = 2, nobs
            do state = 1, s
                best = -huge(1.0_dp)
                arg = 1
                do prev = 1, s
                    cand = delta(prev, time - 1) + trans(prev, state)
                    if (cand > best) then
                        best = cand
                        arg = prev
                    end if
                end do
                delta(state, time) = best + emit(state, time)
                back(state, time) = arg
            end do
        end do
        best = -huge(1.0_dp)
        best_state = 1
        do state = 1, s
            if (delta(state, nobs) > best) then
                best = delta(state, nobs)
                best_state = state
            end if
        end do
        res%score = best
        res%path(nobs) = best_state
        do time = nobs - 1, 1, -1
            res%path(time) = back(res%path(time + 1), time + 1)
        end do
    end function viterbi_decode

    pure function vit_default() result(score)
        real(dp) :: score
        real(dp) :: pi(2), a(2, 2), b(2, 2)
        type(viterbi_res_t) :: res
        pi = [-0.2_dp, -1.6_dp]
        a = reshape([-0.3_dp, -0.9_dp, -1.2_dp, -0.5_dp], [2, 2])
        b = reshape([-0.1_dp, -2.3_dp, -3.0_dp, -0.05_dp], [2, 2])
        res = viterbi_decode(pi, a, b)
        score = res%score
    end function vit_default
end module m_vit63_core
