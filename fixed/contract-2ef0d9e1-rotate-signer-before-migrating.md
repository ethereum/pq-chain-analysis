---
id: contract-2ef0d9e1-rotate-signer-before-migrating
format: 2
title: Signers must rotate keys before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the owner can swap that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ef0d9e11f1f960f1aa00fdcae58bddca59de47a'
  code: bytecode
  code_url: https://etherscan.io/address/0x2ef0d9e11f1f960f1aa00fdcae58bddca59de47a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf7761357f9ad72ac90e31613af89ddd1a6027cf3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Have each signer key swapped through the owner's addSigner and removeSigner before that signer's account
  takes real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x2ef0d9e11f1f960f1aa00fdcae58bddca59de47a'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code runs the ecrecover precompile on a signature split into v, r and s
  for:
  - evidence-1
  - what
- id: quorum
  bytecode: '0x2ef0d9e11f1f960f1aa00fdcae58bddca59de47a'
  has: '5060035481101561234057'
  says: after the loop the count of accepted signers is compared with the value in slot 3, the threshold
  for:
  - evidence-1
  - what
- id: threshold
  call: '0x2ef0d9e11f1f960f1aa00fdcae58bddca59de47a'
  fn: threshold()(uint256)
  is: 2
  says: the threshold at the block is 2
  for:
  - what
- id: no1271a
  selector: '0x2ef0d9e11f1f960f1aa00fdcae58bddca59de47a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271b
  selector: '0x2ef0d9e11f1f960f1aa00fdcae58bddca59de47a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: add
  selector: '0x2ef0d9e11f1f960f1aa00fdcae58bddca59de47a'
  fn: addSigner(address)
  says: the code has addSigner
  for:
  - action
  - justification
- id: remove
  selector: '0x2ef0d9e11f1f960f1aa00fdcae58bddca59de47a'
  fn: removeSigner(address)
  says: the code has removeSigner
  for:
  - action
  - justification
- id: owner-only
  call: '0x2ef0d9e11f1f960f1aa00fdcae58bddca59de47a'
  fn: addSigner(address)
  args:
  - '0x0000000000000000000000000000000000000abc'
  from: '0x0000000000000000000000000000000000000def'
  reverts_with: OWNER
  says: a caller that is not the owner cannot add a signer
  for:
  - action
  - justification
- id: owner-live
  nonce: '0xf7761357f9ad72ac90e31613af89ddd1a6027cf3'
  min: 35
  says: the owner account has sent at least 35 transactions
  for:
  - action
  - evidence-2
  - justification
- id: paused
  call: '0x2ef0d9e11f1f960f1aa00fdcae58bddca59de47a'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: unpause-owner
  call: '0x2ef0d9e11f1f960f1aa00fdcae58bddca59de47a'
  data: '0x16c38b3c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xf7761357f9ad72ac90e31613af89ddd1a6027cf3'
  is: 0x
  says: the owner can set the pause flag to false
  for:
  - what
- id: unpause-random
  call: '0x2ef0d9e11f1f960f1aa00fdcae58bddca59de47a'
  data: '0x16c38b3c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000def'
  reverts_with: OWNER
  says: any other caller cannot lift the pause
  for:
  - what
- id: no-guardian
  storage: '0x2ef0d9e11f1f960f1aa00fdcae58bddca59de47a'
  slot: '0xb'
  is: 0
  says: the guardian slot, whose holder could only pause, is unset
  for:
  - what
- id: pause-tx
  tx: '0x32bac6f9519e049cb3d048a9cb6434c822b57eb288e703b8d94d5b240857242d'
  to: '0x2ef0d9e11f1f960f1aa00fdcae58bddca59de47a'
  ok: true
  says: the owner called the contract with the pause function and argument 1 on 2026-09-02
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-2ef0d9e1, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Signers must rotate keys before their accounts take real code. The contract accepts a request only
    when stored signers reach its threshold of 2, each signing with ECDSA. A signer whose account takes real code
    stops counting; an EIP-7702 delegation keeps working. It is paused now, and only its owner can lift that. Have
    each signer key swapped through the owner''s addSigner and removeSigner before that signer''s account INFORMATIONAL
    PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

The contract accepts a request only when stored signers reach its threshold of 2, each signing with ECDSA. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. It is paused now, and only its owner can lift that.

## Evidence

- [Contract code](https://etherscan.io/address/0x2ef0d9e11f1f960f1aa00fdcae58bddca59de47a#code) recovers each signature with ECDSA and checks the count against a stored threshold; it has no ERC-1271 path.
- [Owner call](https://etherscan.io/tx/0x32bac6f9519e049cb3d048a9cb6434c822b57eb288e703b8d94d5b240857242d) to the pause function on 2026-09-02; the owner account is an ordinary account.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. The function with selector 0x353a25c0 reverts when the flag in slot 4 (byte 0, read by paused()) is set, then hashes an EIP-712 struct (domain separator readable) and calls a verification helper. The helper splits a concatenation of 65-byte signatures, recovers each with the ecrecover precompile (custom ECDSA code, strictly increasing addresses), counts those that are stored signers (mapping in slot 1) and requires the count to reach the threshold in slot 3. There is no code-size branch and no ERC-1271 call. addSigner and removeSigner are owner-only (revert OWNER); setThreshold likewise. The owner (slot 0) is an account with no code and 35 transactions at the block. The guardian slot (0xb) is unset. What the signed request makes the contract do was not read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for signers with real code: the code has no isValidSignature selector (either form) and no code-size check before the recovery.
- Ruled out: Setter closed: addSigner, removeSigner and the unpause call are owner-only and the owner is an ordinary account that sent transactions in 2026; pause is not permanent.
- Ruled out: Value at stake: the contract holds no ETH and none of the priced tokens at the block (the tool's read); whose service depends on it is not shown.
- Ruled out: Replays: the dossier lists none; the two recent calls are the owner's pause calls and recover nothing.
- Ruled out: Quorum margin: how many signers are stored and who they are was not read (needs event logs).

### Questions

- Who are the stored signers and how many are there (SignerAdded-style event, topic 0x47d1c22a25bb3a5d4e481b9b1e6944c2eade3181a0a20b495ed61d35b5323f24 emitted by this contract)? Needed to say whose keys must rotate and whether 2 of them can still sign.
- What does a valid signed request make the contract do, and who relies on it?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
