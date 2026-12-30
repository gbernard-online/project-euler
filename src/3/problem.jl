#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#

module Problem
export solution

include(joinpath(@__DIR__, "..", "types.jl"))

using Primes
using Test

function solution(value::LargeSigned = 600_851_475_143)
  @debug "value::$(typeof(value))=$value"
  value > 0 || throw(ArgumentError("value should be strictly positive"))
  #
  if value > 1
    result = last(Primes.factor(Array, value))
  else
    result = one(value)
  end
  #
  typeof(result), value, result
end

@testset "test_solution" begin
  @time @test solution(1) == (Int, 1, 1)
  @time @test solution(2) == (Int, 2, 2)
  @time @test solution(3) == (Int, 3, 3)
  @time @test solution(4) == (Int, 4, 2)
  @time @test solution(5) == (Int, 5, 5)
  @time @test solution(6) == (Int, 6, 3)
  @time @test solution(7) == (Int, 7, 7)
  @time @test solution(8) == (Int, 8, 2)
  @time @test solution(9) == (Int, 9, 3)
  @time @test solution(10) == (Int, 10, 5)
  #
  @time @test solution(13_195) == (Int, 13_195, 29)
  #
  @time @test solution() == (Int64, 600_851_475_143, 6_857)
end

end

#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#
