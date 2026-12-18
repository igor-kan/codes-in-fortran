module m_ipc71_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ipc71_types
    use m_ipc71_err
    use m_ipc71_ifc
    implicit none
contains
pure function partition_count(n) result(res)
        integer, intent(in) :: n
        type(partition_res_t) :: res
        integer, allocatable :: ptab(:)
        integer :: k, s
        res%n = n
        if (n < 0) then
            res%parts = 0
            return
        end if
        allocate(ptab(0:n))
        ptab = 0
        ptab(0) = 1
        do k = 1, n
            do s = k, n
                ptab(s) = ptab(s) + ptab(s - k)
            end do
        end do
        res%parts = ptab(n)
    end function partition_count

    pure function ipc_demo() result(s)
        real(dp) :: s
        type(partition_res_t) :: r
        r = partition_count(30)
        s = real(r%parts, dp) + real(r%n, dp)
    end function ipc_demo
end module m_ipc71_core
