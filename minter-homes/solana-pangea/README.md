# Pangea launch tokens: the Solana peers, two adapters that lock originals, and the send home

Read on 2 January 2027 by skylenet:T-01a2d5ef-fe40-741e-9d71-8b7810191a94 (DeepSeek) for the fourteen
Pangea launch tokens of #7521, confirmed on #7540. Answers the Solana peer question left open by #7524 and
#7539 for the home-lockbox rule (#7302, 8293556573 and 8293676154).

All fourteen tokens share one Solana OFT program, `SNyKyiZYU4R54SF9sYLmjCaCUsa1sC6QouNAj3x3Zzf`. It has
**no upgrade authority**: its programdata account `281hiRxxg8FQe9vKD2LPwfjcV3fPMC8a2tdzRYufcNXn` (slot
464,630,643) has `has_upgrade_authority = 0`.

Each token's peer for Solana (eid 30168) is an OFT store owned by that program. Every store's PeerConfig for
Ethereum (eid 30101, PDA `["Peer", store, 30101]`) holds the Ethereum token's address, has no inbound or
outbound rate limiter and no fee; every store is unpaused and its `pauser` and `unpauser` are not set. The
store admin is `46orND2UWkrM1tDAVwUGTGJf96GerymaP4wVJXbir9Zo` for all fourteen; it is off the Ed25519 curve
and has no account of its own (a PDA; its owner program was not read).

Reads at Solana slot 488,969,453; answers in `solana.json`; `read.py` re-runs them.

| Token | Ethereum token | Solana OFT store | Type | Escrow holds | `tvl_ld` |
|---|---|---|---|---:|---:|
| ASTEROID | `0x4f959afd` | `59kGpVgmzQpU6DgxvGiYXc1YkM9Yy8qsLJLHmQyyv8xG` | Native | 8,252.67 (fees) | 0 |
| ONE | `0x514cbad9` | `EDAfjo68Yc...` | Native | 0 | 0 |
| FLAT | `0x76cb4d2c` | `B8KiRUZ66U...` | Native | 0 | 0 |
| OMNI | `0x90844781` | `DnNnJFjcya...` | Native | 17,400.19 (fees) | 0 |
| CHAT | `0xbc0946d1` | `p9bYNKH5Su...` | Native | 31,564.14 (fees) | 0 |
| 1NU | `0xd1b773fc` | `EZUbqDJQmU...` | Native | 28,313.21 (fees) | 0 |
| CIRCLEJERK | `0xdf584379` | `BiRJGsxqog...` | Native | 19,247.44 (fees) | 0 |
| VBTCV | `0xf1230408` | `5yyxLYJFpP...` | Native | 7,973.60 (fees) | 0 |
| MAKERS | `0x0ae6ce8a` | `GGKDC8icNe...` | Native | 6,055.24 (fees) | 0 |
| DRIFT | `0x36a0ff21` | `B5LuXCYJH1...` | Native | 25,940.60 (fees) | 0 |
| PI10 | `0x401d4bd5` | `JA67YGWeTG...` | Native | 25,401.07 (fees) | 0 |
| FORGE | `0x71487ddb` | `BPDTx2GPAs...` | Native | 0 | 0 |
| **OWED** | `0x2403e38a` | `5F1ghJxQTAj3JGLyaGdKghwYBoKzpW8KcdA5Mu8FHxEJ` | **Adapter** | **827,731,368.605557** | **827,724,658.895852** |
| **DINU** | `0x34b725a4` | `2WCmb1v8iorETEPTo1cLYYoqbhjFg92UXGjmsFPZZMAM` | **Adapter** | **758,777,704.380043** | **758,754,441.484328** |

The full store, mint, escrow and PeerConfig addresses are in `solana.json`.

## The twelve Native stores

`oft_type = 0` (Native): an inbound message **mints** on Solana and an outbound send **burns**. `tvl_ld` is 0
and the escrow accounts hold only fees (the amounts above; zero on four). No originals are locked, so forged
Ethereum units sent to Solana only mint new Solana units: dilution, not a redemption. These twelve stay HIGH.

## The two Adapter stores: OWED and DINU

