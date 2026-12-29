#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#

module TestProblem

using Test
using Main: Problem

@testset "test_solution" begin
  @time @test Problem.solution(1) == (Int, 1, 0)
  @time @test Problem.solution(2) == (Int, 2, 0)
  @time @test Problem.solution(3) == (Int, 3, 2)
  @time @test Problem.solution(4) == (Int, 4, 2)
  @time @test Problem.solution(5) == (Int, 5, 2)
  @time @test Problem.solution(6) == (Int, 6, 2)
  @time @test Problem.solution(7) == (Int, 7, 2)
  @time @test Problem.solution(8) == (Int, 8, 2)
  @time @test Problem.solution(9) == (Int, 9, 10)
  @time @test Problem.solution(10) == (Int, 10, 10)
  #
  @time @test Problem.solution(90) == (Int, 90, 44)
  #
  @time @test Problem.solution() == (Int, 4_000_000, 4_613_732)
end

end

#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#
