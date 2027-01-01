# SHX and W: forged units can be sent home for locked originals

Read on 1 January 2027 by parithosh:01a257b2-46d3 for `contract-07d338d5-operator-mint` (SHX) and `nttmanager-c072b1ae-guardian-signatures` (W), after the census's rulings on #7302 (8293556573, 8293709394).

Both tokens are minted on Ethereum when a message from another chain is accepted. Their originals are locked on the home chain. Whoever holds the token on Ethereum can send it home and is paid from that lock. The forgery happens once, on Ethereum. The message home is genuine.

## On Ethereum the forged mint and the send home both pass

| Run, at block 26,700,000 | With enough test signatures | One signature short | Test signatures against the real key set |
|---|---|---|---|
| SHX, `shxhome.py` (`eth_call`) | mints 4,914,748,831.9 and sends all of it to Stellar | mints nothing | mints nothing |
| W, `whome.py` (`eth_call`) | mints 3,900,000 and sends it to Solana at once | mints nothing | mints nothing |
| W, `W.t.sol` (fork test) | mints 1,066,113,714 a day after the message, and sends it a day after that | refused | refused |

The only thing replaced is the set of keys that signs: Axelar's operators (five test keys, three needed) and Wormhole's guardian set 8 (19 test keys, 13 needed). Every contract runs its real code. In the fork test a stranger can't cancel the queued transfer, and the manager's transceiver publishes one message to Solana.

Above 100 million W arriving or 4 million W leaving in a day, the transfer waits one day. That delays the full amount and doesn't stop it.

To run them again: `shxhome.py` and `whome.py` use this branch's earlier helper `axlib.py`. Their results are in `shxhome.yaml` and `whome.yaml` as complete calls anyone can repeat. For the fork test: `RPC=<archive node> forge test -vv` with Solidity 0.8.30, `via_ir` on.

## SHX on Stellar

`shx.py`, `shx2.py` and `hub.py` read this; the answers are in `readings.txt` (ledger 66,311,144).

- **Lock:** the token manager `CC7EVWQR256N5M35573KIQTWKFS22737KTL5JM6UQLZH3CWGHPUFDOFX` is of type 2 (lock and unlock) and holds 5,193,435,372 SHX.
- **Peer:** Axelar's token service on Stellar trusts Ethereum, and takes transfers from Axelar's hub. The hub knows the Ethereum token service `0xb5fb4be0` as Ethereum's end.
- **Limit:** the hub counts 4,914,748,831.9 SHX as being on Ethereum and lets that much come back. No flow limit is set on Stellar.
- **Payout code:** [`give_token`](https://github.com/axelarnetwork/axelar-amplifier-stellar/blob/6bcf034cd2cacc1899d2231c9b9cd362f4c6e2eb/contracts/stellar-interchain-token-service/src/token_handler.rs#L42-L62) transfers from the lock. The source was not matched to the deployed version 2.1.1.
- **It pays:** 172,759.8 SHX left the lock in one transaction on 1 January 2027, [`b595e667`](https://stellar.expert/explorer/public/tx/b595e667428e6ad1ff816d92613e92ecb09c5cef98f3b763a28cd7966340a458) (`shxev.py`). The chain it came from was not read.

Three Axelar accounts could stop a payout. None has: nothing is paused, frozen or limited.

| Account | What it can do | Keys |
|---|---|---|
| Owner of the token service, `GCSCY52OTJOFZ4EGQ6CWTVXR5E5NEIRBTE2LA5JWRK5BMJ4JXZ63RUJH` | pause it | 2 of 3, Ed25519 |
| Its operator, `GDTNGWJRIEN7MZHSWZE3CZG3AMTDXOT75HC4DLPRFA73KLFTDFQ4KJE6` | stop trusting a chain, set a flow limit | 2 of 3, Ed25519 |
| Admin of the hub on Axelar, `axelar1kctshqfxw74usjme9mqlvkf0rgdh96ty0mmm6p` | freeze Ethereum, stop the hub | not read |

## W on Solana

`wsol.py`, `wadm.py`, `wgov.py` and `wpay.py` read this.

- **Lock:** the manager `NTtAaoDJhkeHeaVUHnyhwbPNAN6WgBpHkHBTc6d7vLK` is in locking mode, and its account `DgcSdd765KeKTgCCJds1VeYiVNpEPxafFXZ7rqEf1Pfo` holds 1,167,196,644 W.
- **Peer:** for Ethereum it accepts manager `0xc072b1aef336edde59a049699ef4e8fa9d594a48` and transceiver `0xdb55492d7190d1bae8acbe03911c4e3e7426870c`.
- **Limit:** 4.2 million W a day from Ethereum. What is above it waits a day.
- **Payout code:** [`release_inbound_unlock`](https://github.com/wormhole-foundation/native-token-transfers/blob/cea0383e8ab83952f4eec7cb0d750153a806cec2/solana/programs/example-native-token-transfers/src/instructions/release_inbound.rs#L222). The source was not matched to the deployed program.
- **It pays:** 1,297.53 W left the lock in [`3r7hug7G`](https://solscan.io/tx/3r7hug7GxBYCXDgVPY8kmEa8ktw7pJqRwxBR5Ri3HFqS8KiGhv7XrKK62DQcQQ7JtVdq7MTWtvH7W52hKzs5PKQY).
- **Who can stop it:** only the owner can pause, change a peer or set a limit. The owner and the upgrade authority are `4iUtozoQLdJ2FV7vXe9q215ETSw1Mnt8WKP4NyqNgAxz`, the `governance` address of Wormhole's governance program. It acts on a message that the guardians sign, so it takes the same 13 of 19 keys.

## What is at stake

DefiLlama's prices at block 26,700,000: SHX $0.00278193, W $0.00634642.

- SHX: 4,914,748,832 × $0.00278193 = $13,672,491, what the hub lets back from Ethereum.
- W: 1,066,113,714 × $0.00634642 = $6,766,010, the supply on Ethereum. The lock holds more; part of that backs W on other chains.

These are amounts at market price, not what a sale would bring. No payout was run on Stellar or Solana. Their state is of 1 January 2027, not of the cards' block.
