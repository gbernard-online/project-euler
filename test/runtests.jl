#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#

include(joinpath("..", "euler.jl"))

project = TOML.parsefile(joinpath("..", "Project.toml"))
println("$(project["name"])@$(project["version"])")

if PROBLEM_COUNTER > 0
  for number in (PROBLEM_NUMBER > 0 ? PROBLEM_NUMBER : Base.OneTo(PROBLEM_COUNTER))
    println("-")
    println("https://projecteuler.net/problem=$number")
    #
    include(joinpath("..", "src", "$number", "problem.jl"))
    include(joinpath("$number", "test_problem.jl"))
  end
end

#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#
