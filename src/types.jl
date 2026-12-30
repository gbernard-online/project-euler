#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#

const LargeSigned = Int === Int64 ? Union{Int64,Int128,BigInt} : Union{Int32,Int64,Int128,BigInt}
@debug "LargeSigned::$(typeof(LargeSigned))=$LargeSigned"

#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#
