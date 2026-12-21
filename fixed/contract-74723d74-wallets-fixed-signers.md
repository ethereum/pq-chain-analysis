---
id: contract-74723d74-wallets-fixed-signers
format: 2
title: Multisig wallet locks once two of its three fixed owners take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless two of the three owners move their accounts to real code; no function replaces
  an owner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74723d741f2d5e2e9d2a1d83e22a943d03647ce0'
  code: bytecode
  code_url: https://etherscan.io/address/0x74723d741f2d5e2e9d2a1d83e22a943d03647ce0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move out anything the wallet holds, with two owner signatures, before two of its three owners move their
  accounts to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x74723d741f2d5e2e9d2a1d83e22a943d03647ce0'
  has: 600183601b
  says: the signed paths push precompile 1 and v+27 to recover each signature with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x74723d741f2d5e2e9d2a1d83e22a943d03647ce0'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash carries the Ethereum Signed Message prefix of an ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: factoryonly
  bytecode: '0x74723d741f2d5e2e9d2a1d83e22a943d03647ce0'
  has: 7f00000000000000000000000023891d24e2b9b21c98c61e6e76496b8757e96de273ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614
  says: the owner setter compares msg.sender with the factory address fixed in the code
  for:
  - evidence-2
  - justification
  - what
- id: factory
  call: '0x74723d741f2d5e2e9d2a1d83e22a943d03647ce0'
  fn: factory()(address)
  is: '0x23891d24e2b9b21c98c61e6e76496b8757e96de2'
  says: the factory that alone may set the owners
  for:
  - evidence-2
- id: fcreate2
  bytecode: '0x23891d24e2b9b21c98c61e6e76496b8757e96de2'
  has: f590508073ffffffffffffffffffffffffffffffffffffffff166374f9b9e8
  says: the factory calls the owner setter on the address CREATE2 just returned
  for:
  - evidence-2
  - justification
  - what
- id: owners
  call: '0x74723d741f2d5e2e9d2a1d83e22a943d03647ce0'
  fn: getOwners()(address[])
  is:
  - '0x9e7422383f4eeb6cf91caff85f5831b995eb5081'
  - '0xda235347f8ab39460ab2f9061bc1185fa49045db'
  - '0x1c81a9815dbf31fc719574739abe196aa8f3b869'
  says: the wallet's three owners
  for:
  - action
  - evidence-1
  - evidence-3
  - what
  - whose
- id: required
  call: '0x74723d741f2d5e2e9d2a1d83e22a943d03647ce0'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are required
  for:
  - action
  - evidence-1
  - what
- id: o0
  code: '0x9e7422383f4eeb6cf91caff85f5831b995eb5081'
  is: empty
  says: owner 1 has no code
  for:
  - whose
- id: o1
  code: '0xda235347f8ab39460ab2f9061bc1185fa49045db'
  is: empty
  says: owner 2 has no code
  for:
  - whose
- id: o2
  code: '0x1c81a9815dbf31fc719574739abe196aa8f3b869'
  is: empty
  says: owner 3 has no code
  for:
  - whose
- id: no-1271
  bytecode: '0x74723d741f2d5e2e9d2a1d83e22a943d03647ce0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x74723d741f2d5e2e9d2a1d83e22a943d03647ce0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: relay
  tx: '0xff1d8abf9a0e7bef07c4a2ee4d93b0986dca28fedee2962b7a726c149f76c6ec'
  to: '0x74723d741f2d5e2e9d2a1d83e22a943d03647ce0'
  ok: true
  says: a spendAny sent by 0x4907adc7..., not an owner, succeeded
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x74723d741f2d5e2e9d2a1d83e22a943d03647ce0'
  is: 0
  says: the wallet holds no ETH
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x74723d741f2d5e2e9d2a1d83e22a943d03647ce0'
  is: 0
  says: the wallet holds no USDT, the token of its past spends
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-74723d74, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 2-of-3 wallet (its revert strings name Fintoch; project left unset). It accepts only
    ECDSA signatures from two distinct fixed owners, recovered with all remaining gas. The only owner setter answers
    the factory 0x23891d24, on a wallet it has just created, so owners can never change. It locks once two owners
    move to real code: a migration notice, INFORMATIONAL (was HIGH), PQ-17. It holds no ETH and no USDT, and its
    spend nonce is 5. The refuter agreed; the wallet''s unlimited USDT allowance to one contract cannot take funds
    from it. A candidate on bytecode evidence.'
- who: "reader-17"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrec, prefix and required show 2-of-3 ECDSA owners; factoryonly and fcreate2 show only the factory sets owners, right after CREATE2 (its two call sites), so owners never change"
  claims: "a94d51818be3cd788c6cec2591f301a4c4a08479060018d54868922d6d715d6e"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet moves funds only when two of its three fixed owners sign with ECDSA; anyone may submit the call. No function replaces an owner, so once two owners' accounts take real code nothing leaves; an EIP-7702 delegation keeps working. It holds no ETH or USDT now.

## Evidence

- The [bytecode](https://etherscan.io/address/0x74723d741f2d5e2e9d2a1d83e22a943d03647ce0#code) recovers each signature with ecrecover and needs 2 distinct addresses from its list of 3 owners.
- Only the [factory](https://etherscan.io/address/0x23891d24e2b9b21c98c61e6e76496b8757e96de2) may set the owners, and it does so once, on the wallet it has just created.
- A [signed spend](https://etherscan.io/tx/0xff1d8abf9a0e7bef07c4a2ee4d93b0986dca28fedee2962b7a726c149f76c6ec) sent by an address that is not an owner succeeded.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. spend, spendERC20, spendAny, crossChain, toSwap, setBorrowInfo and liquidatedAssets each call a check that requires equal-length v, r, s arrays, at most owners.length and at least required (slot 5, 2) signatures, hashes the wallet address, the call's arguments and the spend nonce (slot 6, now 5) under the Ethereum Signed Message prefix, recovers each signature through a STATICCALL to precompile 1 with all remaining gas, and requires every recovered address to be an owner (mapping slot 3) and distinct. It then increments the nonce and performs the transfer or call. The code has two CALLER reads: the deposit event in the receive path and the guard of 0x74f9b9e8, which requires msg.sender to be the immutable factory 0x23891d24... and writes owners, required and borrowInfo. The factory calls 0x74f9b9e8 only on the address its CREATE2 just returned, in both of its creating functions; CREATE2 to this existing address fails, so the setter cannot run here again. With two owners' accounts holding real code, at most one owner recovers and every signed path reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a direct call by an owner instead of a signature: no signed function reads msg.sender; the only CALLER reads are the deposit event and the factory guard. A non-owner relayed a spend successfully.
- Ruled out: a fixed gas amount to the precompile: the recovery STATICCALL forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: replacing owners: the only writer of the owner list is 0x74f9b9e8, callable only by the factory, which calls it only on a fresh CREATE2 result.
- Ruled out: a recovery that cannot run today: all three owners hold no code at the block; two have never sent a transaction and are presumed live.
- Ruled out: the revert strings in the code name Fintoch (Fintoch: FORBIDDEN); the project is not set because no verified source or team confirms it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
