---
id: permittoken-f34d0ba3-signed-shortcut-lost
format: 2
title: PTT2 holders whose accounts take real code lose permit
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
  address: '0xf34d0ba3b3b1b21a5acdbec1ac441dc8164978ee'
  name: PermitToken
  code: verified
  code_url: https://etherscan.io/address/0xf34d0ba3b3b1b21a5acdbec1ac441dc8164978ee#code
  copies: 2
  family: e69a950e5d62ebc66ff9dd5500248784
  upgradeable: 'no'
  admin: '0xfd5df80fa3450e323433e5c6f2671030909e58ea'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xf34d0ba3b3b1b21a5acdbec1ac441dc8164978ee'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf34d0ba3b3b1b21a5acdbec1ac441dc8164978ee'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0xf34d0ba3b3b1b21a5acdbec1ac441dc8164978ee'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 44
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0xf34d0ba3b3b1b21a5acdbec1ac441dc8164978ee'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xf34d0ba3b3b1b21a5acdbec1ac441dc8164978ee'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  line: 132
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xf34d0ba3b3b1b21a5acdbec1ac441dc8164978ee'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the token has a supply at this address
  for:
  - notes
- id: symbol
  call: '0xf34d0ba3b3b1b21a5acdbec1ac441dc8164978ee'
  fn: symbol()(string)
  is: PTT2
  says: the token's symbol is PTT2
  for:
  - what
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-f34d0ba3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated: PermitToken PTT2, used at its own address: permit (ERC20Permit.sol 44) recovers the
    signer with ECDSA.recover (61) and requires it to be the holder (62); approve (ERC20.sol 132) sets the caller''s
    own allowance, so a holder whose account takes real code loses only permit. No ERC-1271 selector in the runtime
    code, re-read at block 26438999. totalSupply is 1e24 and the symbol PTT2 at this address, re-read at the block.
    INFORMATIONAL PQ-19 notice, not LOW. Draft written by the reader from the verified source; the refuter agreed
    with no objection, and the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OZ ERC20Permit recovers the holder at line 61 and checks it is the owner at 62, approve is the direct twin, no ERC-1271 selector, supply 1e24 at this address"
  claims: "a4d7fbba284da005bd3b53ef83463f074d6305a6ad2f7c92c22a132b550c6791"
related: []
---

## What happens

The PTT2 token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xf34d0ba3b3b1b21a5acdbec1ac441dc8164978ee#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xf34d0ba3b3b1b21a5acdbec1ac441dc8164978ee#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol, line 44) builds its digest and recovers the signer with ECDSA.recover on line 61; the recovered address must equal the owner (lines 61-63) before the allowance is set. approve (lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol, line 132) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code.
- Ruled out: a proxy or unused implementation: the constructor mints the supply at this address, and totalSupply is 1e24 here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
