---
id: balancergovernancetoken-ba100000-signed-shortcut-lost
format: 2
title: BAL holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Permit stops working only for a holder who moves to real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba100000625a3754423978a60c9317c58a424e3d'
  name: BalancerGovernanceToken
  project: balancer
  code: verified
  code_url: https://etherscan.io/address/0xba100000625a3754423978a60c9317c58a424e3d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 6756
  whose: users
  basis: held
activity:
  txs_90d: 17144
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve keeps working.
evidence_level: source
checks:
- id: name
  call: '0xba100000625a3754423978a60c9317c58a424e3d'
  fn: name()(string)
  is: Balancer
  says: the token's name on chain is Balancer
  for:
  - project
  - what
- id: symbol
  call: '0xba100000625a3754423978a60c9317c58a424e3d'
  fn: symbol()(string)
  is: BAL
  says: the token's symbol is BAL
  for:
  - what
- id: supply
  call: '0xba100000625a3754423978a60c9317c58a424e3d'
  fn: totalSupply()(uint256)
  is: '72374262130893116817733199'
  says: '72,374,262.13 BAL are outstanding at the block: the token is in use'
  for:
  - what
  - whose
- id: permit-match
  source: '0xba100000625a3754423978a60c9317c58a424e3d'
  file: BalancerGovernanceToken.sol
  line: 1444
  has: require(owner == _recover(digest, v, r, s), "ERR_INVALID_SIG");
  says: permit requires the recovered signer to be the owner named
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xba100000625a3754423978a60c9317c58a424e3d'
  file: BalancerGovernanceToken.sol
  line: 1445
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance
  for:
  - evidence-1
  - what
  - whose
- id: recover
  source: '0xba100000625a3754423978a60c9317c58a424e3d'
  file: BalancerGovernanceToken.sol
  lines:
  - 1467
  - 1468
  has: address signer = ecrecover(hash, v, r, s);
  says: _recover uses plain ecrecover and reverts on a zero result
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0xba100000625a3754423978a60c9317c58a424e3d'
  file: BalancerGovernanceToken.sol
  lines:
  - 1034
  - 1035
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xba100000625a3754423978a60c9317c58a424e3d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xba100000625a3754423978a60c9317c58a424e3d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: full-gas
  bytecode: '0xba100000625a3754423978a60c9317c58a424e3d'
  has: 6020604051602081039080840390855afa15
  says: the precompile is called with no fixed gas amount (GAS, STATICCALL)
  for:
  - notes
- id: r-8151
  replay: '0xf842f497f987639d0b0a009b72f10540b6a09460e7b5df2ba03b70f8685fb677'
  run: eip8151
  ok: true
  says: the study's signer replay succeeds under EIP-8151 alone
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ba100000, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BalancerGovernanceToken BAL (not upgradeable): permit recovers by plain ecrecover against the
    named owner (no ERC-1271) beside approve and increaseAllowance; 72,374,262.13 BAL. Replay reverts only with
    signer code. LOW -> INFORMATIONAL PQ-19, liveness, users. Refuter agreed with no objection.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team balancer rests on `name`: Balancer"
  claims: "0cf059836143862faf447a9d10769e92a4ec779d0b78c9809972a12c21c08475"
related: []
---

## What happens

The Balancer token lets holders of its 72,374,262.13 BAL approve a spender by ECDSA signature (permit) or by a direct approve call. A holder whose account takes real code can no longer use permit; approve still works, and so does an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0xba100000625a3754423978a60c9317c58a424e3d#code) recovers the signer with ECDSA and requires it to equal the owner named; the code never asks the owner's account.
- [approve](https://etherscan.io/address/0xba100000625a3754423978a60c9317c58a424e3d#code) sets the caller's own allowance and takes no signature.

## Reviewer notes

### Mechanism

permit (BalancerGovernanceToken.sol lines 1435-1446) builds the EIP-712 Permit digest with the owner's nonce, requires owner == _recover(digest, v, r, s) (line 1444) and sets the owner's allowance (line 1445). _recover (lines 1448-1471) checks s and v, calls plain ecrecover (line 1467) and reverts on a zero result (line 1468). approve (lines 1034-1037) sets the caller's own allowance with no signature, so a holder with real code keeps the same act by a direct call. Under EIP-8151 the recovery returns nothing for an account with real code, so permit reverts for it; an EIP-7702 delegation still recovers. The contract is not upgradeable and has no pause.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit has no such branch.
- Ruled out: another signed function: the source calls ecrecover only in _recover (line 1467), used only by permit.
- Ruled out: a fixed gas amount on the recovery: the bytecode calls the precompile through Solidity's plain ecrecover sequence (GAS, STATICCALL), with no fixed gas amount.
- Ruled out: signature checked again later: a permit sets an allowance in the same call; nobody relies on it afterwards.
- Ruled out: the study's signer replay 0xf842f497f987639d0b0a009b72f10540b6a09460e7b5df2ba03b70f8685fb677 is a router transaction (selector 0xa5000000) that succeeds under EIP-8151 alone; its failure with test code at the signer is not cited, since other steps of that transaction may check the same signer.
- Ruled out: the held value as the exposure: the tool's figure is what the token address itself holds; the holders' balances make up the BAL supply, and nothing of theirs is locked since approve stays open.
- Ruled out: the old filing: the format-1 card balancergovernancetoken-ba100000-signed-shortcut-lost rated this LOW; a holder that must move its own account to real code first is a migration notice, so it is INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
