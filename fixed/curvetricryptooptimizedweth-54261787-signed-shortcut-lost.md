---
id: curvetricryptooptimizedweth-54261787-signed-shortcut-lost
format: 2
title: crvUSDCWETHINV holders whose accounts take real code lose permit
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
  address: '0x5426178799ee0a0181a89b4f57efddfab49941ec'
  name: CurveTricryptoOptimizedWETH
  code: verified
  code_url: https://etherscan.io/address/0x5426178799ee0a0181a89b4f57efddfab49941ec#code
  copies: 128
  family: 46920cb9d0cfac0ff3f44d8e967a945c
  upgradeable: 'no'
value:
  usd: 15095
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x5426178799ee0a0181a89b4f57efddfab49941ec'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5426178799ee0a0181a89b4f57efddfab49941ec'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x5426178799ee0a0181a89b4f57efddfab49941ec'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x5426178799ee0a0181a89b4f57efddfab49941ec'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x5426178799ee0a0181a89b4f57efddfab49941ec'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1540
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x5426178799ee0a0181a89b4f57efddfab49941ec'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1580
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x5426178799ee0a0181a89b4f57efddfab49941ec'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1478
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0x5426178799ee0a0181a89b4f57efddfab49941ec'
  fn: totalSupply()(uint256)
  is: '264441889878915049844'
  says: the token has a supply at this address
  for:
  - what
- id: supply-25m
  call: '0x5426178799ee0a0181a89b4f57efddfab49941ec'
  fn: totalSupply()(uint256)
  at: 25000000
  is: '263159944536356888653'
  says: 'the supply was different at block 25,000,000, so it moved: the token is in use'
  for:
  - what
- id: symbol
  call: '0x5426178799ee0a0181a89b4f57efddfab49941ec'
  fn: symbol()(string)
  is: crvUSDCWETHINV
  says: the token's symbol is crvUSDCWETHINV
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover == _owner (CurveTricryptoOptimizedWETH.vy:1580) with no ERC-1271; direct approve (line 1478) remains; token in use, matching PQ-19."
  claims: "a9f62276c50b691401db896b5ff5c28c53d7e299773cec8b711381c112261c8d"
related: []
---

## What happens

The crvUSDCWETHINV token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x5426178799ee0a0181a89b4f57efddfab49941ec#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x5426178799ee0a0181a89b4f57efddfab49941ec#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (CurveTricryptoOptimizedWETH.vy, line 1540) builds its digest and recovers the signer on line 1580; the recovered address must equal the holder before the allowance is set. approve (line 1478) sets the caller's own allowance. Neither isValidSignature selector is in the deployed code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 128 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the deployed code.
- Ruled out: an unused copy: totalSupply() differs between blocks 25,000,000, 26,000,000 and 26,438,999, so the token is in use here.
- Ruled out: this deployment differs from its parent: its name() is TricryptoINV and its symbol crvUSDCWETHINV, not crvUSDTWBTCWETH; the code is the same product line, not the same pool.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
