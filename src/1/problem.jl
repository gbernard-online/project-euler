#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#

module Problem
export solution

include(joinpath(@__DIR__, "..", "types.jl"))

using Test

function solution(value::LargeSigned = 1_000)
  @debug "value::$(typeof(value))=$value"
  value > 0 || throw(ArgumentError("value should be strictly positive"))
  #
  result = zero(value)
  #
  if value > 1
    for index in Base.OneTo(value - 1)
      if rem(index, 3) == 0 || rem(index, 5) == 0
        result += index
      end
    end
  end
  #
  typeof(value), value, result
end

@testset "test_solution" begin
  @time @test solution(1) == (Int, 1, 0)
  @time @test solution(2) == (Int, 2, 0)
  @time @test solution(3) == (Int, 3, 0)
  @time @test solution(4) == (Int, 4, 3)
  @time @test solution(5) == (Int, 5, 3)
  @time @test solution(6) == (Int, 6, 8)
  @time @test solution(7) == (Int, 7, 14)
  @time @test solution(8) == (Int, 8, 14)
  @time @test solution(9) == (Int, 9, 14)
  @time @test solution(10) == (Int, 10, 23)
  #
  @time @test solution() == (Int, 1_000, 233_168)
end

end

#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#
