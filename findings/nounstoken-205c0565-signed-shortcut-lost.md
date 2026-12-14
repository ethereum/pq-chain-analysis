---
id: nounstoken-205c0565-signed-shortcut-lost
format: 2
title: Social Noun holders whose accounts take real code lose signed delegation
status: candidate
severity: INFORMATIONAL
justification: Only the signed way to delegate votes stops for real-code accounts; a direct delegate call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x205c05652a3aea80873ebd768ab46cf71d35081d'
  name: NounsToken
  code: verified
  code_url: https://etherscan.io/address/0x205c05652a3aea80873ebd768ab46cf71d35081d#code
  copies: 2
  family: f24a81fd79c30a361cbb31708d699dca
  upgradeable: 'no'
  admin: '0x9ad0e5a3cbd627541bce8b75d899c97fdcbfffe6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to delegate by calling delegate from their own account once it takes real code; signed delegation
  stops for them.
evidence_level: source
checks:
- id: ecdsa
  source: '0x205c05652a3aea80873ebd768ab46cf71d35081d'
  file: contracts/base/ERC721Checkpointable.sol
  lines:
  - 139
  - 143
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x205c05652a3aea80873ebd768ab46cf71d35081d'
  file: contracts/base/ERC721Checkpointable.sol
  lines:
  - 112
  - 115
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets a holder delegate by its own call, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x205c05652a3aea80873ebd768ab46cf71d35081d'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token exists at the block
  for:
  - what
- id: minter-open
  call: '0x205c05652a3aea80873ebd768ab46cf71d35081d'
  fn: isMinterLocked()(bool)
  is: 'false'
  says: the minter is not locked, so the owner can still replace it
  for:
  - what
- id: setminter
  source: '0x205c05652a3aea80873ebd768ab46cf71d35081d'
  file: contracts/NounsToken.sol
  line: 196
  has: function setMinter(address _minter) external override onlyOwner whenMinterNotLocked
  says: the owner sets the minter while it is not locked
  for:
  - what
- id: owner-live
  nonce: '0x9ad0e5a3cbd627541bce8b75d899c97fdcbfffe6'
  min: 1
  says: the owner is an account that has sent transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-205c0565, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card is confirmed but no check backs whose; add one (e.g. ETH balance 0 and totalSupply
    0) or keep it a candidate (the card was edited after this answer)'
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Social Noun delegateBySig is ECDSA-only, direct delegate open; dormant
    (supply 0). The refuter''s one objection (whose unbacked) is resolved: whose left empty with a question, card
    a candidate.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "6d9582e3646a1025e03df92520473a02f06c41f5858c8d4fd39489cd7ff8a6f2"
related: []
---

## What happens

This token lets a holder delegate its votes by an ECDSA signature or by calling delegate itself. A holder whose account takes real code loses only the signed way; an EIP-7702 delegation keeps working. The path is dormant: no token exists at the block, and the owner can still set the minter.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x205c05652a3aea80873ebd768ab46cf71d35081d#code) recovers the signer with ecrecover and delegates its votes; [delegate](https://etherscan.io/address/0x205c05652a3aea80873ebd768ab46cf71d35081d#code) does the same for the caller.

## Reviewer notes

### Mechanism

delegateBySig (ERC721Checkpointable.sol, lines 126-144) builds an EIP-712 digest, recovers the signatory with ecrecover, checks the nonce and expiry and calls _delegate(signatory, delegatee). Under EIP-8151 a signatory whose account has real code recovers nothing, so the require at line 140 reverts. delegate (lines 112-115) calls _delegate(msg.sender, delegatee) with no signature, so the same holder can still delegate by sending the call itself. totalSupply() is 0 at the block, so no votes exist to delegate now; isMinterLocked() is false and setMinter (NounsToken.sol, lines 196-200) is owner-only, owner() is an account with 31 transactions, so minting can resume.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: delegateBySig has none (lines 126-144).
- Ruled out: a fixed gas amount for the recovery: the code calls ecrecover through Solidity, which forwards the gas it needs.
- Ruled out: funds at stake: the address holds no ETH and no token exists (totalSupply 0); the one other copy of this code is not reviewed here.

### Questions

- Whose money is at stake: the address holds no ETH and no token exists at the block (totalSupply 0), so no read shows whether users, the operator or both would hold value here once minting resumes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
