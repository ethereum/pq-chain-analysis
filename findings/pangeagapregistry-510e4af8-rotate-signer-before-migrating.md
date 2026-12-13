---
id: pangeagapregistry-510e4af8-rotate-signer-before-migrating
format: 2
title: 'Pangea gap registry: replace a co-signer before it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a co-signer moves its account to real code, and the owner can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x510e4af8136dcd18c794cdc4b7aba3af13c57c3a'
  name: PangeaGapRegistry
  code: verified
  code_url: https://etherscan.io/address/0x510e4af8136dcd18c794cdc4b7aba3af13c57c3a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x93620a4a7d45a770ff2e801eb84b03a7630ae8b6'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 12160
impact: liveness
action: Replace a co-signer key with setCoSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x510e4af8136dcd18c794cdc4b7aba3af13c57c3a'
  file: src/v3/gap/PangeaGapRegistry.sol
  line: 684
  has: (address signer, ECDSA.RecoverError e,) = ECDSA.tryRecover(digest, v, r, s);
  says: _coSignValid recovers the co-signature's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x510e4af8136dcd18c794cdc4b7aba3af13c57c3a'
  file: src/v3/gap/PangeaGapRegistry.sol
  line: 686
  has: return e == ECDSA.RecoverError.NoError && isCoSigner(signer);
  says: the signature counts only if the recovered address is a stored co-signer
  for:
  - evidence-1
  - justification
  - what
- id: typehash
  source: '0x510e4af8136dcd18c794cdc4b7aba3af13c57c3a'
  file: src/v3/gap/PangeaGapRegistry.sol
  line: 651
  has: address sender,uint256 amountLD
  says: the co-signed message covers a sender's token send and its amount
  for:
  - what
  - whose
- id: setter
  source: '0x510e4af8136dcd18c794cdc4b7aba3af13c57c3a'
  file: src/v3/gap/PangeaGapRegistry.sol
  line: 472
  has: function setCoSigner(uint8 slot, address key) external onlyOwner {
  says: setCoSigner is callable by the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-write
  source: '0x510e4af8136dcd18c794cdc4b7aba3af13c57c3a'
  file: src/v3/gap/PangeaGapRegistry.sol
  line: 481
  has: coSigners[slot] = key;
  says: setCoSigner writes the new key into the slot
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x510e4af8136dcd18c794cdc4b7aba3af13c57c3a'
  fn: owner()(address)
  args: []
  is: '0x93620a4a7d45a770ff2e801eb84b03a7630ae8b6'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x93620a4a7d45a770ff2e801eb84b03a7630ae8b6'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0x93620a4a7d45a770ff2e801eb84b03a7630ae8b6'
  min: 6923
  says: the owner has sent thousands of transactions
  for:
  - what
- id: cs0
  call: '0x510e4af8136dcd18c794cdc4b7aba3af13c57c3a'
  fn: coSigners(uint256)(address)
  args:
  - 0
  is: '0xf090c81f39c607e8eae6bd30058f15fcb16651fa'
  says: co-signer slot 0 is set at the block
  for:
  - what
- id: cs1
  call: '0x510e4af8136dcd18c794cdc4b7aba3af13c57c3a'
  fn: coSigners(uint256)(address)
  args:
  - 1
  is: '0x6835c0a84e5bad4dc02a2cb53f6dc0b44d8787ff'
  says: co-signer slot 1 is set at the block
  for:
  - what
- id: no-1271
  bytecode: '0x510e4af8136dcd18c794cdc4b7aba3af13c57c3a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x510e4af8136dcd18c794cdc4b7aba3af13c57c3a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-510e4af8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PangeaGapRegistry (verified, not upgradeable): co-signatures count only when ECDSA recovers one
    of the two stored co-signer keys, both without code at the block; the live owner can replace either with setCoSigner.
    A PQ-17 migration notice, INFORMATIONAL (was LOW). The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _coSignValid (PangeaGapRegistry.sol:683-687) ECDSA-recovers only coSigners; owner-only setCoSigner (472-483) rotates them; owner is a live EOA at the block"
  claims: "838d2a896889ea21bfd0af58deb9ea72e7d10224987aca3f9f79fbf5d38942de"
related: []
---

## What happens

The registry accepts a co-signature of a user's oversized token send only when ECDSA recovers one of its two stored co-signer keys. If a co-signer's account takes real code, its co-signatures stop counting; an EIP-7702 delegation keeps working. The owner, a live account, can replace either key.

## Evidence

- [_coSignValid](https://etherscan.io/address/0x510e4af8136dcd18c794cdc4b7aba3af13c57c3a#code) recovers the signer with ECDSA and accepts it only if it is a stored co-signer.
- [setCoSigner](https://etherscan.io/address/0x510e4af8136dcd18c794cdc4b7aba3af13c57c3a#code) lets the owner set either of the two co-signer slots to a new key.

## Reviewer notes

### Mechanism

coSignCheck (called by a token's gap module for an oversized send) decodes v, r, s from the 224-byte oftCmd, builds the EIP-712 GapCoSign digest (chain, token, dstEid, sender, amountLD, minCreditedLD, maxPsE18, deadline, nonce) and calls _coSignValid, which runs ECDSA.tryRecover (line 684) and returns true only if the recovered address is coSigners[0] or coSigners[1] (isCoSigner, lines 486-487). coSignValid exposes the same check. There is no ERC-1271 fallback. setCoSigner (lines 472-483) is onlyOwner and writes coSigners[slot]; renounceOwnership is disabled (lines 296-298). At the block, the owner is an EOA with 6,923 transactions and no pending owner; both co-signer slots hold distinct addresses without code. The source comment describes the co-signers as unfunded keys of the team's co-sign API.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a co-signer with code: neither isValidSignature selector is in the runtime code and _coSignValid has none (lines 683-687).
- Ruled out: a rated issue under EIP-8151 alone: the recovery goes through OpenZeppelin's ECDSA.tryRecover with all gas forwarded, no fixed gas amount; no replay of this address is on record, and its latest traced transactions recovered nothing.
- Ruled out: a path closed for good or a key unset: both co-signer slots are set at the block and the owner is a live EOA.
- Ruled out: delivery keys and gap executors: they are trusted by msg.sender, not by a recovered signature, so they are not affected by the change.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
