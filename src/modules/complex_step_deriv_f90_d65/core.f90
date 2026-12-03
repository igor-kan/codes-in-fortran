module m_cs65_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_cs65_types
    use m_cs65_err
    use m_cs65_ifc
    implicit none
contains
pure function cs_value(fid, x) result(v)
        integer, intent(in) :: fid
        real(dp), intent(in) :: x
        real(dp) :: v
        select case (fid)
        case (1)
            v = exp(x)
        case (2)
            v = sin(x)
        case (3)
            v = log(x)
        case (4)
            v = x ** 3 - 2.0_dp * x
        case default
            v = 0.0_dp
        end select
    end function cs_value

    pure function cs_exact(fid, x) result(d)
        integer, intent(in) :: fid
        real(dp), intent(in) :: x
        real(dp) :: d
        select case (fid)
        case (1)
            d = exp(x)
        case (2)
            d = cos(x)
        case (3)
            d = 1.0_dp / x
        case (4)
            d = 3.0_dp * x * x - 2.0_dp
        case default
            d = 0.0_dp
        end select
    end function cs_exact

    pure function cs_step(fid, x, h) result(res)
        integer, intent(in) :: fid
        real(dp), intent(in) :: x, h
        type(cs_res_t) :: res
        complex(dp) :: z
        z = cmplx(x, h, dp)
        select case (fid)
        case (1)
            res%deriv = aimag(exp(z)) / h
        case (2)
            res%deriv = aimag(sin(z)) / h
        case (3)
            res%deriv = aimag(log(z)) / h
        case (4)
            res%deriv = aimag(z ** 3 - 2.0_dp * z) / h
        case default
            res%deriv = 0.0_dp
        end select
        res%step = h
    end function cs_step

    pure function cs_demo() result(s)
        real(dp) :: s
        type(cs_res_t) :: r1, r2
        r1 = cs_step(1, 0.5_dp, CS_DEFAULT_H)
        r2 = cs_step(4, 0.7_dp, CS_DEFAULT_H)
        s = r1%deriv + r2%deriv
    end function cs_demo
end module m_cs65_core
