---
id: fewwrappedtoken-e1850dd2-signed-shortcut-lost
format: 2
title: fwCOW holders whose accounts take real code lose permit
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
  address: '0xe1850dd20349cdac18c597d80130e837b6de0d1d'
  name: FewWrappedToken
  code: verified
  code_url: https://etherscan.io/address/0xe1850dd20349cdac18c597d80130e837b6de0d1d#code
  copies: 84
  family: c4951830efa7c69e363474d0cb69227b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xe1850dd20349cdac18c597d80130e837b6de0d1d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe1850dd20349cdac18c597d80130e837b6de0d1d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xe1850dd20349cdac18c597d80130e837b6de0d1d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xe1850dd20349cdac18c597d80130e837b6de0d1d'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xe1850dd20349cdac18c597d80130e837b6de0d1d'
  file: contracts/FewWrappedToken.sol
  line: 115
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0xe1850dd20349cdac18c597d80130e837b6de0d1d'
  file: contracts/FewWrappedToken.sol
  line: 124
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xe1850dd20349cdac18c597d80130e837b6de0d1d'
  file: contracts/FewWrappedToken.sol
  line: 97
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: match
  source: '0xe1850dd20349cdac18c597d80130e837b6de0d1d'
  file: contracts/FewWrappedToken.sol
  line: 125
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''Few: INVALID_SIGNATURE'');'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: supply
  call: '0xe1850dd20349cdac18c597d80130e837b6de0d1d'
  fn: totalSupply()(uint256)
  is: '14656965834664793501828041'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0xe1850dd20349cdac18c597d80130e837b6de0d1d'
  fn: symbol()(string)
  is: fwCOW
  says: the token's symbol is fwCOW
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner (FewWrappedToken.sol:124-125), no ERC-1271; direct approve at line 97 remains, matching PQ-19."
  claims: "716e077ee202eb0431da461e5236e82349604fb044cb1e68c95c594e7664a8c5"
related: []
---

## What happens

The fwCOW token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xe1850dd20349cdac18c597d80130e837b6de0d1d#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xe1850dd20349cdac18c597d80130e837b6de0d1d#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/FewWrappedToken.sol, line 115) builds its digest and recovers the signer on line 124; the recovered address must equal the holder (line 125) before the allowance is set. approve (line 97) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 84 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code, and permit has no such branch.
- Ruled out: an unused copy: totalSupply() here is 14,656,965,834,664,793,501,828,041 base units at the block. This is a different token from the parent card's (fwCOW, not fwSOL), so supply and holders are this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
