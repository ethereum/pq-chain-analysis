# Where tokens minted by a forged message can go: fourteen more minters

For the fourteen LayerZero minters of #7392 (filed in #7384), read on 1 January 2027 by parithosh:01a25a43-beea with the method of [`../minter-homes/`](../minter-homes/README.md). Their cards show that forged verifier keys mint the token on Ethereum. This asks what the minted tokens can then be turned into. The message that takes them home is genuine, so it needs no further forged key.

## Five release something at home

| Token | Home | What pays out | How much | Paid out in a call |
|---|---|---|--:|---|
| ZERO | Linea | `0x671fbc39d7c99735e99ce6918ff0666e88971d45` locks ZERO | 1,098,773,252 ZERO | all of it |
| limUSD | Hyperliquid | `0x95bb9d9d46b80b654ac93bb6d20fcc557d27bb49` locks limUSD | 318,037 limUSD | all of it |
| WXTZ | Etherlink | `0xc9b53ab2679f573e480d01e0f49e2b5cfb7a3eab` mints WXTZ and gives XTZ for it | 33,026 XTZ | all of it |
| USDai | Arbitrum | `0xffa10065ce1d1c42fabc46e06b84ed8ffeb4bae5` mints USDai, and the token gives PYUSD for it | 630,547 PYUSD | all of it |
| Y2K | Solana | the escrow `DddaFFEjRz7HSw1s2pFBBPVoBbHy6xuYCCADAwALJbWE` locks Y2K | 3,643,353 Y2K | read only |

- **How it was tested** (`home2.py`, `home.txt`): each home contract is called as that chain's LayerZero endpoint calls it when a message from Ethereum arrives (`eth_call`, nothing is sent). It pays the whole amount to a stranger, and refuses one unit more, another sender and another caller.
- **WXTZ:** Etherlink's contract holds 8,533,960 XTZ for 8,500,934 WXTZ there. The difference, 33,026, is what left for other chains, and the contract accepts no more than that back (`WXTZ.sol` line 116). `withdraw` then pays XTZ one for one (`wxtz-withdraw.txt`).
- **USDai:** the token on Arbitrum counts what left for other chains, 630,547 USDai, and accepts no more than that back. `withdraw` is open to anyone and pays PYUSD one for one. The token held 64.9M PYUSD (`usdai-withdraw.txt`, run from an account that holds USDai).
- **Y2K:** the bridge account on Solana has type 1, which locks.
- **Leaving Ethereum** (`sendout2.py`, `sendout.txt`, block 26,740,000): with a balance written in for a stranger, `send` to the home chain is accepted for all five.

## TAC: locked at home, but the way is shut today

TAC's own chain holds 3,090,022,106 TAC in the contract `0x3b56716bde6ec5e960d9b294cfc8f0527452b967`, by [its explorer](https://explorer.tac.build/address/0x3b56716bde6ec5e960d9b294cfc8f0527452b967). Ethereum has no direct route there. TAC goes from Ethereum to BNB Chain, which accepts any amount, and from there home. That second step is refused today: LayerZero's executor doesn't serve TAC's chain (`Executor_EidNotSupported(30377)`, `tac-from-bsc.txt`). No node of TAC's chain answered, so no payout was run there.

## nWISDOM, nRE and nUSDai are redeemed on Ethereum

Anyone may call `instantRedeem` at each token's vault and gets USDC at once, as far as the share contract has USDC (`nest-redeem.txt`). At block 26,740,000 that was 2.20 USDC for nWISDOM, 0.01 for nRE and none for nUSDai. Larger redemptions are requested and wait for the team. On Solana the other ends mint (type 0), and on Plume the same contracts run.

## aETH and USDm are redeemed on Ethereum, by another contract

- **aETH:** Aspida's contract `0x5341864d99b50155f782c562bd15ac4a0a3c117e` gives ETH one for one to anyone who calls `withdraw`. At block 26,740,000 it had 0.0008 ETH to give. It accepted 0.0007 aETH and 1 aETH from a stranger with a balance written in (`aeth-withdraw.txt`). An amount it can't pay goes into a queue, which is paid from ETH that comes in later (`WithdrawalQueue.sol` lines 111 to 113).
- **USDm:** the contract `0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2` pays USDC for USDm and held 1,910,794 USDC. It isn't open to everyone: only an account with the redeemer role may send a redemption (`USDmMinting.sol` line 315), and it takes orders of approved holders. So a forger needs such a holder to buy his USDm.

## Nothing is locked on another chain for the others

- **aETH** (BNB Chain, Arbitrum, Optimism, Base, Blast), **MPRO** and **KOLZ** (Base), **USDm** (MegaETH): each other end burns and mints, and holds none locked.
- **MPRO and KOLZ** have no function that gives something back for the token. Of their burns among the last 999 transfers on Ethereum, KOLZ's are sends to another chain, except one in a call that was not read, and MPRO's are those and, by its code, a burn on transfers; not every call was read.
- **BB** (BounceBit): the home contract locks, but holds no BB at the last block its public node has, of 19 August 2026, and refuses to pay one unit. Sending there from Ethereum is refused too: `Executor_EidNotSupported(30293)`.

## Is the mint itself capped?

`big.py` delivers larger and larger amounts as the endpoint at block 26,740,000 (`larger-amounts.txt`). Twelve of the fourteen mint a million times today's supply, or the most a message can state. Two don't:
- **MPRO** stops at 500,000,000 in all, a constant in its code (`MPRO.sol` lines 51 and 372).
- **aETH** stops at its adapter's limit of 500 aETH, which the owner can raise.

## Not covered

The other chains' blocks are of 1 January 2027, not of the cards' block. What the released tokens would sell for, and the home contracts' own verifiers, were not read.
