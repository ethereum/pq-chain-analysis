---
id: strsrp1votes-08cd1a59-signed-shortcut-lost
format: 2
title: Staked RSR holders whose accounts take real code lose delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: Only signed vote delegation stops for holders whose accounts take real code; delegate() still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x08cd1a59c44b79ebd0dbdaaacdf6043bf0ada122'
  name: StRSRP1Votes
  code: verified
  code_url: https://etherscan.io/address/0xe433673648c94fec0706e5ac95d4f4097f58b5fb#code
  proxy_of: '0xe433673648c94fec0706e5ac95d4f4097f58b5fb'
  copies: 21
  family: f0bc7d7e09ff69e815061ef3284adc0e
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell stakers whose accounts take real code to call delegate() directly; delegateBySig accepts only ECDSA
  signatures.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe433673648c94fec0706e5ac95d4f4097f58b5fb'
  file: contracts/p1/StRSRVotes.sol
  line: 175
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: applies
  source: '0xe433673648c94fec0706e5ac95d4f4097f58b5fb'
  file: contracts/p1/StRSRVotes.sol
  lines:
  - 181
  - 182
  has: _delegate(signer, delegatee);
  says: the recovered address is the delegator whose votes move, checked only against its own delegation nonce
  for:
  - evidence-1
  - what
- id: direct
  source: '0xe433673648c94fec0706e5ac95d4f4097f58b5fb'
  file: contracts/p1/StRSRVotes.sol
  lines:
  - 162
  - 164
  has: _delegate(_msgSender(), delegatee);
  says: delegate() performs the same delegation for the caller without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-guard
  source: '0xe433673648c94fec0706e5ac95d4f4097f58b5fb'
  file: contracts/p1/StRSRVotes.sol
  lines:
  - 166
  - 173
  has: ) public {
  says: delegateBySig carries no pause or freeze modifier
  for:
  - what
- id: stake
  source: '0xe433673648c94fec0706e5ac95d4f4097f58b5fb'
  file: contracts/p1/StRSR.sol
  lines:
  - 233
  - 237
  has: safeTransferFrom(caller, address(this), rsrAmount)
  says: stakes are the stakers' own RSR, credited to the caller
  for:
  - whose
- id: in-use
  call: '0x08cd1a59c44b79ebd0dbdaaacdf6043bf0ada122'
  fn: totalSupply()(uint256)
  is: '4316960700811459753168'
  says: the proxy has stakers at the block
  for:
  - what
- id: init
  call: '0x08cd1a59c44b79ebd0dbdaaacdf6043bf0ada122'
  fn: main()(address)
  is: '0x0c909cbeefd2eea9c78584b76de6800c426f795d'
  says: the proxy is initialized and registered with its Main
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-08cd1a59, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Reserve Protocol StRSRP1Votes proxy (verified implementation): delegateBySig recovers the signer
    with ECDSA only, and delegate() does the same act directly. A holder whose account takes real code loses only
    signed delegation: PQ-19, INFORMATIONAL (was LOW). Live at the block: only expiry and nonce guard it; main()
    is set and about 4,317 stRSR are in supply. The old note''s permit claim was wrong: permit asks an owner with
    code through ERC-1271 first, so it is ruled out. Refuter agreed, no objection; no correction.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (StRSRVotes.sol:166-183) recovers with ECDSAUpgradeable and calls _delegate(signer); delegate() (162-164) does the same for the caller; no pause guard, proxy initialized: live"
  claims: "0d194b138a3c94fa6daaa39e6982aab2862f521ea64c4e777134e4f1735333df"
related: []
---

## What happens

This staked RSR token lets a holder delegate its votes by an ECDSA signature (delegateBySig) or by calling delegate() itself. A holder whose account takes real code loses the signed path and keeps the direct call; an EIP-7702 delegation keeps working. Nothing pauses the signed path.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xe433673648c94fec0706e5ac95d4f4097f58b5fb#code) recovers the signer with ECDSA and delegates that signer's votes; delegate() does the same for the caller.

## Reviewer notes

### Mechanism

The proxy runs StRSRP1Votes. delegateBySig (StRSRVotes.sol 166-183) checks the expiry (174), recovers the signer with ECDSAUpgradeable.recover over the EIP-712 Delegation hash (175-180), consumes that signer's delegation nonce (181) and calls _delegate(signer, delegatee) (182). _delegate (220-228) moves the delegator's voting power; it has no pause or freeze modifier, and delegateBySig has none either. There is no ERC-1271 or code-size branch on this path. delegate(delegatee) (162-164) calls _delegate(_msgSender(), delegatee), the same act without a signature; stakeAndDelegate (187-199) also delegates for the caller. The signed path is live at the block: its only guards are the per-signature expiry and the signer's own nonce. The proxy is initialized (main() is set) and has a stake supply.

### Checks

- Header facts: this address alone, at block 26,438,999; 21 addresses run this code.
- Ruled out: permit: PermitLib.requireSignature (Permit.sol 17-22) asks an owner with code through ERC-1271 isValidSignature first, so permit stays open for a holder whose new code answers ERC-1271; only delegateBySig is lost.
- Ruled out: a pause, freeze, cap or window on delegateBySig: none in StRSRVotes.sol 166-183 or _delegate 220-228.
- Ruled out: unused implementation: this address is the proxy, initialized (main() returns 0x0c909cbeefd2eea9c78584b76de6800c426f795d) with a total supply of 4,316.96 stRSR at the block.
- Ruled out: a breakage with nobody migrating: recovery goes through the library with all gas forwarded, and the dossier lists no replay of this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
