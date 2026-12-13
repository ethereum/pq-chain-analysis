---
id: strsrp1votes-18ba6e33-signed-shortcut-lost
format: 2
title: Staked RSR holders with real code lose vote delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: Only the signed delegation stops for holders whose accounts take real code; a direct delegate call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18ba6e33ceb80f077deb9260c9111e62f21ae7b8'
  name: StRSRP1Votes
  project: reserve-protocol
  label: 'Reserve: eUSD StRSR Token'
  code: verified
  code_url: https://etherscan.io/address/0x8e594ffb702c48a9ff8ae56faec795d83a69b387#code
  proxy_of: '0x8e594ffb702c48a9ff8ae56faec795d83a69b387'
  copies: 10
  family: 30c4d669d834e38170dbae0ef57cc45b
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 303
impact: liveness
action: Call delegate directly from an account with real code; delegateBySig no longer accepts that account's signatures.
evidence_level: source
checks:
- id: recover
  source: '0x8e594ffb702c48a9ff8ae56faec795d83a69b387'
  file: contracts/p1/StRSRVotes.sol
  lines:
  - 166
  - 190
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA only and delegates that signer's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x8e594ffb702c48a9ff8ae56faec795d83a69b387'
  file: contracts/p1/StRSRVotes.sol
  lines:
  - 162
  - 164
  has: _delegate(_msgSender(), delegatee);
  says: delegate lets the caller delegate its own votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-1271
  source: '0x8e594ffb702c48a9ff8ae56faec795d83a69b387'
  file: contracts/libraries/Permit.sol
  lines:
  - 17
  - 22
  has: if (AddressUpgradeable.isContract(owner)) {
  says: permit asks an owner with code through ERC-1271 instead of ECDSA
  for:
  - what
- id: stake
  source: '0x8e594ffb702c48a9ff8ae56faec795d83a69b387'
  file: contracts/p1/StRSR.sol
  line: 239
  has: safeTransferFrom(caller, address(this), rsrAmount);
  says: staking moves the user's RSR into this contract
  for:
  - whose
- id: rsr-held
  call: '0x320623b8e4ff03373931769a31fc52a4e78b5d70'
  fn: balanceOf(address)(uint256)
  args:
  - '0x18ba6e33ceb80f077deb9260c9111e62f21ae7b8'
  is: '2905348739767257598910439731'
  says: the proxy holds staked RSR at the block
  for:
  - whose
- id: name
  call: '0x18ba6e33ceb80f077deb9260c9111e62f21ae7b8'
  fn: name()(string)
  is: eusdRSR Token
  says: the token at this address is the staked RSR token of eUSD
  for:
  - what
- id: team
  source: '0x8e594ffb702c48a9ff8ae56faec795d83a69b387'
  file: contracts/libraries/Fixed.sol
  line: 7
  has: the Reserve Team <https://reserve.org>
  says: the verified source names the Reserve team as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-18ba6e33, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: eUSD staked RSR (StRSRP1Votes): delegateBySig checks ECDSA only, so a holder whose account takes
    real code loses signed delegation but can still call delegate. Permit is not affected: PermitLib asks owners
    with code through ERC-1271 first; the row''s claim that permit is lost was corrected by the author. INFORMATIONAL
    PQ-19, project reserve-protocol. Refuter agreed.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (StRSRVotes.sol:166-190) is ECDSA-only while delegate (162-164) and stakeAndDelegate act for msg.sender; permit uses ERC-1271 for code owners (Permit.sol:17-22)"
  claims: "f50a787624e11ecf4d81a4143e5906f297cf6f48929837662391487def4519cb"
related: []
---

## What happens

This staked RSR token for eUSD lets a holder delegate its votes by an ECDSA signature or by calling delegate itself. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps working. Permits ask such accounts through ERC-1271.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x8e594ffb702c48a9ff8ae56faec795d83a69b387#code) recovers the signer with ECDSA only; delegate lets the caller delegate directly.

## Reviewer notes

### Mechanism

delegateBySig (StRSRVotes.sol, lines 166-190) checks the expiry, recovers the signer with ECDSAUpgradeable.recover over the EIP-712 delegation hash (line 178), consumes that signer's delegation nonce and calls _delegate(signer, delegatee). There is no ERC-1271 branch, so under EIP-8151 a signer whose account has real code recovers nothing and the call reverts. delegate (lines 162-164) and stakeAndDelegate do the same for msg.sender with no signature. permit (StRSR.sol, line 981) goes through PermitLib.requireSignature, which asks any owner with code through ERC-1271 (Permit.sol, lines 17-22) before any ECDSA recovery, so permit does not change under EIP-8151. The proxy is UUPS; _authorizeUpgrade is onlyMain, Main at 0x7697ae4def3c3cd52493ba3a6f57fc6d8c59108a.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path in delegateBySig: none (lines 166-190); the ERC-1271 branch exists only in permit, which therefore is not affected.
- Ruled out: unused address: the proxy points to the implementation in the EIP-1967 slot, has a non-zero totalSupply and holds staked RSR at the block.
- Ruled out: a rated issue: no fixed gas amount; recovery goes through OpenZeppelin ECDSA with all gas; the dossier lists no replays.
- Ruled out: other copies of this code (9 more addresses) are separate rows; this card speaks of this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
