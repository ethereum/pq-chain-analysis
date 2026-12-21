---
id: pool-1ce66c52-signed-shortcut-lost
format: 2
title: Wootrade Network-LP holders whose accounts take real code lose permit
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
  address: '0x1ce66c52c36757daf6551edc04800a0ec9983a09'
  name: Pool
  code: verified
  code_url: https://etherscan.io/address/0x1ce66c52c36757daf6551edc04800a0ec9983a09#code
  copies: 13
  family: 11a7e6bbe8681cac6a0afa602401cfbd
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x1ce66c52c36757daf6551edc04800a0ec9983a09'
  fn: name()(string)
  is: Wootrade Network-LP
  says: this token is named Wootrade Network-LP
  for:
  - what
- id: supply
  call: '0x1ce66c52c36757daf6551edc04800a0ec9983a09'
  fn: totalSupply()(uint256)
  is: '704816654964950715997533'
  says: 'the token has a supply here: it is in use'
  for:
  - notes
- id: no-1271
  bytecode: '0x1ce66c52c36757daf6551edc04800a0ec9983a09'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1ce66c52c36757daf6551edc04800a0ec9983a09'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x1ce66c52c36757daf6551edc04800a0ec9983a09'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x1ce66c52c36757daf6551edc04800a0ec9983a09'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x1ce66c52c36757daf6551edc04800a0ec9983a09'
  file: contracts/LPTokenERC20.sol
  line: 113
  has: permit
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x1ce66c52c36757daf6551edc04800a0ec9983a09'
  file: contracts/LPTokenERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x1ce66c52c36757daf6551edc04800a0ec9983a09'
  file: contracts/LPTokenERC20.sol
  line: 131
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, "Bridge: INVALID_SIGNATURE");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x1ce66c52c36757daf6551edc04800a0ec9983a09'
  file: contracts/LPTokenERC20.sol
  line: 81
  has: function approve(address spender, uint256 value) external returns (bool) {
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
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
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner (LPTokenERC20.sol:130-131), no ERC-1271 selector, direct approve at line 81; fits PQ-19, no other card for this address."
  claims: "0e2018160c2c086b2ae974e78dc39aa36b286764d2d30d6ffe42ec75d79b6dd8"
related: []
---

## What happens

The Wootrade Network-LP token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1ce66c52c36757daf6551edc04800a0ec9983a09#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x1ce66c52c36757daf6551edc04800a0ec9983a09#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/LPTokenERC20.sol, line 113) builds its digest and recovers the signer on line 130; the recovered address must equal the holder (line 131) before the allowance is set. approve (line 81) sets the caller's own allowance. Neither isValidSignature selector is in the code, so a holder with real code is never asked. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code and permit has no such branch.
- Ruled out: an unused copy: totalSupply() at this address is 704,816,654,964,950,715,997,533 base units at the block.
- Ruled out: this address's code hash differs from the parent card's address; the source lines checked here are this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
