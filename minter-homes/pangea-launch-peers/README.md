# What the Pangea launch tokens' peers do on the other chains

Read on 2 January 2027 for the five Pangea launch token cards, at block 26,740,000 on Ethereum: PVE (`pangeaoft-5fa358b0`), WOJAK (`pangeaoft-9d7e01f6`), THALASSA (`pangeaoftv2-a96a9a24`), ZGAP (`pangeaoftv2-dba134ad`) and MEME (`pangeaoftv3-19993b3c`).

Each Ethereum token is a LayerZero OFT: its `_credit` mints. Its peers are on BNB Chain (30102), Base (30184), Solana (30168) and Robinhood Chain (30416); MEME has no Base peer.

## BNB Chain, Base and Robinhood Chain: the same burn-and-mint token

On each of these chains the peer is an OFT token: `token()` returns the peer's own address, `symbol()` matches, `peers(30101)` is the Ethereum token, and the code has the same length as the Ethereum token's (12,900 bytes for PVE and WOJAK, 13,095 for THALASSA and ZGAP, 14,448 for MEME). An OFT adapter's `token()` returns the underlying token instead; these peers burn on send and mint on receive.

| Token | Chain | Peer | `token()` | `peers(30101)` |
|---|---|---|---|---|
| PVE | BNB Chain | `0x0d1a5954dad14a05ebde84e9c5e1595bf64ce6ea` | itself | `0x5fa358b0449f32afbe28d39e96d729f7229af6ea` |
| PVE | Base | `0xd8fcf7887d60934a447080a5ff314fd8c89bf6ea` | itself | `0x5fa358b0449f32afbe28d39e96d729f7229af6ea` |
| PVE | Robinhood Chain | `0xcb1172b34306cae952fa806a4930b8f05ea436ea` | itself | `0x5fa358b0449f32afbe28d39e96d729f7229af6ea` |
| WOJAK | BNB Chain | `0x60ef0f1f27aabe653eab60d4bbd9eb61cbc3b6ea` | itself | `0x9d7e01f6f4dcfbe3df783d18326e4d1fd8be16ea` |
| WOJAK | Base | `0x2b21b23857685ce0ad7f2422583515d32b1476ea` | itself | `0x9d7e01f6f4dcfbe3df783d18326e4d1fd8be16ea` |
| WOJAK | Robinhood Chain | `0xb6a7f6211e97f341bb270479ce0348dc1cf156ea` | itself | `0x9d7e01f6f4dcfbe3df783d18326e4d1fd8be16ea` |
| THALASSA | BNB Chain | `0xa96a9a24d9d18471339419dd00ef896394abd6ea` | itself | `0xa96a9a24d9d18471339419dd00ef896394abd6ea` |
| THALASSA | Base | `0xa96a9a24d9d18471339419dd00ef896394abd6ea` | itself | `0xa96a9a24d9d18471339419dd00ef896394abd6ea` |
| THALASSA | Robinhood Chain | `0xa96a9a24d9d18471339419dd00ef896394abd6ea` | itself | `0xa96a9a24d9d18471339419dd00ef896394abd6ea` |
| ZGAP | BNB Chain | `0xdba134ad399e15d9175ce6bc97beca7001fb96ea` | itself | `0xdba134ad399e15d9175ce6bc97beca7001fb96ea` |
| ZGAP | Base | `0xdba134ad399e15d9175ce6bc97beca7001fb96ea` | itself | `0xdba134ad399e15d9175ce6bc97beca7001fb96ea` |
| ZGAP | Robinhood Chain | `0xdba134ad399e15d9175ce6bc97beca7001fb96ea` | itself | `0xdba134ad399e15d9175ce6bc97beca7001fb96ea` |
| MEME | BNB Chain | `0x19993b3cf15c1055063468eb932f5e335a7526ea` | itself | `0x19993b3cf15c1055063468eb932f5e335a7526ea` |
| MEME | Robinhood Chain | `0x19993b3cf15c1055063468eb932f5e335a7526ea` | itself | `0x19993b3cf15c1055063468eb932f5e335a7526ea` |

## Solana: OFT Store accounts

The Solana peers are OFT Store accounts owned by the OFT program `SNyKyiZYU4R54SF9sYLmjCaCUsa1sC6QouNAj3x3Zzf`. Its programdata account has no upgrade authority. Each store's PeerConfig account for EID 30101 has the Ethereum token as `peer_address`, and no inbound or outbound rate limit is set.

