---
id: nxv-17bc98da-rotate-signer-before-migrating
format: 2
title: Multisig refuses owners who move their accounts to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if owners move to real code; the other owners can swap a key out first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x17bc98dab176be52f19604d214ce5671d855f516'
  name: NXV
  code: verified
  code_url: https://etherscan.io/address/0x38e9e653ca941060d2454315eb260291746d0b58#code
  proxy_of: '0x38e9e653ca941060d2454315eb260291746d0b58'
  copies: 3
  family: 9fbdadbb693106ba93565e118c9d4fe8
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Swap each owner key with swapOwner before that owner's account moves to real code.
evidence_level: source
checks:
- id: exec
  source: '0x38e9e653ca941060d2454315eb260291746d0b58'
  file: contracts/NXV.sol
  line: 124
  has: checkSignatures(txHash, "", signatures);
  says: execTransaction checks the owners' signatures before executing
  for:
  - action
  - what
- id: loop
  source: '0x38e9e653ca941060d2454315eb260291746d0b58'
  file: contracts/NXV.sol
  line: 173
  has: for(i = 0; i < requiredSignatures; i++) {
  says: a signature is checked for each of the threshold's required signers
  for:
  - evidence-1
- id: ecdsa
  source: '0x38e9e653ca941060d2454315eb260291746d0b58'
  file: contracts/NXV.sol
  line: 175
  has: currentOwner = ecrecover(txHash, v, r, s);
  says: each signature is recovered with ecrecover, the only way a signer is identified
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x38e9e653ca941060d2454315eb260291746d0b58'
  file: contracts/NXV.sol
  line: 177
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "error-sig");
  says: the recovered address must be a stored owner, else the transaction reverts
  for:
  - evidence-1
  - justification
  - what
- id: swap
  source: '0x38e9e653ca941060d2454315eb260291746d0b58'
  file: contracts/base/OwnerManager.sol
  lines:
  - 99
  - 111
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized {
  says: swapOwner replaces an owner in the stored list
  for:
  - action
  - evidence-2
  - justification
- id: selfauth
  source: '0x38e9e653ca941060d2454315eb260291746d0b58'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "Only be called from this contract");
  says: owner changes can only be made by the wallet itself, i.e. a signed transaction
  for:
  - action
  - evidence-2
  - justification
- id: owners
  call: '0x17bc98dab176be52f19604d214ce5671d855f516'
  fn: getOwners()(address[])
  is:
  - '0x353e5ed61dcb964ec517e4160522069afc6800be'
  - '0x394fc24f059065a79489f7792239cec01d1bcb6a'
  - '0x7ab7a7701ab29e427e23b1ccded487ca24045b73'
  - '0xad6312bc1090cd573fb4921269e772c95d95da6d'
  says: the wallet has four owners
  for:
  - what
- id: threshold
  call: '0x17bc98dab176be52f19604d214ce5671d855f516'
  fn: getThreshold()(uint256)
  is: '2'
  says: two owner signatures are required
  for:
  - what
- id: o1
  code: '0x353e5ed61dcb964ec517e4160522069afc6800be'
  is: empty
  says: owner 1 has no code
  for:
  - what
- id: o2
  code: '0x394fc24f059065a79489f7792239cec01d1bcb6a'
  is: empty
  says: owner 2 has no code
  for:
  - what
- id: o3
  code: '0x7ab7a7701ab29e427e23b1ccded487ca24045b73'
  is: empty
  says: owner 3 has no code
  for:
  - what
- id: o4
  code: '0xad6312bc1090cd573fb4921269e772c95d95da6d'
  is: empty
  says: owner 4 has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-17bc98da, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NXV multisig (Safe fork, 2 of 4): owners count only by ECDSA signature (NXV.sol 173-177), no
    ERC-1271 or approveHash; swapOwner through a two-owner transaction rotates a key. PQ-17, INFORMATIONAL (re-rated
    from LOW), funds-locked if three owners migrate unrotated. Refuter agreed.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkNSignatures (NXV.sol:173-177) accepts only ecrecover'd stored owners; swapOwner is authorized (SelfAuthorized.sol:10); node shows 4 codeless owners, threshold 2"
  claims: "f3656851b3caa3264552ce3e3149672624dc44c21c7ac6fde46c443dc72a3496"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose and one of them sends the transaction, since execTransaction has no caller check (contracts/NXV.sol:106-114); that sender first calls each migrated owner's wallet, which vouches for the signature checkNSignatures recovers with ecrecover (line 175) and checks against owners (line 177). The inner call's gas is the owners' signed safeTxGas (lines 128-132), not a fixed stipend."
related: []
---

## What happens

This 2-of-4 multisig runs a transaction only on ECDSA signatures from two of its four owners, with no contract-signature or approved-hash path. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working. If three owners move, the wallet locks.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x38e9e653ca941060d2454315eb260291746d0b58#code) recovers each signature with ecrecover and requires it to be a stored owner.
- [swapOwner](https://etherscan.io/address/0x38e9e653ca941060d2454315eb260291746d0b58#code) replaces an owner, called by the wallet itself through a signed transaction.

## Reviewer notes

### Mechanism

The proxy delegates every call to the NXV singleton (slot 0). execTransaction (NXV.sol 106-138) hashes the transaction, checks the nonce is unused, then checkSignatures -> checkNSignatures (163-180) splits threshold signatures, recovers each with ecrecover and requires the recovered address to be above the previous one and a stored owner. There is no ERC-1271 branch and no approved-hash or msg.sender branch, so an owner can approve only by an ECDSA signature. addOwnerWithThreshold, removeOwner, swapOwner and changeThreshold (OwnerManager.sol) are authorized, i.e. only the wallet itself through execTransaction. At the block the owners are four accounts without code and the threshold is 2, so up to two owners can move to real code and the remaining two can still swap them out; if three move unrotated, no transaction can reach the threshold again.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or approved-hash path for owners with code: checkNSignatures has only ecrecover (lines 173-179).
- Ruled out: a direct path without signatures: the owner setters require msg.sender to be the wallet; the fallback forwards calls to its handler with call, not delegatecall, so the handler cannot act as the wallet.
- Ruled out: a key already with code: all four owners have no code at the block.
- Ruled out: a failure with nobody migrating: the recovery uses all gas forwarded (no fixed amount); the dossier lists no replays for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
