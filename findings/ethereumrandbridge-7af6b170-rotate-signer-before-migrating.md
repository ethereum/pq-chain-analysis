---
id: ethereumrandbridge-7af6b170-rotate-signer-before-migrating
format: 2
title: Rand bridge stops releasing tokens if its guardians move to real code
status: confirmed
severity: CRITICAL
justification: If guardians move to real code, users' locked tokens stay locked; only the guardians' own quorum rotates the set.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7af6b17047c1db6cb54347fdea45cf9179075bfa'
  name: EthereumRandBridge
  code: verified
  code_url: https://etherscan.io/address/0x7af6b17047c1db6cb54347fdea45cf9179075bfa#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe49bd2571a549e8797be649229f62891fe300d0e'
value:
  usd: 2
  whose: mixed
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Rotate any guardian key with submitGuardianSetUpgrade before that guardian moves its account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7af6b17047c1db6cb54347fdea45cf9179075bfa'
  file: src/lib/Attestation.sol
  lines:
  - 208
  - 210
  has: if (recovered != keys[sig.index]) revert WrongGuardian(sig.index);
  says: each signature is recovered with ecrecover and must equal the stored guardian key at its index
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x7af6b17047c1db6cb54347fdea45cf9179075bfa'
  file: src/lib/Attestation.sol
  lines:
  - 172
  - 202
  has: if (sigs.length < need) revert NoQuorum(sigs.length, need);
  says: an attestation needs at least two thirds of the set's keys plus one signatures
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x7af6b17047c1db6cb54347fdea45cf9179075bfa'
  file: src/RandBridgeBase.sol
  line: 401
  has: Attestation.verifySignatures(p.digest, p.signatures, set.keys);
  says: _verify checks the signatures against the stored guardian set's keys
  for:
  - what
- id: release
  source: '0x7af6b17047c1db6cb54347fdea45cf9179075bfa'
  file: src/RandBridgeBase.sol
  lines:
  - 277
  - 284
  has: Anyone may submit; the submitter collects the
  says: release has no caller check, takes an attestation and verifies it before paying out
  for:
  - what
- id: rotate
  source: '0x7af6b17047c1db6cb54347fdea45cf9179075bfa'
  file: src/RandBridgeBase.sol
  lines:
  - 415
  - 436
  has: _guardianSets[g.newIndex].keys = g.keys;
  says: submitGuardianSetUpgrade installs a new guardian set after verifying the attestation's signatures
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-current
  source: '0x7af6b17047c1db6cb54347fdea45cf9179075bfa'
  file: src/RandBridgeBase.sol
  line: 423
  has: if (p.guardianSetIndex != currentGuardianSetIndex) revert GuardianSetExpired();
  says: a rotation must be signed by the current guardian set
  for:
  - action
  - evidence-2
  - what
- id: custody-src
  source: '0x7af6b17047c1db6cb54347fdea45cf9179075bfa'
  file: src/RandBridgeBase.sol
  lines:
  - 229
  - 230
  has: custody[token] += locked;
  says: lock pulls the user's tokens into custody
  for:
  - whose
- id: fees-src
  source: '0x7af6b17047c1db6cb54347fdea45cf9179075bfa'
  file: src/RandBridgeBase.sol
  lines:
  - 536
  - 538
  has: if (amount > accruedFees[token]) revert InsufficientFees();
  says: the admin withdraws accrued protocol fees, up to accruedFees
  for:
  - whose
- id: index
  call: '0x7af6b17047c1db6cb54347fdea45cf9179075bfa'
  fn: currentGuardianSetIndex()(uint32)
  is: 1
  says: the current guardian set is index 1
  for:
  - what
- id: set1
  call: '0x7af6b17047c1db6cb54347fdea45cf9179075bfa'
  fn: guardianSet(uint32)((address[],uint256))
  args:
  - 1
  is:
  - - '0x29851d77b4b5b095cd10f85ad76ee917dcf0f0ac'
    - '0xba56d1cec76b461b7aeb04a559350962070b5f7f'
    - '0xc0a9fc250cfe2ae8ebfb6704777e6be4fbe3e374'
    - '0x6f7196e8448415f667b32cf162e8689f98e6a987'
    - '0x4dc932582668dbfeb24c03b22701f7e93ad53320'
    - '0x6d63947627cac07bb863d36e015a714099a57359'
    - '0x849f4e9e2420e115fa6e6715f53279af0a679c39'
    - '0x98fffdec75284d77433404c1c0fc9f90abb58a9c'
  - 0
  says: guardian set 1 holds eight keys and has not expired
  for:
  - what
- id: paused
  call: '0x7af6b17047c1db6cb54347fdea45cf9179075bfa'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - what
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7af6b17047c1db6cb54347fdea45cf9179075bfa'
  is: 2052999
  says: the bridge holds 2.052999 USDT
  for:
  - whose
