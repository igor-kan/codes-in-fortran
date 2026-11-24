program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_dftf_types
    use m_dftf_core
    use m_dftf_inv
    use m_dftf_val
    implicit none
block
        real(dp) :: x(4), ef, et
        x = [1.0_dp, 2.0_dp, -1.0_dp, 3.0_dp]
        ef = dft_parseval_energy(x, 4)
        et = sum(x * x)
        call assert_close_dp(ef, et, 1.0e-11_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
