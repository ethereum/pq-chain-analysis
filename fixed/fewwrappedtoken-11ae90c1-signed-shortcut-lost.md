---
id: fewwrappedtoken-11ae90c1-signed-shortcut-lost
format: 2
title: fwINST holders whose accounts take real code lose permit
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
  address: '0x11ae90c143c310c891172c36a79742d0825a0257'
  name: FewWrappedToken
  code: verified
  code_url: https://etherscan.io/address/0x11ae90c143c310c891172c36a79742d0825a0257#code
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
  bytecode: '0x11ae90c143c310c891172c36a79742d0825a0257'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x11ae90c143c310c891172c36a79742d0825a0257'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x11ae90c143c310c891172c36a79742d0825a0257'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x11ae90c143c310c891172c36a79742d0825a0257'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x11ae90c143c310c891172c36a79742d0825a0257'
  file: contracts/FewWrappedToken.sol
  line: 115
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x11ae90c143c310c891172c36a79742d0825a0257'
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
  source: '0x11ae90c143c310c891172c36a79742d0825a0257'
  file: contracts/FewWrappedToken.sol
  line: 97
  has: function approve(
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0x11ae90c143c310c891172c36a79742d0825a0257'
  file: contracts/FewWrappedToken.sol
  line: 125
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''Few: INVALID_SIGNATURE'');'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: supply
  call: '0x11ae90c143c310c891172c36a79742d0825a0257'
  fn: totalSupply()(uint256)
  is: '165488432987536076723663'
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x11ae90c143c310c891172c36a79742d0825a0257'
  fn: symbol()(string)
  is: fwINST
  says: the token's symbol is fwINST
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover (FewWrappedToken.sol:124-125) with no ERC-1271; direct approve (line 97) remains, matching PQ-19."
  claims: "0bfa3f283a20f9d67538309045ee8b90fe04a5fd894aec77ded1b24e89ad44ff"
related: []
---

## What happens

The fwINST token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x11ae90c143c310c891172c36a79742d0825a0257#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x11ae90c143c310c891172c36a79742d0825a0257#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/FewWrappedToken.sol, line 115) recovers the signer on line 124 and requires it to equal the holder (line 125) before setting the allowance. approve (line 97) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 84 addresses run this code.
- Ruled out: an ERC-1271 path: neither selector is in this deployment's code.
- Ruled out: another recovery function: permit is the only ecrecover in the source.
- Ruled out: an unused copy: the supply moved between blocks 25,800,000, 26,000,000 and 26,438,999, so it is in use here; its name and symbol (Few Wrapped Instadapp, fwINST) differ from the parent's fwSOL.
- Ruled out: a proxy: not a proxy, no upgrade path read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
