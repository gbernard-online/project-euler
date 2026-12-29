#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#

using TOML

#----------------------------------------------------------------------------------------------------------------------#

const LargeSigned = Int === Int64 ? Union{Int64,Int128,BigInt} : Union{Int32,Int64,Int128,BigInt}
@debug "LargeSigned::$(typeof(LargeSigned))=$LargeSigned"

#----------------------------------------------------------------------------------------------------------------------#

const PROBLEM_COUNTER = 3
@debug "PROBLEM_COUNTER::$(typeof(PROBLEM_COUNTER))=$PROBLEM_COUNTER"
@assert isa(PROBLEM_COUNTER, Integer) "PROBLEM_COUNTER should be an integer"
@assert PROBLEM_COUNTER >= 0 "PROBLEM_COUNTER should be positive"

const PROBLEM_NUMBER = parse(typeof(PROBLEM_COUNTER), get(ENV, "PROBLEM_NUMBER", "0"))
@debug "PROBLEM_NUMBER::$(typeof(PROBLEM_NUMBER))=$PROBLEM_NUMBER"
@assert PROBLEM_NUMBER >= 0 "PROBLEM_NUMBER should be positive"
@assert PROBLEM_NUMBER <= PROBLEM_COUNTER "PROBLEM_NUMBER should be less than or equal to PROBLEM_COUNTER"

if !isempty(PROGRAM_FILE) && realpath(@__FILE__) == realpath(PROGRAM_FILE)
  project = TOML.parsefile("Project.toml")
  println("$(project["name"])@$(project["version"])")
  #
  if PROBLEM_COUNTER > 0
    for number in (PROBLEM_NUMBER > 0 ? PROBLEM_NUMBER : Base.OneTo(PROBLEM_COUNTER))
      println("-")
      println("https://projecteuler.net/problem=$number")
      #
      include(joinpath("src", "$number", "problem.jl"))
      println(Problem.solution())
    end
  end
end

#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#
