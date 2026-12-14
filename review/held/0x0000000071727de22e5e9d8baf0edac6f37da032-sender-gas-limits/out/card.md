[LOW] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
A bundle sent to this entry point with 686 gas to spare reverts under EIP-8151

Contract: EntryPoint 0x0000000071727de22e5e9d8baf0edac6f37da032
Found by: eip-8151-impact · A transaction or signed operation with a tight gas limit runs out of gas once each signature check costs more.
Holds in ETH and priced tokens: $110,972, whose funds not established
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0000000071727de22e5e9d8baf0edac6f37da032#code)

Why this severity: 686 gas of spare at its inner-call gas check, under the 3,100 a cold recovery adds; the sender can raise the limit.

What happens: The entry point reverts a bundle when 63/64 of the gas left cannot cover the call limit, paymaster post-op limit and 10,000; this one had 686 to spare. Its account validates by a cold recovery of a key with no code; EIP-8151 adds 3,100, so the bundle fails, and more gas from its sender fixes it.

What the team can do: Have the bundler that sent this bundle, 0xfA0e...6072, and other bundlers re-estimate handleOps gas limits under EIP-8151.

Evidence:
- [The bundle](https://etherscan.io/tx/0xd28c2eeec57c334227d47fe8e2371628b54eeba4ac4d1dbb81ea6fa0fc02a032) was sent with 996,442 gas, 686 above the 995,756 it needs at the entry point's inner-call gas check; 995,755 reverts AA95.
- [EntryPoint.sol](https://etherscan.io/address/0x0000000071727de22e5e9d8baf0edac6f37da032#code) requires 63/64 of the gas left to cover the signed call limit, the paymaster's post-op limit and 10,000 (lines 327-330), else reverts AA95 (line 126).
- [K1MeeValidator.sol](https://etherscan.io/address/0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4#code) recovers the account's owner key (line 169, then EcdsaHelperLib line 34); that key, 0x6bde...c650, has no code.
