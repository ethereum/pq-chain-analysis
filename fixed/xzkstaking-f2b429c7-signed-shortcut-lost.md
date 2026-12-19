---
id: xzkstaking-f2b429c7-signed-shortcut-lost
format: 2
title: sXZK-180d holders whose accounts take real code lose signed vote delegation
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
  address: '0xf2b429c751a09fe4c5f09d24453175511801270c'
  name: XzkStaking
  code: verified
  code_url: https://etherscan.io/address/0xf2b429c751a09fe4c5f09d24453175511801270c#code
  copies: 16
  family: 5f74f9d9c0d0a058f5b21d97bf950d53
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xf2b429c751a09fe4c5f09d24453175511801270c'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf2b429c751a09fe4c5f09d24453175511801270c'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: bysig-body
  source: '0xf2b429c751a09fe4c5f09d24453175511801270c'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 143
  has: function delegateBySig(
  says: delegateBySig is defined here
  for:
  - what
- id: bysig-recover
  source: '0xf2b429c751a09fe4c5f09d24453175511801270c'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 154
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-acts
  source: '0xf2b429c751a09fe4c5f09d24453175511801270c'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 161
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-1
- id: delegate-body
  source: '0xf2b429c751a09fe4c5f09d24453175511801270c'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 135
  has: function delegate(address delegatee) public virtual {
  says: delegate is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xf2b429c751a09fe4c5f09d24453175511801270c'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000'
  says: the token has a supply at this address
  for:
  - notes
- id: symbol
  call: '0xf2b429c751a09fe4c5f09d24453175511801270c'
  fn: symbol()(string)
  is: sXZK-180d
  says: the token's symbol is sXZK-180d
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
- who: r-f2b429c7, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated: XzkStaking staking token sXZK-180d, used at its own address: delegateBySig (Votes.sol
    143) recovers the signer with ECDSA.recover (154) and delegates that signer''s votes (161); delegate (135) delegates
    the caller''s own votes, so a holder whose account takes real code loses only the signed delegation. No ERC-1271
    selector in the runtime code. totalSupply is 1e21 and the symbol sXZK-180d at this address; not a proxy. The
    15 other addresses running its code keep their own rows or copies. INFORMATIONAL PQ-19 notice, not LOW. Draft
    written by the reader from the verified source; the refuter agreed with no objection, and the card check accepted
    it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers the signer at Votes.sol 154 and delegates its votes at 161; delegate at 135 is the direct twin; no ERC-1271 selector; supply 1e21 at this address"
  claims: "9173b4d5e859dcfe2f4ebaf4c5543bb832344216a40bf9ae22c944dfe7dab1a9"
related: []
---

## What happens

The sXZK-180d staking token lets a holder delegate its votes with a signed delegateBySig or with a direct delegate call. A holder whose account takes real code can no longer use delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xf2b429c751a09fe4c5f09d24453175511801270c#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [delegate](https://etherscan.io/address/0xf2b429c751a09fe4c5f09d24453175511801270c#code) delegates the caller's own votes without a signature.

## Reviewer notes

### Mechanism

delegateBySig (lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol, line 143) recovers the signer with ECDSA.recover on line 154, checks its nonce on line 160 and delegates that signer's votes on line 161. delegate (line 135) delegates the caller's own votes. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code.
- Ruled out: a proxy or unused implementation: not a proxy, the constructor sets the name and symbol, and totalSupply is 1e21 at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