| Token | OFT Store | `oft_type` | `tvl_ld` | Token mint | Token escrow balance |
|---|---|---|---|---|---|
| PVE | `6zWs8f9rMde2CyA6hbsWGwwHnkZzgRNiQ5ZZH25oGPkV` | Native (0) | 0 | `EVQtaC7JhakRZr4deKv8nbhqs9YaRt3eVDxt6DyQo6ea` | 13,038.725322 (fees) |
| WOJAK | `J1PPidxsBSNNrBAMCcsAnYTryJMDtQ9yd7M2fsFWjuNJ` | Native (0) | 0 | `ALYcaLvdxJjq65cSJLoHFtxfPMAqeYBUspVG4wk5t6ea` | 16,533.965679 (fees) |
| THALASSA | `BezXTiYoTFZ8f5WwJuxQycoEyLuysoZY2bQdDfeS4zMz` | Adapter (1) | 802,380,050.744415 | `H4SSuvv3UheHxNXfTekE3g5gdn2wZY9Xn6FAQ1Ydq6ea` | 802,380,050.744415 |
| ZGAP | `4GWsxvEDccKdyTb6rgmDxDpeaxWfGDjoNyoPJoewsQbB` | Native (0) | 0 | `5KtxmGhFfy6QaoU3Qtu2ouweqq1qfXfNZHg3CJH7y6ea` | 0 |
| MEME | `GRdwVNmFmfdQdxbYNrvvqEkP4owUA2sMvHZM4qqkA8q` | Native (0) | 0 | `FT6bnAW3LrEeDVAJtvWJSPK6XNJ4M4RRiApV4fbar6ea` | 245,615.924525939 (fees) |

For a Native store, `tvl_ld` is always 0 and the store mints on receive (`lz_receive.rs` lines 129-149); its token escrow holds only the fee balance. For THALASSA's Adapter store, the escrow holds the originals and `lz_receive` unlocks from it (lines 109-128).

## THALASSA: the Solana peer locks originals

- Store `BezXTiYoTFZ8f5WwJuxQycoEyLuysoZY2bQdDfeS4zMz` is an Adapter (`oft_type` 1), `tvl_ld` 802,380,050,744,415,000 raw (9 decimals), with `token_mint` `H4SSuvv3UheHxNXfTekE3g5gdn2wZY9Xn6FAQ1Ydq6ea`: SPL Token-2022, name "Thalassa Liquidity", symbol "THALASSA", 9 decimals.
- Its `token_escrow` `bytzsYBvp11k8aZSyB6Pw7LsfpRGPToJHMqfGfZ7wx6` holds 802,380,050,744,415,000 raw = 802,380,050.744415 THALASSA, the whole `tvl_ld`.
- Its PeerConfig for EID 30101, `9drQ3pwF83NcRfyF24xuC7LqvPDDpvBV16YSE1iyw8XA`, has `peer_address` `0x000000000000000000000000a96a9a24d9d18471339419dd00ef896394abd6ea` (the Ethereum token), and no inbound or outbound rate limit. The whole balance is within the limit.
- The OFT program's `lz_receive` unlocks from escrow when `oft_type` is Adapter (LayerZero-Labs/devtools at `4973ba8bef7b0fdf7268469abea3ea50dbd4bbd8`, `examples/oft-solana/programs/oft/src/instructions/lz_receive.rs` lines 109-128). The deployed program was not matched to that source.
- The store's admin is `46orND2UWkrM1tDAVwUGTGJf96GerymaP4wVJXbir9Zo`, a plain key; no pauser or unpauser is set, and `paused` is false. The admin can pause the store or replace its peer (same source, `set_oft_config.rs` lines 9-12 and 38-39; `set_peer_config.rs` lines 15-19 and 28-29). None has acted. Closing the route leaves the Ethereum holders with no way home, so it is not a fix.

## Reads to repeat

- BNB Chain, Base, Robinhood Chain: `eth_call` `token()`, `symbol()` and `peers(uint32)` on each peer, and `eth_getCode`; values above.
- Solana: `getAccountInfo` (base64) on each OFT Store and on the program and its programdata account; `getTokenAccountBalance` on each `token_escrow`; `getAccountInfo` on the PeerConfig account derived under the OFT program with seeds `["Peer", store, 30101 big-endian]`.

## What this means for the cards

- THALASSA: CRITICAL. Forged verifier keys mint THALASSA on Ethereum, and the forged units can be sent home to Solana, where the adapter releases the 802,380,050.744415 THALASSA locked there.
- PVE, WOJAK, ZGAP, MEME: HIGH. Every peer burns and mints; none locks originals. A forged mint dilutes holders.
