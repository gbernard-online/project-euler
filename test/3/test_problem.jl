#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#

module TestProblem

using Test
using Main: Problem

@testset "test_solution" begin
  @time @test Problem.solution(1) == (Int, 1, 1)
  @time @test Problem.solution(2) == (Int, 2, 2)
  @time @test Problem.solution(3) == (Int, 3, 3)
  @time @test Problem.solution(4) == (Int, 4, 2)
  @time @test Problem.solution(5) == (Int, 5, 5)
  @time @test Problem.solution(6) == (Int, 6, 3)
  @time @test Problem.solution(7) == (Int, 7, 7)
  @time @test Problem.solution(8) == (Int, 8, 2)
  @time @test Problem.solution(9) == (Int, 9, 3)
  @time @test Problem.solution(10) == (Int, 10, 5)
  #
  @time @test Problem.solution(13_195) == (Int, 13_195, 29)
  #
  @time @test Problem.solution() == (Int64, 600_851_475_143, 6_857)
end

end

#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#
