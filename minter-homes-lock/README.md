# Originals locked on the home chains of eleven minters

Eleven of the 147 MEDIUM cards about LayerZero, Wormhole and Hyperlane minters (`-dvn-mint`) have more than $1M of
originals locked on another chain. Whoever mints units on Ethereum with a forged message can send them home with a
genuine one, and the home contract then pays the originals out. Read on 2 January 2027.

- **Locked** is the home contract's own balance of the original token at the block given.
- **Paid** is a call to that contract as its LayerZero endpoint, with a message from our Ethereum contract: it pays all
  it locks. One unit more, a message from another sender, and a caller that is not the endpoint are refused
  (`home10.out`). For FXRP the home contract's limit refuses the whole lock in one message, so the largest amount that
  passes was searched (`lim.py`).
- **Ethereum sends it** is a call to our contract's `send` at block 26,740,000 by a test account given that balance
  (`send-out.txt`).
- **Price** is DefiLlama's or DexScreener's on that day, not checked against a feed. **Liquidity** is what DexScreener
  and GeckoTerminal list for the token on its home chain. Nobody could sell these amounts at that price.

| Card | Token and home | Home block | Home contract | Locked | At market price | Liquidity found | Paid | Ethereum sends it |
|---|---|--:|---|--:|--:|--:|---|---|
| bitwayoft-3a63de35 | BTW, BNB Chain | 142,863,971 | 0x76d77531258b4dddfa4087e97a6c89bc0f0f1e50 | 7,291,868,993 | $2.0B | $89,000 | all | yes |
| wolf-044fe338 | WOLF, Arbitrum | 538,825,595 | 0x0829b87d4f8b4c347a0643248d3017d7bc7fa0b0 | 100,001,000,000 | $387M | none | all | yes |
| fxrpoft-ce6170ea | FXRP, Flare | 78,218,967 | 0xd70659a6396285bf7214d7ea9673184e7c72e07e | 38,695,210 | $27.9M | $3.3M | 19,999,748 in one window | 19,990,000 in one window |
| vatreniethereumoft-4cda244c | VATRENI, Polygon | 100,101,064 | 0xe6df5184caaa77907969e4c90db1c92cc79b2990 | 8,182,396 | $6.6M | $178 | all | yes |
| wfraxtokenoftupgradeable-04acaf8d | WFRAX, Fraxtal | 46,023,214 | 0xd86fbbd0c8715d2c1f40e451e5c3514e65e7576a | 19,147,143 | $5.0M | $890,000 | all | yes |
| bridgedgensyntokenmintburnoftadapter-44a39b6b | AI, Gensyn | 20,070,490 | 0x5b90bcb2630ada13836fb6ebfc9e7c8b4b2cf509 | 417,973,752 | $4.5M | none at home; $144,000 on Ethereum, $171,000 on Base | all | yes, up to the supply there |
| bridgedfp-d34a99bc | IMD (Fren Pet at home), Base | 78,333,832 | 0xab152db8aac047b6757ffcf495ffe88d7712690a | 4,281,852 | $3.7M | $252,000 | all but 33 (block 78,334,500) | yes |
| peaqoft-1eef2089 | PEAQ, peaq | 13,002,154 | 0xe4103e80c967f58591a1d7ca443ed7e392fed862 | 192,671,676 | $3.3M | $260,000 | all | yes |
| oadapter-ffc10029 | CHIP, Arbitrum | 538,825,632 | 0xffc1002994b1e9a744036d0abdaefe8356b7cf4e | 117,396,205 | $2.4M | $1.2M | all | 50,000,000 an hour |
| oftimplementation-bdf43eca | SEI, Sei | 252,163,670 | 0xbdf43ecadc5cef51b7d1772f722e40596bc1788b | 41,786,164 | $1.2M | $4M | all | yes |
| pudgypenguinsoft-6418c0dd | PENGU, Solana | slot 488,831,702 | qMNo1RFo11J9ZLGuq7dVmWAssuCZaNsSamk8g2q4UZA (escrow 8qytKBooPvD4Q7vdrKnjKmiweShS4D5mPzsgQc6HqgvX) | 665,727,347 | $2.2M | $4.0M | not run | yes |

- **PENGU's payout was read and not run.** The Solana account names itself an adapter that locks (type 1) and owns the
  escrow. Solana's state can't be called as its endpoint the way the others were.
- **FXRP takes two rounds and CHIP three.** FXRP moves at most 20 million in one window, on both chains. CHIP leaves
  Ethereum at 50 million an hour.
- **Gensyn:** burning more than the supply underflows in the test, because the test account's balance was written and the
  supply was not. A forged mint raises both.
- Just under $1M, and left out: GOAT ($0.96M) and `oft-06ea695b` on Hemi ($0.94M). A few ends could not be read (Corn,
  Irys, Plume, and some Wormhole and Hyperlane routes), so the list may miss one.
- `pre.json` has each contract's owner, and that the owner can clear the route home (`setPeer` to zero) and a stranger
  cannot.

## Closing the way home takes every route on seven of them

Found by skylenet on #7452: forged tokens can be sent to another chain first, and from there to the lock. `ways.py` takes each other chain the Ethereum contract sends to and asks whether the contract there sends on to the home contract, and whether the home contract accepts it (`ways-home.txt`, read on 2 January 2027 at each chain's latest block).

- **Seven have such a second way:** FXRP (five), AI (one), IMD (two), PEAQ (three), CHIP (one), SEI (two) and PENGU (four). Where Solana is one end, only the EVM side could be read.
- **Four don't:** BTW, VATRENI and WFRAX have one route. WOLF's lock on Arbitrum has no peer on Solana.
- **Clearing every route works.** `CloseAll.t.sol` runs it on a fork at the card's block: every route takes a message and quotes a send; the owner clears them all; then every send and every delivery is refused (`close-all.txt`).