- id: usdt-custody
  call: '0x7af6b17047c1db6cb54347fdea45cf9179075bfa'
  fn: custody(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 2021999
  says: 2.021999 USDT of it is custody that backs users' bridged notes
  for:
  - whose
- id: usdt-fees
  call: '0x7af6b17047c1db6cb54347fdea45cf9179075bfa'
  fn: accruedFees(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 31000
  says: 0.031 USDT of it is the operator's accrued fees
  for:
  - whose
- id: admin-eoa
  code: '0xe49bd2571a549e8797be649229f62891fe300d0e'
  is: empty
  says: the admin account has no code
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342, Claude
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7af6b170, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-206, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Rand bridge; re-labelled from an upgrade-only signer to a set that only its own signatures replace,
    PQ-17, INFORMATIONAL, funds-locked, unfixed: third-party (#4627). Anyone submits the guardians'' signatures
    and the users waiting on a release lose; three migrated guardians out of eight stop releases and rotations alike.
    It holds 2.05 USDT. The refuter agreed; no correction.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: release has no caller check and needs 6 of 8 ecrecover matches (Attestation 188-212); a new set installs only through _verify by the current set (415-439); no upgrade."
  claims: "0d4b38aa959ada2e39291cdf4ada249122c5aad598af1886edbd54d2157aab21"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks and the header facts re-ran ok, no other card covers it; a quorum that needs no single key replaces keys (submitGuardianSetUpgrade), so HIGH by R4 (the lead's reading, 2026-12-25)."
  claims: "744b6f275d3073af10c79c64e6de026d784a983dfbe22e172290b78c492c3561"
- who: "skylenet:T-01a2ad80-33b5-737f-96df-24a706b43c64, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks and header facts re-ran ok: ecrecover-only six-of-eight guardian quorum, submitGuardianSetUpgrade needs the current set, no upgrade path; no other card covers it."
  claims: "744b6f275d3073af10c79c64e6de026d784a983dfbe22e172290b78c492c3561"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks and the header facts re-ran ok at the card's block (ref checks are written records). Only the signers' own signatures replace the set (submitGuardianSetUpgrade); the checks show no owner, admin, upgrade or trusting contract that can change the verification without them. By the owner's answer of 2026-12-25 the signers' own vote is no update by a live admin or owner, so the CRITICAL row applies: no update path, and people who did nothing lose funds or have them locked for good."
  claims: "3b06c29e737236ce75253b6adaafab130c17d3ceb76974cb74fd10d637d47faf"
related: []
---

## What happens

Anyone may submit a release; it pays out locked tokens when 6 of the 8 guardians sign it with ECDSA. A guardian whose account takes real code stops counting, and new keys need the current set's quorum. Users waiting on a release cannot make a guardian vouch.

## Evidence

- [verifySignatures](https://sourcify.dev/server/repo-ui/1/0x7af6b17047c1db6cb54347fdea45cf9179075bfa) recovers each guardian signature with ecrecover and needs two thirds of the set plus one.
- [submitGuardianSetUpgrade](https://sourcify.dev/server/repo-ui/1/0x7af6b17047c1db6cb54347fdea45cf9179075bfa) installs new guardian keys only when the current set signs the change.

## Reviewer notes

### Mechanism

release (RandBridgeBase.sol 280-338) has no caller check; it calls _verify (392-403), which takes the guardian set named by the attestation (the current one, or a superseded one within its grace) and calls Attestation.verifySignatures (Attestation.sol 188-212). That needs at least n*2/3+1 signatures with increasing indices, recovers each with ecrecover and requires it to equal keys[index]; a mismatch reverts. On success release pays the recipient and the submitter out of custody. At the block the current set is index 1 with 8 keys (quorum 6), set 0 expired, the bridge is not paused and USDT is enabled. submitGuardianSetUpgrade (415-439) installs a new set only through _verify, only when signed by the current set, and only from the governance emitter. The contract has no upgrade path (not a proxy, no delegatecall). If three or more guardians move to real code before a rotation, the remaining five cannot reach six, so neither releases nor a rotation pass, and custody stays. The admin (an account without code) can pause, set tokens and fees, and withdraw accrued fees, which withdrawFees bounds by accruedFees.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for guardians with code: verifySignatures compares the ecrecover result with the stored key and has no other branch (Attestation.sol 204-211).
- Ruled out: an admin sweep of custody: withdrawFees reverts above accruedFees (RandBridgeBase.sol 538); no other admin function moves tokens.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas.
- Ruled out: a guardian with code today: all eight keys of set 1 have no code at the block.
- Ruled out: an upgrade: the address is not a proxy and has no delegatecall (tool facts); the source says it cannot be upgraded.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading, 2026-12-25), not CRITICAL: a quorum that needs no single key replaces keys (submitGuardianSetUpgrade).
- 2026-12-26: HIGH to CRITICAL by the owner's answer of 2026-12-25: the signers' own key change is no update by a live admin or owner (R4).
