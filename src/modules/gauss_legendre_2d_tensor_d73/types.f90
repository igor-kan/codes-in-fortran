module m_gl7_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
abstract interface
        pure function func2_fn(x, y) result(z)
            import :: dp
            real(dp), intent(in) :: x, y
            real(dp) :: z
        end function func2_fn
    end interface

    type :: quad2d_res_t
        real(dp) :: value = 0.0_dp
        integer :: nodes = 0
        logical :: ok = .false.
    end type quad2d_res_t
end module m_gl7_types
