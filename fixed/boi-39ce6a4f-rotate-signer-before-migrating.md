---
id: boi-39ce6a4f-rotate-signer-before-migrating
format: 2
title: Boi mint signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39ce6a4ff02012c9f181405149967dba42cccf6d'
  name: Boi
  code: verified
  code_url: https://etherscan.io/address/0x39ce6a4ff02012c9f181405149967dba42cccf6d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb02cd93e68907c7aba6d17138cc6420a51b1c831'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer key with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: genesis
  source: '0x39ce6a4ff02012c9f181405149967dba42cccf6d'
  file: src/Main.sol
  line: 127
  has: if (!checkHash(_hash, _signature, _SIGNER, _quantity)) {
  says: genesisClaim requires a valid signature from the stored signer
  for:
  - what
- id: blist
  source: '0x39ce6a4ff02012c9f181405149967dba42cccf6d'
  file: src/Main.sol
  line: 141
  has: if (!checkHash(_hash, _signature, _SIGNER, _quantity)) {
  says: blistPurchase requires a valid signature from the stored signer
  for:
  - what
- id: recover
  source: '0x39ce6a4ff02012c9f181405149967dba42cccf6d'
  file: src/Main.sol
  line: 247
  has: return _hash.recover(signature) == _account;
  says: the signature is recovered with ECDSA and compared with the stored signer, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x39ce6a4ff02012c9f181405149967dba42cccf6d'
  file: src/Main.sol
  line: 250
  has: function setSigner(address _address) external onlyOwner {
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setpaused
  source: '0x39ce6a4ff02012c9f181405149967dba42cccf6d'
  file: src/Main.sol
  line: 254
  has: function setPaused(bool _state) external onlyOwner {
  says: the owner can pause and unpause minting
  for:
  - what
- id: paused
  call: '0x39ce6a4ff02012c9f181405149967dba42cccf6d'
  fn: paused()(bool)
  is: true
  says: minting is paused at the block
  for:
  - what
- id: owner
  call: '0x39ce6a4ff02012c9f181405149967dba42cccf6d'
  fn: owner()(address)
  is: '0xb02cd93e68907c7aba6d17138cc6420a51b1c831'
  says: the owner that can replace the key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xb02cd93e68907c7aba6d17138cc6420a51b1c831'
  is: empty
  says: the owner is a plain account, with no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xb02cd93e68907c7aba6d17138cc6420a51b1c831'
  min: 24
  says: the owner account has sent transactions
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
- who: r-39ce6a4f, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-3/dormancy (non-blocking): unpausing alone does not restore the signed mint, since _q.mint
    reverts for Boi at the block; the card says paused but not this second blocker; owner can fix both'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Boi mint signer must be rotated before its account takes real code. Boi''s allowlist mint accepts
    a claim or purchase only with a signature from one stored signer key. A signer account that takes real code
    stops counting; an EIP-7702 delegation keeps working. Minting is paused, and the owner, a plain account, can
    unpause it and replace the key. Replace the signer key with setSigner before moving the signer''s account to
    real code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Boi's allowlist mint accepts a claim or purchase only with a signature from one stored signer key. A signer account that takes real code stops counting; an EIP-7702 delegation keeps working. Minting is paused, and the owner, a plain account, can unpause it and replace the key.

## Evidence

- [checkHash](https://etherscan.io/address/0x39ce6a4ff02012c9f181405149967dba42cccf6d#code) recovers the signature with ECDSA and compares it with the stored signer.
- [setSigner](https://etherscan.io/address/0x39ce6a4ff02012c9f181405149967dba42cccf6d#code) lets the [owner](0xb02cd93e68907c7aba6d17138cc6420a51b1c831) replace the key; the owner has sent 24 transactions.

## Reviewer notes

### Mechanism

genesisClaim (lines 116-134) and blistPurchase (136-156) both call checkHash with the stored _SIGNER. checkHash (237-248) rebuilds the message hash from this contract, msg.sender and the quantity, recovers the signature with ECDSA and compares the result with _SIGNER; there is no ERC-1271 branch. setSigner (250-252) is onlyOwner. Both signed paths are whenNotPaused. At the block the contract is paused, the owner is a plain account with 24 transactions, and storage slot 29 (by layout inference, _SIGNER) holds the same address as the owner; that slot is not cited on the card.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: checkHash (lines 237-248) has none.
- Ruled out: key unset: storage slot 29, where the layout puts _SIGNER, is non-zero at the block.
- Ruled out: owner unable to act: owner is a plain account that has sent transactions, so setSigner can be called.
- Ruled out: a direct path: purchase (line 158) needs no signature but only works in the Public phase; the phase is Genesis at the block, and the owner can also airdrop (line 199).
- Ruled out: breaks by itself: nothing here has a fixed gas amount; the only recovery is ECDSA.recover, no replay applies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
