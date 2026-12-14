---
id: contract-ec1a4fca-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec1a4fcaf6525e6e0098b8b67b9fcfc57b335ecc'
  code: bytecode
  code_url: https://etherscan.io/address/0xec1a4fcaf6525e6e0098b8b67b9fcfc57b335ecc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that permit stops for accounts with real code, and that approve keeps working for them.
evidence_level: bytecode
checks:
- id: code
  code: '0xec1a4fcaf6525e6e0098b8b67b9fcfc57b335ecc'
  is: contract
  bytes: 7765
  says: the address holds the 7,765-byte runtime code read here
  for:
  - notes
- id: permit-sel
  selector: '0xec1a4fcaf6525e6e0098b8b67b9fcfc57b335ecc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has an EIP-2612 permit
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0xec1a4fcaf6525e6e0098b8b67b9fcfc57b335ecc'
  fn: approve(address,uint256)
  says: the token has a direct approve
  for:
  - evidence-2
  - what
- id: recover
  bytecode: '0xec1a4fcaf6525e6e0098b8b67b9fcfc57b335ecc'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xec1a4fcaf6525e6e0098b8b67b9fcfc57b335ecc'
  has: 168481036103e057506103de9350611c91565b005b84906325c0072360e11b
  says: permit goes to the internal approval only if the recovered address equals owner, else reverts ERC2612InvalidSigner
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: approve-direct
  bytecode: '0xec1a4fcaf6525e6e0098b8b67b9fcfc57b335ecc'
  has: 5b6024359033611c9156
  says: approve passes CALLER as owner and the amount to the same internal approval at 0x1c91
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-internal
  bytecode: '0xec1a4fcaf6525e6e0098b8b67b9fcfc57b335ecc'
  has: 5b6001600160a01b03169081156112e9576001600160a01b03169182156112d65760207f8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b92591835f526001825260405f20855f5282528060405f2055604051908152a356
  says: the internal approval checks only nonzero owner and spender, writes the allowance and logs Approval
  for:
  - evidence-2
  - what
- id: permit-body
  bytecode: '0xec1a4fcaf6525e6e0098b8b67b9fcfc57b335ecc'
  has: 5b346101cd5760e03660031901126101cd576102ea611796565b6102f26117ac565b604435906064359260843560ff811681036101cd578442116103f7576103cb6103c26001600160a01b039283851697885f52600760205260405f20908154916001830190556040519060208201927f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c984528b6040840152878a1660608401528a608084015260a083015260c082015260c0815261039060e08261182a565b51902061039b611b75565b906040519161190160f01b83526002830152602282015260c43591604260a4359220611d32565b90929192611db4565b168481036103e057506103de9350611c91565b005b84906325c0072360e11b5f5260045260245260445ffd5b8463313c898160e11b5f5260045260245ffd
  says: 'the whole permit body: its one storage read is the owner nonce; its only other gate is the deadline'
  for:
  - what
- id: no-1271
  bytecode: '0xec1a4fcaf6525e6e0098b8b67b9fcfc57b335ecc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: no-1271-oz
  bytecode: '0xec1a4fcaf6525e6e0098b8b67b9fcfc57b335ecc'
  has: 0b135d3f
  absent: true
  says: the code holds no ERC-1271 selector in its shifted form either
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xec1a4fcaf6525e6e0098b8b67b9fcfc57b335ecc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: own-address
  bytecode: '0xec1a4fcaf6525e6e0098b8b67b9fcfc57b335ecc'
  has: 7f000000000000000000000000ec1a4fcaf6525e6e0098b8b67b9fcfc57b335ecc
  says: 'the EIP-712 domain immutable holds this address itself: the code was built for use here, not as a shared
    implementation'
  for:
  - what
- id: supply
  call: '0xec1a4fcaf6525e6e0098b8b67b9fcfc57b335ecc'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1,000,000,000 tokens (18 decimals) exist at the block, so the token is set up at its own address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ec1a4fca, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): Token holders whose accounts take real
    code lose permit approvals. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-body bytes decode to: deadline check, nonce at slot 7, ecrecover, revert 0x4b800e46 unless signer==owner, then 0x1c91; approve-direct sends CALLER to 0x1c91; no 1271 selector"
  claims: "accd923af407fb5665dc8d27a2aedc6dbd52a9d14d0b11519dfe8e16492f3740"
related: []
---

## What happens

This ERC-20 token takes an ECDSA-signed permit, matched to the holder named in the call, or a direct approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working. Permit checks just its deadline and nonce, so the path is live.

## Evidence

- [Its code](https://etherscan.io/address/0xec1a4fcaf6525e6e0098b8b67b9fcfc57b335ecc#code) recovers the permit signer with ecrecover and reverts unless it is the named owner; no ERC-1271 selector.
- [approve](https://etherscan.io/address/0xec1a4fcaf6525e6e0098b8b67b9fcfc57b335ecc#code) passes the caller as owner to the same internal approval that permit reaches.

## Reviewer notes

### Mechanism

Unverified code, read from its runtime bytecode. permit (selector 0xd505accf, offset 0x2d1) reverts with ERC2612ExpiredSignature (0x62791302) when block.timestamp > deadline, increments the owner's nonce (mapping at slot 7), builds the EIP-2612 digest with the domain separator, and recovers the signer at offset 0x1d82 (PUSH1 1, GAS, STATICCALL: all remaining gas). If the recovered address differs from the owner argument it reverts with ERC2612InvalidSigner (0x4b800e46); otherwise it jumps to the internal approval at 0x1c91, which checks only that owner and spender are nonzero, writes the allowance (mapping at slot 1) and logs Approval. approve (0x095ea7b3, offset 0x16a7) calls the same internal approval with CALLER as owner. No pause flag, phase or cap is read on either path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither 1626ba7e nor its shifted form 0b135d3f nor the legacy 20c13b0b appears in the code.
- Ruled out: a fixed gas amount to the precompile: the recovery forwards GAS, all remaining gas.
- Ruled out: an implementation used only behind proxies: the EIP-712 domain immutable holds this address itself, and 1,000,000,000 tokens exist at its own address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
