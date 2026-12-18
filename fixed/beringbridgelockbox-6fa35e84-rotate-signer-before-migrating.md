---
id: beringbridgelockbox-6fa35e84-rotate-signer-before-migrating
format: 2
title: Lockbox releases stop if its oracles move their accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if oracles move their accounts to real code; the owner can replace their keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  name: BeringBridgeLockbox
  code: verified
  code_url: https://etherscan.io/address/0x6fa35e84f2bae975175b7390fb1c361e1242b293#code
  copies: 6
  family: 2fc70150d3b0fcbdb3f188b2e3092940
  upgradeable: 'no'
  admin: '0xc444c03d7446d35055a5e104e00316fa502a34a1'
value:
  usd: 57
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace an oracle's key with setOracles before that oracle's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  file: src/BeringBridgeLockbox.sol
  line: 224
  has: address signer = ECDSA.recover(digest, signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  file: src/BeringBridgeLockbox.sol
  line: 227
  has: if (!seen[j] && signer == oracles[j]) {
  says: the recovered address is matched against the stored oracles, each counted once
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  file: src/BeringBridgeLockbox.sol
  line: 12
  has: uint8 public constant THRESHOLD = 3;
  says: three matching oracles are needed
  for:
  - evidence-1
  - what
- id: lockfn
  source: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  file: src/BeringBridgeLockbox.sol
  line: 91
  has: token.safeTransferFrom(msg.sender, address(this), amount);
  says: users lock tokens into the lockbox
  for:
  - what
  - whose
- id: rotate
  source: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  file: src/BeringBridgeLockbox.sol
  lines:
  - 169
  - 173
  has: function setOracles(address[5] calldata newOracles) external onlyOwner { _validateOracles(newOracles); oracles
    = newOracles;
  says: the owner replaces all five oracles
  for:
  - action
  - evidence-2
  - justification
  - what
- id: migrate
  source: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  file: src/BeringBridgeLockbox.sol
  lines:
  - 175
  - 180
  has: token.safeTransfer(newLockbox, amount);
  says: the owner can move tokens out without oracle signatures
  for:
  - what
- id: owner
  call: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  fn: owner()(address)
  is: '0xc444c03d7446d35055a5e104e00316fa502a34a1'
  says: the owner that can call setOracles
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xc444c03d7446d35055a5e104e00316fa502a34a1'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xc444c03d7446d35055a5e104e00316fa502a34a1'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: token
  call: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  fn: token()(address)
  is: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  says: the locked token is XAUt
  for:
  - what
- id: balance
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  is: 14996
  says: the lockbox holds 14,996 base units of XAUt
  for:
  - whose
- id: lockrec
  call: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  fn: locks(uint256)(address,uint256,bytes32,bytes32,bytes32,uint32,bool,bool)
  args:
  - 1
  is:
  - '0xc6ff128128dfed1ced62782edf4aad8ccb50fd50'
  - 14996
  - '0x611a55d64ec7b5f94a6ce33c997fff9dcd6a1d435fc9478977213afc9791e2ff'
  - '0xe38eb0493e554c6621dc7ec7f806d83f770d72c36c475ea7bb413cd82539632a'
  - '0xccffeabe61e22f726de926a31d3b51dd6467624e8769ebcbfa49fffa12752529'
  - 0
  - false
  - false
  says: lock 1, open, holds a user's 14,996 base units, the whole balance
  for:
  - whose
- id: o0
  call: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  fn: oracles(uint256)(address)
  args:
  - 0
  is: '0xa61677439afe33ab30daf7f148a2cb8997476ab4'
  says: oracle 0 is set
  for:
  - what
- id: o1
  call: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  fn: oracles(uint256)(address)
  args:
  - 1
  is: '0xa93b3ced491674c5696e6a0a50a1979bbff25019'
  says: oracle 1 is set
  for:
  - what
- id: o2
  call: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  fn: oracles(uint256)(address)
  args:
  - 2
  is: '0x7ad10036ac5706c2a5d4104a63fbc37525d41059'
  says: oracle 2 is set
  for:
  - what
- id: o3
  call: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  fn: oracles(uint256)(address)
  args:
  - 3
  is: '0x1d824171f44d07d1f3f2e5051561a52fce197e6f'
  says: oracle 3 is set
  for:
  - what
- id: o4
  call: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  fn: oracles(uint256)(address)
  args:
  - 4
  is: '0x0580ae65699ba8515b12d6f0e3a51569003bcf59'
  says: oracle 4 is set
  for:
  - what
- id: c0
  code: '0xa61677439afe33ab30daf7f148a2cb8997476ab4'
  is: empty
  says: oracle 0 has no code
  for:
  - notes
- id: c1
  code: '0xa93b3ced491674c5696e6a0a50a1979bbff25019'
  is: empty
  says: oracle 1 has no code
  for:
  - notes
- id: c2
  code: '0x7ad10036ac5706c2a5d4104a63fbc37525d41059'
  is: empty
  says: oracle 2 has no code
  for:
  - notes
- id: c3
  code: '0x1d824171f44d07d1f3f2e5051561a52fce197e6f'
  is: empty
  says: oracle 3 has no code
  for:
  - notes
- id: c4
  code: '0x0580ae65699ba8515b12d6f0e3a51569003bcf59'
  is: empty
  says: oracle 4 has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6fa35e84, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Bering bridge lockbox: releases a user''s locked XAUt only when 3 of 5 stored oracles sign with
    ECDSA, no ERC-1271; the owner (a live account without code) replaces the set with setOracles and can move tokens
    with emergencyMigrate. An oracle that moves to real code makes its signature revert the release, so the sender
    uses another oracle''s; a migration notice, INFORMATIONAL PQ-17 (was LOW), impact liveness. One open lock holds
    the whole balance (about 57 USD). The author ruled out signature-rechecked: the release is checked in the call
    that pays. Fix: rotate an oracle''s key with setOracles before it migrates. No corrections by the reader; refuter
    agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verify3of5 matches ECDSA.recover against 5 stored oracles, threshold 3 (BeringBridgeLockbox.sol:12,217-240); owner EOA can setOracles (169-173); all node checks ok"
  claims: "ea75b832a867600b358cebf904c6dce505f812b53a97ca64dbb9044977c2e993"
related: []
---

## What happens

This lockbox holds XAUt that users lock, and releases it when three of its five stored oracles sign with ECDSA. An oracle whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner can replace the oracles or move the tokens out.

## Evidence

- [releaseAfterLiquidBurn](https://etherscan.io/address/0x6fa35e84f2bae975175b7390fb1c361e1242b293#code) recovers each signature with ECDSA and needs three matches among the five stored oracles.
- The [owner](https://etherscan.io/address/0xc444c03d7446d35055a5e104e00316fa502a34a1), an account without code, can replace all five oracles with setOracles.

## Reviewer notes

### Mechanism

releaseAfterLiquidBurn builds a sha256 digest of the burn outpoint, amount and recipient and calls _verify3of5, which recovers each signature with OpenZeppelin ECDSA (ecrecover with all gas forwarded) and counts distinct matches against the five stored oracles; three matches release the tokens. setOracles (onlyOwner) replaces all five. emergencyMigrate (onlyOwner) moves tokens to another address without signatures. At block 26,438,999 the five oracles are set and none has code; the owner is an account without code that has sent 2 transactions; one lock (id 1, 14,996 base units of XAUt) is open and equals the balance.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for oracles with code: _verify3of5 compares only the recovered address (lines 217-240).
- Ruled out: unset or contract keys: all five oracles are set and have no code at the block.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover through OpenZeppelin ECDSA, which forwards all gas.
- Ruled out: a signature checked later after another party acted on it: release signatures are checked in the same call that pays out, and the digest does not bind an oracle set, so a replaced oracle set can sign the same release again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
