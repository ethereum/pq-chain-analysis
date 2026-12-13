---
id: toonstakingtoken-65001d6d-signed-shortcut-lost
format: 2
title: xTOON holders whose accounts take real code lose signed vote delegation
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed path; a direct delegate call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65001d6d1b5422cca67522c72ad84ac8a3b83008'
  name: ToonStakingToken
  code: verified
  code_url: https://etherscan.io/address/0x65001d6d1b5422cca67522c72ad84ac8a3b83008#code
  copies: 3
  family: 695648d99daeb7c603dce8ea1f413d35
  upgradeable: 'no'
  admin: '0x47ce0e73c459854949cc15cf0be712428fe236f0'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell xTOON holders to call delegate directly once their accounts take real code; signed delegation stops
  for them.
evidence_level: source
checks:
- id: ecdsa
  source: '0x65001d6d1b5422cca67522c72ad84ac8a3b83008'
  file: contracts/token/xTOON.sol
  lines:
  - 942
  - 946
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x65001d6d1b5422cca67522c72ad84ac8a3b83008'
  file: contracts/token/xTOON.sol
  lines:
  - 902
  - 904
  has: return _delegate(msg.sender, delegatee);
  says: delegate() lets the caller delegate its votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: enter
  source: '0x65001d6d1b5422cca67522c72ad84ac8a3b83008'
  file: contracts/token/xTOON.sol
  lines:
  - 734
  - 753
  has: toon.transferFrom(msg.sender, address(this), _amount);
  says: the contract holds TOON that stakers deposit and mints them xTOON for it
  for:
  - whose
- id: supply
  call: '0x65001d6d1b5422cca67522c72ad84ac8a3b83008'
  fn: totalSupply()(uint256)
  is: 0
  says: no xTOON exists at this address at the block
  for:
  - what
- id: toon
  call: '0x65001d6d1b5422cca67522c72ad84ac8a3b83008'
  fn: toon()(address)
  is: '0x4719626eb0e800e87632d5f8755e1b723ba75b25'
  says: the staked token is the TOON token at 0x4719626e…5b25
  for:
  - what
- id: toon-supply
  call: '0x4719626eb0e800e87632d5f8755e1b723ba75b25'
  fn: totalSupply()(uint256)
  is: 0
  says: that TOON token has no supply at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-65001d6d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: xTOON staking token: delegateBySig accepts only an ECDSA signature (no ERC-1271) and delegate()
    stays open by direct call; dormant (xTOON and its staked TOON supply are 0). A holder that takes real code loses
    only the signed delegation: INFORMATIONAL PQ-19 (re-rated from LOW), candidate with whether a copy is the staking
    token in use open. Author and refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ECDSA and delegate() does the same for the caller (ecdsa, direct); supply reads back as the card states"
  claims: "7dc68f1bdc91a61e0e98c2850a3d4c4c99ff0cf6ba18dbac106300d496f594cd"
related: []
---

## What happens

This xTOON staking token lets a holder delegate its votes by an ECDSA signature or by a direct call. A holder whose account takes real code can no longer delegate by signature; an EIP-7702 delegation keeps working. Nobody holds xTOON at this address now, and its TOON token has no supply.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x65001d6d1b5422cca67522c72ad84ac8a3b83008#code) recovers the signer with ECDSA and delegates its votes; delegate() does the same for the caller.

## Reviewer notes

### Mechanism

delegateBySig (xTOON.sol, lines 915-947) builds an EIP-712 digest of (delegatee, nonce, expiry), recovers the signatory with ecrecover (line 942), requires it non-zero, consumes its nonce, checks expiry and calls _delegate(signatory, delegatee). No pause, phase, cap or other guard sits on the path. delegate(address) (lines 902-904) calls _delegate(msg.sender, delegatee) with no signature, so a holder whose account has real code keeps the act by a direct call. Under EIP-8151 ecrecover returns nothing for such an account, so delegateBySig reverts at line 943. At block 26,438,999 totalSupply() is 0, toon() is 0x4719626e…5b25 and that token's totalSupply() is 0, so delegations carry no votes now. The staking admin 0x47ce…36f0 (nonce 11) is also owner() of that TOON token, which has a mint(uint256) selector; its source was not read, so whether TOON can be minted again is not stated on the card.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the source has no isValidSignature and ecrecover appears once (line 942).
- Ruled out: a permit: the token has no permit; approve is the plain ERC-20 one with no override.
- Ruled out: a rated effect: nothing here gives the precompile a fixed gas amount (Solidity ecrecover forwards gas), and no other party holds a signature the contract re-checks later.
- Ruled out: project: the source names the token ToonSwap's staking token (line 696) but no line names the team as author, so project is left empty.
- Ruled out: the live TOON token: a different ToonSwap Token at 0x12605027af4a482be2799dd8f38f095aa093ccc4 has supply 1,274,669.76 TOON and owner 0x882a0f0bce7b703dfe06d142a69f4920eb954465 at the block; this staking contract does not point at it.

### Questions

- The study counts 3 addresses running this code (2 direct copies, 1 by the same deployer), but no list of them is in the dossier and logs are needed to find them. Which are they, and is one of them the staking token in use for the live TOON at 0x12605027af4a482be2799dd8f38f095aa093ccc4? If so, this address is a retired copy and the verdict should become not-affected with that copy named.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
