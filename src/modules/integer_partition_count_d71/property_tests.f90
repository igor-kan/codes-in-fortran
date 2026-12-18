program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ipc71_types
    use m_ipc71_core
    use m_ipc71_conc
    use m_ipc71_inv
    implicit none
type(partition_res_t) :: r
    integer :: n, k, g1, g2, ref(0:40), prev
    ref = 0
    ref(0) = 1
    prev = 1
    do n = 1, 40
        ref(n) = 0
        k = 1
        do while (.true.)
            g1 = k * (3 * k - 1) / 2
            if (g1 > n) exit
            if (mod(k, 2) == 1) then
                ref(n) = ref(n) + ref(n - g1)
            else
                ref(n) = ref(n) - ref(n - g1)
            end if
            g2 = k * (3 * k + 1) / 2
            if (g2 <= n) then
                if (mod(k, 2) == 1) then
                    ref(n) = ref(n) + ref(n - g2)
                else
                    ref(n) = ref(n) - ref(n - g2)
                end if
            end if
            k = k + 1
        end do
        r = partition_count(n)
        if (r%parts /= ref(n)) error stop 'partition prop recurrence'
        if (r%n /= n) error stop 'partition prop n'
        if (n >= 2) then
            if (r%parts <= prev) error stop 'partition prop monotone'
        end if
        prev = r%parts
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
