---
id: contract-a0390845-signed-shortcut-lost
format: 2
title: Token permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and approve still does the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa0390845cd597443179a991f5fb7e8a668cf8888'
  code: bytecode
  code_url: https://etherscan.io/address/0xa0390845cd597443179a991f5fb7e8a668cf8888#code
  proxy_of: '0xa547c3db3fff6af28434d96f777eb5a30acfc042'
  copies: 4
  family: eeed82eb4a6406b95ed8c7c9528cb9f5
  upgradeable: 'no'
  admin: '0x644572247b6fd5e34b0bc3399d3531a8ab289196'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 51
impact: liveness
action: Tell holders that an account with real code must call approve itself; its permit signatures stop counting.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0xa0390845cd597443179a991f5fb7e8a668cf8888'
  has: 363d3d373d3d3d363d73a547c3db3fff6af28434d96f777eb5a30acfc0425af4
  says: the address is a minimal clone that delegates every call to the code at 0xa547…c042
  for:
  - evidence-3
  - what
- id: name
  call: '0xa0390845cd597443179a991f5fb7e8a668cf8888'
  fn: name()(string)
  args: []
  is: Tether USD
  says: the token names itself Tether USD
  for:
  - what
- id: symbol
  call: '0xa0390845cd597443179a991f5fb7e8a668cf8888'
  fn: symbol()(string)
  args: []
  is: USDT
  says: the token's symbol is USDT
  for:
  - what
- id: sel-permit
  selector: '0xa547c3db3fff6af28434d96f777eb5a30acfc042'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an ERC-2612 permit function
  for:
  - evidence-1
  - what
- id: sel-approve
  selector: '0xa547c3db3fff6af28434d96f777eb5a30acfc042'
  fn: approve(address,uint256)
  says: the code has an approve function
  for:
  - evidence-2
  - what
- id: precompile-call
  bytecode: '0xa547c3db3fff6af28434d96f777eb5a30acfc042'
  has: 60809060015afa15610bb0575f51
  says: the recovery is a STATICCALL to precompile 0x01 that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: permit-cmp
  bytecode: '0xa547c3db3fff6af28434d96f777eb5a30acfc042'
  has: 5b8416141590
  says: permit compares the recovered address with the owner argument (AND, EQ, ISZERO at 0x0ba3)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xa0390845cd597443179a991f5fb7e8a668cf8888'
  data: '0xd505accf000000000000000000000000e482420e2bb8789e4c93f50645f7552c2480baee000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e9000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b7c7a02a59197f3f5c9ea877ade6afde0bf943315832fa4c3989704fec0cb1dad7e8c5792eade4c40edacb278f2468988ff01e5a4d23f0053db9bb23fabdb261c'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit whose signature does not recover to the owner reverts with 'invalid signature'
  for:
  - evidence-3
- id: permit-ok
  call: '0xa0390845cd597443179a991f5fb7e8a668cf8888'
  data: '0xd505accf000000000000000000000000e482420e2bb8789e4c93f50645f7552c2480baee000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b7c7a02a59197f3f5c9ea877ade6afde0bf943315832fa4c3989704fec0cb1dad7e8c5792eade4c40edacb278f2468988ff01e5a4d23f0053db9bb23fabdb261c'
  is: 0x
  says: a permit signed by a fresh key (owner 0xe482…baee, spender 0xdead, value 1000) succeeds at the block
  for:
  - evidence-3
  - what
- id: approve-ok
  call: '0xa0390845cd597443179a991f5fb7e8a668cf8888'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0xe482420e2bb8789e4c93f50645f7552c2480baee'
  is: true
  says: the same holder sets the same allowance by calling approve directly at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xa547c3db3fff6af28434d96f777eb5a30acfc042'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xa547c3db3fff6af28434d96f777eb5a30acfc042'
  has: 0b135d3f
  absent: true
  says: the one-bit-shifted ERC-1271 selector is not in the code either
  for:
  - evidence-1
  - what
- id: permit-approve
  bytecode: '0xa547c3db3fff6af28434d96f777eb5a30acfc042'
  has: 610b77610b7e956110ad565b90556113c056
  says: after the signer check, permit stores the incremented nonce and jumps to the internal approve step at 0x13c0
  for:
  - evidence-2
  - justification
  - what
