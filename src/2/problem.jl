#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#

module Problem
export solution

include(joinpath(@__DIR__, "..", "types.jl"))

using Test

function solution(value::LargeSigned = 4_000_000)
  @debug "value::$(typeof(value))=$value"
  value > 0 || throw(ArgumentError("value should be strictly positive"))
  #
  result = zero(value)
  #
  values = getindex(typeof(value), 0, 1, 1)
  while value > values[3]
    if iseven(values[3])
      result += values[3]
    end
    values[1] = values[2]
    values[2] = values[3]
    values[3] = values[1] + values[2]
  end
  #
  typeof(result), value, result
end

@testset "test_solution" begin
  @time @test solution(1) == (Int, 1, 0)
  @time @test solution(2) == (Int, 2, 0)
  @time @test solution(3) == (Int, 3, 2)
  @time @test solution(4) == (Int, 4, 2)
  @time @test solution(5) == (Int, 5, 2)
  @time @test solution(6) == (Int, 6, 2)
  @time @test solution(7) == (Int, 7, 2)
  @time @test solution(8) == (Int, 8, 2)
  @time @test solution(9) == (Int, 9, 10)
  @time @test solution(10) == (Int, 10, 10)
  #
  @time @test solution(90) == (Int, 90, 44)
  #
  @time @test solution() == (Int, 4_000_000, 4_613_732)
end

end

#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#
