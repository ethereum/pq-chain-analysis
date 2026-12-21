---
id: gachaengine-99160afd-rotate-signer-before-migrating
format: 2
title: GachaEngine's signing key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Redemptions stop if the signing key's account takes real code; an admin can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99160afdd4a143068e1e172446376f30afebda67'
  name: GachaEngine
  code: verified
  code_url: https://etherscan.io/address/0x99160afdd4a143068e1e172446376f30afebda67#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signing key with setSignatureGenerator before moving the current key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x99160afdd4a143068e1e172446376f30afebda67'
  file: contracts/GachaEngine.sol
  line: 70
  has: address signer = digest.recover(signature);
  says: execute recovers the signer of the request with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x99160afdd4a143068e1e172446376f30afebda67'
  file: contracts/GachaEngine.sol
  line: 71
  has: 'require(signer == signature_generator, "GachaEngine: invalid signature");'
  says: the recovered address must equal the stored signing key
  for:
  - evidence-1
  - justification
  - what
- id: burnmint
  source: '0x99160afdd4a143068e1e172446376f30afebda67'
  file: contracts/GachaEngine.sol
  lines:
  - 75
  - 76
  has: item.mintBatch(user, itemsId, "");
  says: on a match it burns the user's tickets and mints items
  for:
  - what
- id: rotate
  source: '0x99160afdd4a143068e1e172446376f30afebda67'
  file: contracts/GachaEngine.sol
  lines:
  - 117
  - 119
  has: function setSignatureGenerator(address _signature_generator) public onlyRole(DEFAULT_ADMIN_ROLE) {
  says: an admin can replace the signing key
  for:
  - action
  - evidence-2
  - justification
- id: signer
  storage: '0x99160afdd4a143068e1e172446376f30afebda67'
  slot: '0x3'
  is: '0x00000000000000000000000088935e6394c62aaca273b6950b5ee4fbfe82d0f6'
  says: the stored signing key
  for:
  - action
- id: signer-eoa
  code: '0x88935e6394c62aaca273b6950b5ee4fbfe82d0f6'
  is: empty
  says: the signing key's account has no code today
  for:
  - what
- id: signer-nonce
  nonce: '0x88935e6394c62aaca273b6950b5ee4fbfe82d0f6'
  is: 20
  says: the signing key's account has sent transactions
  for:
  - notes
- id: signer-admin
  call: '0x99160afdd4a143068e1e172446376f30afebda67'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x88935e6394c62aaca273b6950b5ee4fbfe82d0f6'
  is: true
  says: the signing key holds the admin role that can call setSignatureGenerator
  for:
  - action
  - evidence-2
  - justification
- id: paused
  call: '0x99160afdd4a143068e1e172446376f30afebda67'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: minter
  call: '0x023416a7d2b116ef387a0de1912959d2f1a318d0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x99160afdd4a143068e1e172446376f30afebda67'
  is: true
  says: this address may still mint on the item contract
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-99160afd, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: this GachaEngine''s execute burns tickets and mints items only on a plain
    ECDSA signature from one stored key (no ERC-1271); the key holds the admin role and can replace itself with
    setSignatureGenerator. One refuter agrees.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute requires the ECDSA signer to equal signature_generator (GachaEngine.sol:70-71); setSignatureGenerator (117-119) rotates it and the key holds DEFAULT_ADMIN_ROLE."
  claims: "a11b1805946392c51720b7309037ec8230a2a71ff7a07624310973fd8dc5e898"
related: []
---

## What happens

GachaEngine burns a user's tickets and mints items when one stored signing key approves the request with ECDSA. If that key's account takes real code, no request is accepted; an EIP-7702 delegation keeps working. The contract is not paused.

## Evidence

- [execute](https://etherscan.io/address/0x99160afdd4a143068e1e172446376f30afebda67#code) recovers the signer with ECDSA and requires it to equal the stored signing key.
- [setSignatureGenerator](https://etherscan.io/address/0x99160afdd4a143068e1e172446376f30afebda67#code) lets an admin replace the key; the current key holds the admin role.

## Reviewer notes

### Mechanism

execute (GachaEngine.sol lines 63-79) builds an EIP-712 digest of the request, recovers the signer with OpenZeppelin ECDSA.recover (line 70, which calls ecrecover) and requires it to equal signature_generator (line 71, storage slot 3, 0x88935e6394c62aaca273b6950b5ee4fbfe82d0f6 at the block, an account with no code and nonce 20). On a match it burns the user's tickets on the ticket contract and mints items on the item contract, where this address holds MINTER_ROLE. setSignatureGenerator (lines 117-119) replaces the key and is restricted to DEFAULT_ADMIN_ROLE, which the current key itself holds. Under EIP-8151 a key whose account takes real code no longer recovers, so execute reverts for every request until an admin sets a new key; the admin can still call the setter by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signing key with code: execute compares only the ECDSA-recovered address (lines 70-71), and the verified source has no isValidSignature.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover with all gas forwarded (ECDSA.sol line 139).
- Ruled out: a paused or retired path: paused() is false and this address still holds MINTER_ROLE on the item contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
