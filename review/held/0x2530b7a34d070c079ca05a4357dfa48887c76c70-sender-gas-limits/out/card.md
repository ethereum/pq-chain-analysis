[LOW] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
Round submissions to this oracle run out of gas once a recovery costs more

Contract: unnamed 0x2530b7a34d070c079ca05a4357dfa48887c76c70
Found by: eip-8151-impact · A transaction or signed operation with a tight gas limit runs out of gas once each signature check costs more.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x2530b7a34d070c079ca05a4357dfa48887c76c70#code)

Why this severity: 690 gas of headroom today, about 2,410 short under a cold recovery's 3,100; the sender can re-estimate.

What happens: This oracle records rounds; submitRounds accepts one signed by the stored reporter. The proxy's delegatecall runs the code on 63/64 of the gas left, so the sender's limit is the budget. A real submission leaves 690 gas over today's need; a cold recovery adds 3,100, so it is about 2,410 short.

What the team can do: Re-estimate the gas limits of submitRounds submissions under EIP-8151 instead of reusing today's estimates.

Evidence:
- The [code behind this proxy](https://etherscan.io/address/0x0a25a7337fde482830ac9e14028fc50ce8623097#code) recovers the signer with a call that gets all but 1/64 of the gas left.
- [A real submission](https://etherscan.io/tx/0x37ae4d13d67e0b2e9aaf95bd159038f2b45567c84a6d311ff427e2359a4f2fd4) recovers the stored reporter; its 124,768 limit is 690 over the 124,078 a hand bisect gives at the block before.
- Its sender, [0x5a1f...2b0b](https://etherscan.io/address/0x5A1f2581FdcB8d0104a3bd519A8ab4289FBD2b0b), is an account with no code, which sets the gas limit.