- id: approve-caller
  bytecode: '0xa547c3db3fff6af28434d96f777eb5a30acfc042'
  has: 60243590336113c056
  says: approve jumps to the same internal step at 0x13c0 with the caller (CALLER) as owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deadline
  bytecode: '0xa547c3db3fff6af28434d96f777eb5a30acfc042'
  has: '86421115611060'
  says: permit reverts once block.timestamp passes the signed deadline
  for:
  - what
- id: deadline-msg
  bytecode: '0xa547c3db3fff6af28434d96f777eb5a30acfc042'
  has: 45524332305065726d69743a206578706972656420646561646c696e65
  says: 'the code carries the revert text ''ERC20Permit: expired deadline'''
  for:
  - what
- id: nonce
  call: '0xa0390845cd597443179a991f5fb7e8a668cf8888'
  fn: nonces(address)(uint256)
  args:
  - '0xe482420e2bb8789e4c93f50645f7552c2480baee'
  is: 0
  says: permit uses a per-holder nonce, 0 for the fresh key used in the test permit
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a0390845, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A clone of unverified token code that names itself Tether USD (USDT) but is not Tether''s token.
    Its permit checks only an ECDSA signature against the holder, guarded by deadline and nonce, with no ERC-1271
    path and no pause; approve does the same by direct call. INFORMATIONAL PQ-19: a holder who moves its account
    to code loses permit but keeps approve. Evidence is bytecode only, so it stays a candidate. The refuter agreed;
    no corrections.'
- who: "reader-68"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok, approve-ok, permit-cmp, permit-approve, approve-caller and no-1271 checks pass at the block: permit is live, ecrecover-only, and approve sets the same allowance"
  claims: "133dc9fb41dfcb177ed3f9926e0ef8ebd61222031f21cbc333b4176b90b79fcd"
related: []
---

## What happens

This token, named Tether USD (USDT), lets a holder approve a spender by an ECDSA permit or by calling approve. Permit is live at the block; only the deadline, nonce and signature guard it. Holders whose accounts take real code lose permit and keep approve; an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xa547c3db3fff6af28434d96f777eb5a30acfc042#code) recovers the signer with ecrecover and requires it to equal the holder; the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0xa547c3db3fff6af28434d96f777eb5a30acfc042#code) sets the same allowance for the caller through the same internal step, with no signature.
- [This token](https://etherscan.io/address/0xa0390845cd597443179a991f5fb7e8a668cf8888) runs that code as a clone; a permit signed by a fresh key goes through at the block.

## Reviewer notes

### Mechanism

The address is a 45-byte clone that delegates every call to unverified code at 0xa547…c042 (6,828 bytes), read from its runtime bytecode. permit (0xd505accf, entry 0x09fc) reverts 'ERC20Permit: expired deadline' when block.timestamp > deadline (0x0a3d), reads nonces[owner] (mapping slot 3), builds the EIP-712 digest with the stored domain separator (slot 0x39), and calls precompile 0x01 by STATICCALL with all remaining gas (0x0b46-0x0b49). The result must be non-zero and equal the owner argument, else 'ERC20Permit: invalid signature' (0x0ba3); then it stores the incremented nonce and jumps to the internal approve step at 0x13c0 (0x0b6c-0x0b7a). approve (0x095ea7b3, entry 0x025e) jumps to the same 0x13c0 with CALLER as owner (0x027b-0x0280). 0x13c0 only rejects a zero owner or spender, stores the allowance (mapping slot 2) and emits Approval. No pause flag, owner check or other stored guard lies on the permit path. An eth_call of permit signed by a fresh key returns successfully at the block; the same call with a changed value reverts 'invalid signature'.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: neither 1626ba7e nor its one-bit-shifted form 0b135d3f is in the code; the recovered address is compared with the owner argument only.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (0x0b48), so EIP-8151's higher price breaks nothing with nobody migrating.
- Ruled out: a signature re-checked later: the permit signature is checked in the same call that uses it.
- Ruled out: an implementation not in use: this address is the clone, initialized with its own name, symbol and supply, and permit runs against its state.
- Ruled out: a closed path: permit succeeds at the block for a fresh key; the owner functions (transferOwnership, renounceOwnership, removeTransferConstraints) are not on the permit or approve path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
