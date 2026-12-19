---
id: poolv3-4d56c9cb-signed-shortcut-lost
format: 2
title: dGHOV3 holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d56c9cba373ad39df69eb18f076b7348000ae09'
  name: PoolV3
  code: verified
  code_url: https://etherscan.io/address/0x4d56c9cba373ad39df69eb18f076b7348000ae09#code
  copies: 10
  family: f7c36a9c8160e913f0f3a0a37a635be2
  upgradeable: 'no'
value:
  usd: 4934
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x4d56c9cba373ad39df69eb18f076b7348000ae09'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4d56c9cba373ad39df69eb18f076b7348000ae09'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x4d56c9cba373ad39df69eb18f076b7348000ae09'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x4d56c9cba373ad39df69eb18f076b7348000ae09'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x4d56c9cba373ad39df69eb18f076b7348000ae09'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 49
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x4d56c9cba373ad39df69eb18f076b7348000ae09'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x4d56c9cba373ad39df69eb18f076b7348000ae09'
  file: node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  line: 136
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0x4d56c9cba373ad39df69eb18f076b7348000ae09'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x4d56c9cba373ad39df69eb18f076b7348000ae09'
  fn: totalSupply()(uint256)
  is: 4247045013920102893072
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x4d56c9cba373ad39df69eb18f076b7348000ae09'
  fn: symbol()(string)
  is: dGHOV3
  says: the token's symbol is dGHOV3
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20Permit.sol:64-65 recovers via ECDSA and requires signer==owner, no ERC-1271; ERC20.sol:136 approve is unrestricted; token in use (supply, symbol checks)."
  claims: "7e1602caf0bb5a66e7e5dc679031377c96294ecab15b099a741f31459608381f"
related: []
---

## What happens

The dGHOV3 token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x4d56c9cba373ad39df69eb18f076b7348000ae09#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x4d56c9cba373ad39df69eb18f076b7348000ae09#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, line 49) builds its digest and recovers the signer on line 64; the recovered address must equal the holder (line 65) before the allowance is set. approve (ERC20.sol, line 136) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: an unused copy: totalSupply() is 4.247e21 base units at the block, and the name is GHO v3, not the parent's dDOLAV3.
- Ruled out: another signed function: the source recovers a signature only in permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
