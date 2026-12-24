---
id: ethereumrandbridge-7af6b170-signer-quorum
format: 2
title: "Bridge releases locked USDT on six of eight guardians' forgeable keys"
status: candidate
severity: MEDIUM
justification: "Six forged keys release the USDT; the code is fixed, but guardians still sign and can move it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  name: "EthereumRandBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7af6b17047c1db6cb54347fdea45cf9179075bfa#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe49bd2571a549e8797be649229f62891fe300d0e"
value:
  usd: 2
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks post-quantum guardian signatures and release the funds to it."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  file: "src/lib/Attestation.sol"
  lines: [208, 210]
  has: "if (recovered != keys[sig.index]) revert WrongGuardian(sig.index);"
  says: "each signature is recovered with ecrecover and must equal the stored guardian key at its index"
  for: [what, evidence-1, justification, action]
- id: "quorum"
  source: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  file: "src/lib/Attestation.sol"
  lines: [172, 202]
  has: "if (sigs.length < need) revert NoQuorum(sigs.length, need);"
  says: "an attestation needs at least two thirds of the set's keys plus one signatures"
  for: [what, evidence-1, justification]
- id: "verify"
  source: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  file: "src/RandBridgeBase.sol"
  line: 401
  has: "Attestation.verifySignatures(p.digest, p.signatures, set.keys);"
  says: "_verify checks the signatures against the stored guardian set's keys"
  for: [evidence-1]
- id: "release"
  source: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  file: "src/RandBridgeBase.sol"
  lines: [277, 284]
  has: "Anyone may submit; the submitter collects the"
  says: "release has no caller check, takes an attestation and verifies it before paying out"
  for: [what, evidence-1]
- id: "rotate"
  source: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  file: "src/RandBridgeBase.sol"
  lines: [415, 436]
  has: "_guardianSets[g.newIndex].keys = g.keys;"
  says: "submitGuardianSetUpgrade installs a new guardian set after verifying the attestation's signatures"
  for: [notes]
- id: "rotate-current"
  source: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  file: "src/RandBridgeBase.sol"
  line: 423
  has: "if (p.guardianSetIndex != currentGuardianSetIndex) revert GuardianSetExpired();"
  says: "a rotation must be signed by the current guardian set"
  for: [notes]
- id: "custody-src"
  source: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  file: "src/RandBridgeBase.sol"
  lines: [229, 230]
  has: "custody[token] += locked;"
  says: "lock pulls the user's tokens into custody"
  for: [what, whose]
- id: "fees-src"
  source: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  file: "src/RandBridgeBase.sol"
  lines: [536, 538]
  has: "if (amount > accruedFees[token]) revert InsufficientFees();"
  says: "the admin withdraws accrued protocol fees, up to accruedFees"
  for: [notes, whose]
- id: "index"
  call: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  fn: "currentGuardianSetIndex()(uint32)"
  is: 1
  says: "the current guardian set is index 1"
  for: [what]
- id: "set1"
  call: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  fn: "guardianSet(uint32)((address[],uint256))"
  args: [1]
  is: [["0x29851d77b4b5b095cd10f85ad76ee917dcf0f0ac", "0xba56d1cec76b461b7aeb04a559350962070b5f7f", "0xc0a9fc250cfe2ae8ebfb6704777e6be4fbe3e374", "0x6f7196e8448415f667b32cf162e8689f98e6a987", "0x4dc932582668dbfeb24c03b22701f7e93ad53320", "0x6d63947627cac07bb863d36e015a714099a57359", "0x849f4e9e2420e115fa6e6715f53279af0a679c39", "0x98fffdec75284d77433404c1c0fc9f90abb58a9c"], 0]
  says: "guardian set 1 holds eight keys and has not expired"
  for: [what]
- id: "paused"
  call: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused"
  for: [notes]
- id: "usdt-bal"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7af6b17047c1db6cb54347fdea45cf9179075bfa"]
  is: 2052999
  says: "the bridge holds 2.052999 USDT"
  for: [what, whose]
- id: "usdt-custody"
  call: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  fn: "custody(address)(uint256)"
  args: ["0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: 2021999
  says: "2.021999 USDT of it is custody that backs users' bridged notes"
  for: [what, whose]
- id: "recent"
  tx: "0xc112ff25f346b5225c6424fd6ffff0da900f4b908f4b471b526f298fa056290d"
  to: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  ok: true
  says: "a release signed by the guardians succeeded in block 26,176,705"
  for: [evidence-2, justification, action]
- id: "usdt-fees"
  call: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  fn: "accruedFees(address)(uint256)"
  args: ["0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: 31000
  says: "0.031 USDT of it is the operator's accrued fees"
  for: [whose]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- ethereumrandbridge-7af6b170-rotate-signer-before-migrating
---

## What happens

This bridge holds USDT that users locked and releases it when six of its eight guardians sign with ECDSA. Anyone can submit a release. A quantum attacker who derives six keys can release all of it to any address.

## Evidence

- [release](https://etherscan.io/address/0x7af6b17047c1db6cb54347fdea45cf9179075bfa#code) recovers each signature with ecrecover, requires the stored guardian keys and pays the recipient.
- [A signed release](https://etherscan.io/tx/0xc112ff25f346b5225c6424fd6ffff0da900f4b908f4b471b526f298fa056290d) went through in October 2026.

## Reviewer notes

### Mechanism

release (RandBridgeBase.sol 280-338) has no caller check; _verify (392-403) picks the attestation's guardian set and Attestation.verifySignatures (188-212) needs n*2/3+1 signatures, each recovered with ecrecover and equal to keys[index]. It pays the recipient and the submitter out of custody. submitGuardianSetUpgrade installs a new set on the same signatures. No proxy; the admin only pauses, sets fees and takes accrued fees. Rated MEDIUM (exposure rubric, step 3): a new contract, which the guardians can release the funds to.

### Checks

- eth_getCode at block 26,700,000: 12,276 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,700,000: 0xe49bd2571a549e8797be649229f62891fe300d0e
- Sourcify for 0x7af6b17047c1db6cb54347fdea45cf9179075bfa: verified, name EthereumRandBridge
- value at block 26,700,000: 0.00 ETH + 1 priced token = $2
- Ruled out: the admin taking custody: withdrawFees stops at the accrued fees.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
