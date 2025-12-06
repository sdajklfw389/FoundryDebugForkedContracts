### How to reproduce

anvil -> get the local url anvil is listening on 127.0.0.1:8545
-> forge create src/SimpleAbiExample.sol src/Target.sol --rpc-url 127.0.0.1:8545 --private-key <YOUR_PRIVATE_KEY> --broadcast

-> forge test --debug --match-test "test_SetAndGetValue"

Then u can see that the debugger cannot map source code of Target.sol and SimpleAbiExample.sol to bytecode.

