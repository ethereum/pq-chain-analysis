---
id: cryptomonksbridge-1a5daf86-rotate-signer-before-migrating
format: 2
title: CryptoMonks bridge owner must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop if the owner's account takes real code; the owner can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43'
  name: CryptoMonksBridge
  code: verified
  code_url: https://etherscan.io/address/0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf9c2ba78ae44ba98888b0e9eb27eb63d576f261b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43'
  file: /Users/ryanhickman/Documents/GIT/puzlmart/contracts/CryptoMonksBridge.sol
  line: 114
  has: address signer = ecrecover(prefixedHashMessage, _v, _r, _s);
  says: claim recovers the signer of the prefixed hash with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43'
  file: /Users/ryanhickman/Documents/GIT/puzlmart/contracts/CryptoMonksBridge.sol
  lines:
  - 115
  - 116
  has: require(signer == admin, "Invalid");
  says: the recovered signer must equal the owner of the bridge
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43'
  file: /Users/ryanhickman/Documents/GIT/puzlmart/contracts/CryptoMonksBridge.sol
  line: 123
  has: IMigration(Migrate_Contract).mintMachine(_sender, _tokenId);
  says: a valid claim mints the new token on the migration contract
  for:
  - what
- id: bridgelive
  call: '0xa96fbef9ecbde887a0d6936a9dd364c359a9b62b'
  fn: mintMachine(address,uint256)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43'
  is: 1
  says: CryptoMonksV2 still accepts a mint from this bridge at the block
  for:
  - what
- id: notbridge
  call: '0xa96fbef9ecbde887a0d6936a9dd364c359a9b62b'
  fn: mintMachine(address,uint256)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xf9c2ba78ae44ba98888b0e9eb27eb63d576f261b'
  reverts_with: Not Bridge
  says: CryptoMonksV2 refuses a mint from the owner directly
  for:
  - notes
- id: migrated
  call: '0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43'
  fn: totalMigrated()(uint32)
  is: 1
  says: one claim has gone through the bridge
  for:
  - notes
- id: migcontract
  call: '0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43'
  fn: Migrate_Contract()(address)
  is: '0xa96fbef9ecbde887a0d6936a9dd364c359a9b62b'
  says: the bridge mints on this migration contract
  for:
  - notes
- id: rotate
  source: '0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 61
  - 64
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership, and so the signing key, to a new address
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43'
  fn: owner()(address)
  is: '0xf9c2ba78ae44ba98888b0e9eb27eb63d576f261b'
  says: the owner whose signature claims need
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0xf9c2ba78ae44ba98888b0e9eb27eb63d576f261b'
  is: empty
  says: the owner is an account with no code at the block
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1a5daf86-b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CryptoMonksBridge: claim mints CryptoMonksV2 only with an ECDSA signature that recovers owner() (no
    ERC-1271); the owner is a live account without code (682 transactions) and can rotate with transferOwnership;
    CryptoMonksV2 accepts mints only from this bridge. Migration notice, PQ-17, INFORMATIONAL (re-rated from the
    study''s LOW). Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (CryptoMonksBridge.sol:114-116) requires ecrecover == owner(), an EOA that can transferOwnership; V2 still accepts mintMachine from the bridge at the block, so the path is live"
  claims: "8c83fb06e30ea22066e4d7af72704af27103684a598cd350ec92f276372dfed0"
related: []
---

## What happens

This bridge mints a CryptoMonksV2 token to a collector who deposited the old token, when the claim carries an ECDSA signature by the bridge's owner. If the owner's account takes real code, claims stop; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43#code) recovers the signer with ecrecover and requires it to equal owner().
- [Ownable](https://etherscan.io/address/0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43#code) lets the owner, a key with no code, hand ownership to a new address.

## Reviewer notes

### Mechanism

claim (CryptoMonksBridge.sol, lines 106-120) requires that the caller deposited a token (idsAndSenders) and that _oldId was not migrated, recovers the signer of the prefixed hash with ecrecover (line 114) and requires it to equal owner() (lines 115-116). It then calls mintMachine on Migrate_Contract (CryptoMonksV2, 0xa96fbef9...). At the block the bridge is seeded (lockedSeedEncodings 1), totalMigrated is 1, and CryptoMonksV2 still accepts mintMachine from this bridge (a call from it returns 1) and refuses other callers with 'Not Bridge'. The owner is an EOA (no code, nonce 682) and can call transferOwnership (Ownable lines 61-64). The contract has no other mint path and no ERC-1271 branch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for an owner with code: claim has none (lines 106-120).
- Ruled out: a direct path around the signature: CryptoMonksV2 refuses mintMachine from the owner with 'Not Bridge'; only this bridge mints.
- Ruled out: a closed path: the bridge is seeded, the owner is set and CryptoMonksV2 accepts mintMachine from it at the block.
- Ruled out: a gas fault: Solidity's ecrecover forwards all gas to the precompile.
- Ruled out: upgradeability: not a proxy; the tool read no proxy slot and no DELEGATECALL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
