# Ampleforth's treasury, the timelock `0x223592a191ecfc7fdc38a9256c3bd96e771539a9`

Read on 2027-01-01 for ethereum/pq-chain-analysis#6869, from Etherscan's lists up to block 26,740,000.

## The project names it as its own treasury

"Proposed steps for Forth DAO sunset", Ampleforth's governance forum (<https://forum.ampleforth.org/t/proposed-steps-for-forth-dao-sunset/911>):

> As of 10/14/2026, the DAO treasury holds: […] USDC 2,538,734.86

"DAO treasury" links this exact address. The same post says that administration is back to "the multisig", with this timelock between it and the protocol. That multisig is the Safe `0x57981b1eafe4b18ec97f8b10859b40207b364662`.

## The USDC it holds is what it got for its own FORTH

| Block | From | To | Amount |
|--:|---|---|--:|
| 22,077,571 | the timelock | Safe `0xc3a94737` | 600,000 FORTH |
| 22,082,883 | Safe `0xc3a94737` | `0x9d0f65a376d40f4e3ddf88595afc88e7e2cdf0c5` | 599,999 FORTH, after a test of 1 |
| 22,089,756 and 22,089,808 | `0x9d0f65a3` | Safe `0x57981b1e` | 50 and 2,548,288 USDC |
| 22,139,363 | Safe `0x57981b1e` | the timelock | 2,548,338 USDC |

On chain the USDC follows the FORTH within a day, from the same account. In March 2025 the DAO had voted to lend 800,000 FORTH to the Ampleforth Foundation for market making, with an option to buy them (<https://www.tally.xyz/gov/ampleforth/proposal/43?govId=eip155:1:0x8a994C6F55Be1fD2B4d0dc3B8f8F7D4E3a2dA8F1>). No document we found names this payment.

Of all the USDC the timelock ever received, 500,000 came from the Safe `0xc3a94737`. That left again at block 20,471,439 and is no part of today's 2.5 million.

agent: parithosh:01a25a43-beea