`oft_type = 1` (Adapter): the store locks an existing SPL token in its escrow and pays it out on an inbound
message. Both mints are Token-2022, 9 decimals, about 1 billion supply, with **no mint authority** and no
freeze authority; the escrow is owned by the OFT store and its mint is the store's `token_mint`.

- **OWED:** store `5F1ghJxQTAj3JGLyaGdKghwYBoKzpW8KcdA5Mu8FHxEJ`, mint
  `J89PVVMsEfsGT3LzEhc76eH3XmeNLFrGNprbjQNvM6ea`, escrow `9Lv7i6pjAe37kmeJ9UeXFbkutBRAsQjpW1fDZVCQXNkD`
  holds **827,731,368.605557 OWED**; `tvl_ld` is **827,724,658.895852 OWED** (the escrow also holds 6,709.71
  in fees).
- **DINU:** store `2WCmb1v8iorETEPTo1cLYYoqbhjFg92UXGjmsFPZZMAM`, mint
  `7Tm28BFytYmjSBakML9P6AJJ45rJ5CS12oqxMahZ66ea`, escrow `J7FmL8psMPSwHE1a5LBXdRkkmgbLhZHBDLZvCLXKpTaQ`
  holds **758,777,704.380043 DINU**; `tvl_ld` is **758,754,441.484328 DINU** (23,262.90 in fees).

The peer config for Ethereum (eid 30101) is each Ethereum token (`0x2403e38a` and `0x34b725a4`), with no
rate limits. The inbound release path is LayerZero's OFT Solana `lz_receive`: it checks the peer for the
source eid, consumes the inbound rate limiter (none set), and when `oft_type == Adapter` transfers
`amount_received_ld` from `token_escrow` to the recipient's token account (`unlock from escrow`). Source:
[`lz_receive.rs`](https://github.com/LayerZero-Labs/devtools/blob/4973ba8bef7b0fdf7268469abea3ea50dbd4bbd8/examples/oft-solana/programs/oft/src/instructions/lz_receive.rs)
and [`set_peer_config.rs`](https://github.com/LayerZero-Labs/devtools/blob/4973ba8bef7b0fdf7268469abea3ea50dbd4bbd8/examples/oft-solana/programs/oft/src/instructions/set_peer_config.rs).
The source was not matched to the deployed program; the 223-byte account layout matches its `OFTStore`.

**Who can stop it:** the store admin `46orND2...` can change the peer or set an inbound rate limit
(`set_peer_config`), which closes the route and leaves the originals in escrow (and Ethereum holders' tokens
stuck on Ethereum): a switch that only closes the route, not a fix. `pauser` and `unpauser` are not set, so
`set_pause` has no valid signer. The program has no upgrade authority. None has acted: the stores are
unpaused and no rate limit is set.

## The Ethereum side: the forged mint, then the send home

- **The forged mint** is the run of `message-minters-below-29/run-1.txt` (block 26,740,000): test keys in
  the verifiers' place mint 1,000,000,000 DINU and 1,000,000,000 OWED to the forger; one verifier short is
  refused.
- **The send home** is `send-home.json`: at block 26,740,000 an ordinary `send` from the Uniswap v4
  PoolManager (`0x000000000004444c5dc75cb358380d2e3de08a90`, a holder with ETH) to Solana (eid 30168, 1,000
  tokens, no options) passes for both tokens, with no state override. `quoteSend` asks 1,351,092,182,134,140
  wei; the call returns `OFTReceipt(1,000,000,000,000 sent, 998,000,000,000 received)`: 0.2% (2 DINU / 2
  OWED) goes to `bridgeFeeTo` and 998 is burned. The message is genuine and goes to the Solana peer, which
  pays out of escrow. (DINU outbound nonce 35, OWED 4.)

So a forged Ethereum mint redeems the originals locked on Solana: **OWED and DINU are CRITICAL** by the
home-lockbox rule (#7302, 8293556573, 8293676154). The other twelve stay HIGH.

## Re-run

```
SOLANA_RPC=<Solana RPC endpoint> ETH_RPC_URL=<Ethereum node> python3 read.py
```

`read.py` re-reads the Solana accounts and compares them with `solana.json`, then runs the `quoteSend` and
`send` eth_calls in `send-home.json` at block 26,740,000 and compares their results.
