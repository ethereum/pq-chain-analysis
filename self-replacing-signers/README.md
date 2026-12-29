# Signers who alone can replace themselves (#6053)

The searches behind the seven cards that left `fixed/` by the census ruling of 29 December 2026 on #6053. State at block 26,438,999 unless a line says otherwise.

## The vaults with `0xcab80044`

`contract-4d8710f7`, `contract-4dd1cfb0`, `contract-bd399dae` (block 26,590,000) and `contract-c884a551`. None has verified source.

An abstract run (`vaults.py`, with the interpreter `ai.py` beside it) takes every branch of the whole runtime code and notes, per function, whether it reaches `ecrecover`, calls another contract, or writes storage. Functions that call out or write storage:

| Function | Reaches `ecrecover` | Calls out | In |
|---|---|---|---|
| `0x07a1d61d` (payout), `0xaa1f8530`, `0x8ae9b676`, `0xe6bf0bf9` | yes | yes | all four |
| `0xcab80044` (new signer list) | yes | no | all four |
| `0xf8b027cc` | yes | no | not `c884a551` |
| `deposit(bytes32,address,uint256)`, `sweep(bytes32,address)` | no | yes, to bring money in: `deposit` takes the caller's token, `sweep` calls the vault's factory to move an order's deposit into the vault | all four |
| `setPaused(bool)` | no | no; the guardian only | all four |
| `setLimits`, `proposeLimits`, `disallow`, `0x1120169d`, `0xac446527` | no | no; the guardian's limits, and the call that puts a proposed limit in force | not `c884a551` |

- So nothing leaves a vault, and its signer list doesn't change, without the signatures.
- The runtime code holds no `DELEGATECALL`, `CALLCODE` or `SELFDESTRUCT` instruction (disassembled, so data bytes don't count). The EIP-1967 implementation, admin and beacon slots are zero.
- `upgradeToAndCall(address,bytes)` fails from the guardian and from a stranger.

`contract-561426b8`, a fifth vault with the same functions, was run too, with the same result.

**The first version**, `0x624a356c6c44f4fa2a0f8db409138db7f46cd201` and `0x53b25825bfa9c7a0d460140e897075edda9ef974` (11,849 bytes, block 26,732,540): the four signed functions that call out and `0xcab80044` reach `ecrecover`. Without it, only `sweep` and `setPaused` write storage. There is no `deposit`. A `0xf4` byte is in the code, and no branch runs it as a `DELEGATECALL`.

**The third version**, `0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6` (15,442 bytes, block 26,671,451): the four signed functions that call out, `0xcab80044` and `0xf8b027cc` reach `ecrecover`. Without it, only `deposit` and `sweep` call out, both to bring money in, and `setPaused` writes storage. There is no `DELEGATECALL`.

## EverPay

`EverPay.sol` was read whole (287 lines). Every setter carries `onlyWallet`, except `setPaused` (`onlyOperator`). Money leaves only in `submit`, or in `executes`, which is `onlyWallet`.

Who paid in, from ethPandaOps Xatu (`canonical_execution_logs`), by range of blocks:

| Blocks | ETH deposits (senders) | USDC (senders) | USDT (senders) | DAI (senders) |
|---|---|---|---|---|
| 13,000,000 to 16,500,000 | 396 (326) | 735 (594) | 309 (202) | 9 (7) |
| 16,500,000 to 20,000,000 | 759 (544) | 258 (134) | 221 (151) | 7 (5) |
| 20,000,000 to 23,500,000 | 548 (374) | 412 (151) | 65 (34) | 5 (5) |
| 23,500,000 to 26,438,999 | 9 (8) | 7 (7) | none | none |

ETH deposits are the contract's `Deposit` events; token deposits are transfers to it. A sender can appear in more than one row.

## ProofFeeds: no reader found

`0x77f424061b18d1746b6b4e9ecd34818d10b07558`, searched in Xatu for Ethereum mainnet, blocks 10,000,000 to 26,800,000:

- Calls (`canonical_execution_traces`, every internal call to the address): one transaction, in block 18,362,740, from `0x40565b688e5e6540792ca66b709af282371e59ea`. It is `privilegedCall`, which made the contract call its own `changeOwner`.
- Code (`canonical_execution_contracts`): no contract's code holds the address.
- Storage (`canonical_execution_storage_diffs`): no contract ever stored the address.
- `getMetricsCount()` is 0: no value was ever set.

## The LayerZero verifier `0xff3fcda6eba25710389fad96c46dfd5119943672`

**How its applications were found.** The search in `../dvn-readers/README.md` read every `UlnConfigSet` event of the two receive libraries, ReceiveUln302 `0xc02ab410f0734efa3f14628780e6e695156024c2` and ReceiveUln301 `0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc`, from block 19,100,000 to 26,726,400: 13,170 pairs of an application and a source chain, 66 of them on ReceiveUln301. `getUlnConfig` at block 26,726,400 gives each pair's setting. That record's table lists 47 other verifiers; this one was looked up in the same data on 29 December.

**What names it: six pairs, all on ReceiveUln302.**

| Application | Source chains | Required | Optional | Must attest |
|---|---|---|---|---|
| EXPAT token `0x49d443a94023ae742813f8738d9aab94bf3097be` | 30102, 30184, 30416 | none | `0x589dedbd617e0cbcb916a9223f4d1300c294236b`, `0xa59ba433ac34d2927232918ef5b2eaafcf130ba5`, this one | 2 of 3 |
| EXPAT collection `0x3b58aa6fad2a0917bed498e3be403e5ee2dfc116` | the same three | none | the same three | 2 of 3 |

- No pair on ReceiveUln301 names it.
- The endpoint's default settings don't name it, on any source chain in the data, and neither does the setting of any of the 28 applications of ReadLib1002 `0x74f55bc2a79a27a0bf1d1a35db5d0fc36b9fdb9d`.
- **Not covered:** a setting made before block 19,100,000 or after 26,726,400, and other message libraries.
