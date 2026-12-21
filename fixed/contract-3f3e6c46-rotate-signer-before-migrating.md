---
id: contract-3f3e6c46-rotate-signer-before-migrating
format: 2
title: This market's signer key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code, and the dev role can replace the
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f3e6c463f55c2ce92c55c665bf23cb734f4788b'
  code: bytecode
  code_url: https://etherscan.io/address/0x3f3e6c463f55c2ce92c55c665bf23cb734f4788b#code
  proxy_of: '0xd5213a33a003aab14d42f38047de53a8b239000d'
  copies: 2
  family: 37fa73d725b39d23eba85f546c5cd5df
  upgradeable: 'yes'
  admin: '0xb54e8fddd270ab1fb55c7ec173264f40f1b0e15a'
value:
  usd: 4
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: compare
  bytecode: '0xd5213a33a003aab14d42f38047de53a8b239000d'
  has: 5b6101985490915073ffffffffffffffffffffffffffffffffffffffff16158061197257506101985460
  says: the signed path loads the stored signer (slot 0x198), rejects a zero signer, and then compares it with the
    recovered address
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x3f3e6c463f55c2ce92c55c665bf23cb734f4788b'
  fn: signer()(address)
  is: '0x677993ede61ab408622bcedafa8564d871cbc3cb'
  says: the stored signer at the block
  for:
  - what
- id: slot
  storage: '0x3f3e6c463f55c2ce92c55c665bf23cb734f4788b'
  slot: '0x198'
  is: '0x000000000000000000000000677993ede61ab408622bcedafa8564d871cbc3cb'
  says: slot 0x198, which the signed path compares with, holds the signer
  for:
  - what
- id: paused
  call: '0x3f3e6c463f55c2ce92c55c665bf23cb734f4788b'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: no-1271
  bytecode: '0xd5213a33a003aab14d42f38047de53a8b239000d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd5213a33a003aab14d42f38047de53a8b239000d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  bytecode: '0xd5213a33a003aab14d42f38047de53a8b239000d'
  has: 5b7fb1e380c01db319c0153ea3bb4fbd0ab6639cc088e3bf8cd5319b128f33a2f9e861126c816123e8565b6101
  says: setSigner checks DEV_ROLE against the caller, then writes slot 0x198
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dev
  call: '0x3f3e6c463f55c2ce92c55c665bf23cb734f4788b'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xb1e380c01db319c0153ea3bb4fbd0ab6639cc088e3bf8cd5319b128f33a2f9e8'
  - 0
  is: '0x5019f6f9626215581c22eebe90da02e6907c8056'
  says: the account that holds DEV_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dev-count
  call: '0x3f3e6c463f55c2ce92c55c665bf23cb734f4788b'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xb1e380c01db319c0153ea3bb4fbd0ab6639cc088e3bf8cd5319b128f33a2f9e8'
  is: 1
  says: one account holds DEV_ROLE
  for:
  - evidence-2
- id: dev-eoa
  nonce: '0x5019f6f9626215581c22eebe90da02e6907c8056'
  is: 46
  says: the DEV_ROLE holder is a live account that has sent transactions
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3f3e6c46, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EthscriptionsMarket proxy (unverified): both signed paths compare an ECDSA-recovered address
    with the signer in slot 0x198, no ERC-1271; setSigner is DEV_ROLE-only, held by a live account (46 txs) that
    also withdraws. PQ-17, INFORMATIONAL (re-rated from LOW), candidate on bytecode. Refuter agreed.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: implementation bytecode at 0x18d8-0x1971 loads slot 0x198 (signer 0x6779...), rejects zero and compares it with the recovered address; DEV_ROLE-gated setSigner writes slot 0x198; one live dev EOA"
  claims: "802ca2d21a1a121c9c62261e447ac1a11ec5c1b6bae518c85371ddd96e5794a9"
related: []
---

## What happens

This contract, not paused, accepts its signed calls only with an ECDSA signature from the one signer it keeps in storage. If that account takes real code, its signatures are refused; an EIP-7702 delegation keeps working. The holder of the dev role can replace the signer.

## Evidence

- The [contract's code](https://etherscan.io/address/0xd5213a33a003aab14d42f38047de53a8b239000d#code) compares the recovered address with the stored signer and never asks that account.
- [setSigner](https://etherscan.io/address/0x3f3e6c463f55c2ce92c55c665bf23cb734f4788b#readProxyContract) replaces the signer; only the dev role, held by one account, can call it.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy; the implementation is unverified and was read from its bytecode. The payable selector 0xe06fc6e5 dispatches to 0x1807, which hashes the order and at 0x18d8 loads storage slot 0x198 (the signer, which signer() returns). It reverts with 0x8baa579f when the signer is zero, when the address recovered by the ecrecover precompile (STATICCALL at 0x33d0 with all remaining gas) differs from it, or when a deadline has passed. Selector 0x33749a7a reaches the same comparison at 0x0c18. No ERC-1271 selector is in the code, so a signer with real code is never asked. setSigner (0x6c19e783) jumps to 0x1242, which checks DEV_ROLE (0xb1e380c0...) against the caller, emits an event and writes slot 0x198. DEV_ROLE and DEFAULT_ADMIN_ROLE are each held by one account, 0x5019f6f9626215581c22eebe90da02e6907c8056, an account without code that has sent 46 transactions. The signer 0x677993ede61ab408622bcedafa8564d871cbc3cb has no code and has never sent a transaction.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: a gas amount fixed in the code: the recovery is a STATICCALL that forwards all remaining gas (GAS before STATICCALL at 0x33cf).
- Ruled out: an unset signer: slot 0x198 and signer() hold 0x677993ede61ab408622bcedafa8564d871cbc3cb at the block.
- Ruled out: a pause: paused() is false at the block.
- Ruled out: an unused implementation: this address is the proxy users call; the signer was recovered here in real transactions (for example 0x553207a6cade3b63d20d7d14289d9619f6cdd5202409ccba138d1afe54deb413, block 17,890,647). The family's other copy was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
