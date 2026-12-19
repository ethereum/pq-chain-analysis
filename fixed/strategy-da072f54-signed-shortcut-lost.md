---
id: strategy-da072f54-signed-shortcut-lost
format: 2
title: YSETH6MJD holders whose accounts take real code lose permit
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
  address: '0xda072f54cdb9100e62fde31c60fbee555dc43a76'
  name: Strategy
  code: verified
  code_url: https://etherscan.io/address/0xda072f54cdb9100e62fde31c60fbee555dc43a76#code
  copies: 8
  family: 5e3b9f2203e0ca7977631945e7d9f68a
value:
  usd: 24552
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xda072f54cdb9100e62fde31c60fbee555dc43a76'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xda072f54cdb9100e62fde31c60fbee555dc43a76'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xda072f54cdb9100e62fde31c60fbee555dc43a76'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xda072f54cdb9100e62fde31c60fbee555dc43a76'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xda072f54cdb9100e62fde31c60fbee555dc43a76'
  file: '@yield-protocol/utils-v2/src/token/ERC20Permit.sol'
  line: 55
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0xda072f54cdb9100e62fde31c60fbee555dc43a76'
  file: '@yield-protocol/utils-v2/src/token/ERC20Permit.sol'
  line: 77
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xda072f54cdb9100e62fde31c60fbee555dc43a76'
  file: '@yield-protocol/utils-v2/src/token/ERC20Permit.sol'
  line: 79
  has: signer != address(0) && signer == owner,
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xda072f54cdb9100e62fde31c60fbee555dc43a76'
  file: '@yield-protocol/utils-v2/src/token/ERC20.sol'
  lines:
  - 66
  - 72
  has: _setAllowance(msg.sender, spender, wad)
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0xda072f54cdb9100e62fde31c60fbee555dc43a76'
  fn: totalSupply()(uint256)
  is: '13384337739819781853'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0xda072f54cdb9100e62fde31c60fbee555dc43a76'
  fn: symbol()(string)
  is: YSETH6MJD
  says: the token's symbol is YSETH6MJD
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
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires signer == owner (ERC20Permit.sol:77,79), no ERC-1271 in source, direct approve exists, token in use (supply and symbol checks ok)."
  claims: "63ce59c14fdaf8cc0372df5512c1ea73d1b9bb812cbd8c268577034cbaa61b29"
related: []
---

## What happens

The YSETH6MJD token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xda072f54cdb9100e62fde31c60fbee555dc43a76#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xda072f54cdb9100e62fde31c60fbee555dc43a76#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, line 55) builds its digest and recovers the signer on line 77; the recovered address must equal the holder (line 79) before the allowance is set. approve (ERC20.sol) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code and permit has no such branch.
- Ruled out: an unused copy: totalSupply() is nonzero at the block; this deployment's name and symbol differ from the parent card's (YSETH6MMS), so it is a different token of the same code.
- Ruled out: another signed function: only permit recovers a signature in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
