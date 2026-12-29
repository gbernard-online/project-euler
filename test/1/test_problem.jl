#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#

module TestProblem

using Test
using Main: Problem

@testset "test_solution" begin
  @time @test Problem.solution(1) == (Int, 1, 0)
  @time @test Problem.solution(2) == (Int, 2, 0)
  @time @test Problem.solution(3) == (Int, 3, 0)
  @time @test Problem.solution(4) == (Int, 4, 3)
  @time @test Problem.solution(5) == (Int, 5, 3)
  @time @test Problem.solution(6) == (Int, 6, 8)
  @time @test Problem.solution(7) == (Int, 7, 14)
  @time @test Problem.solution(8) == (Int, 8, 14)
  @time @test Problem.solution(9) == (Int, 9, 14)
  @time @test Problem.solution(10) == (Int, 10, 23)
  #
  @time @test Problem.solution() == (Int, 1_000, 233_168)
end

end

#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#
