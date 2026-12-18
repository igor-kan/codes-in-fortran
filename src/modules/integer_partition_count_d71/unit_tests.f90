program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ipc71_types
    use m_ipc71_core
    use m_ipc71_inv
    use m_ipc71_val
    implicit none
type(partition_res_t) :: r
    r = partition_count(0)
    if (r%parts /= 1 .or. r%n /= 0) error stop 'partition zero'
    r = partition_count(1)
    if (r%parts /= 1) error stop 'partition one'
    r = partition_count(2)
    if (r%parts /= 2) error stop 'partition two'
    r = partition_count(3)
    if (r%parts /= 3) error stop 'partition three'
    r = partition_count(4)
    if (r%parts /= 5) error stop 'partition four'
    r = partition_count(5)
    if (r%parts /= 7) error stop 'partition five'
    r = partition_count(10)
    if (r%parts /= 42) error stop 'partition ten'
    r = partition_count(20)
    if (r%parts /= 627) error stop 'partition twenty'
    r = partition_count(50)
    if (r%parts /= 204226) error stop 'partition fifty'
    r = partition_count(100)
    if (r%parts /= 190569292) error stop 'partition hundred'
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
