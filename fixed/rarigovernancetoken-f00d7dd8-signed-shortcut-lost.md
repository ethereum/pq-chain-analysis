---
id: rarigovernancetoken-f00d7dd8-signed-shortcut-lost
format: 2
title: 'Uninitialized RGT: signed vote delegation stops for accounts with real code'
status: confirmed
severity: INFORMATIONAL
justification: Only the signed way is lost, only on moving to real code; direct delegate works. Never initialized
  here.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf00d7dd883ca85cc39f89d077e563fbcafaf3117'
  name: RariGovernanceToken
  code: verified
  code_url: https://etherscan.io/address/0xf00d7dd883ca85cc39f89d077e563fbcafaf3117#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If this address is initialized, tell holders to delegate directly once their account takes real code.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xf00d7dd883ca85cc39f89d077e563fbcafaf3117'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf00d7dd883ca85cc39f89d077e563fbcafaf3117'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: bysig-body
  source: '0xf00d7dd883ca85cc39f89d077e563fbcafaf3117'
  file: C/Users/david/Dropbox/Rari/v1/rari-governance-contracts/contracts/RariGovernanceToken.sol
  line: 140
  has: function delegateBySig(
  says: delegateBySig is defined here
  for:
  - what
- id: bysig-recover
  source: '0xf00d7dd883ca85cc39f89d077e563fbcafaf3117'
  file: C/Users/david/Dropbox/Rari/v1/rari-governance-contracts/contracts/RariGovernanceToken.sol
  line: 144
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-acts
  source: '0xf00d7dd883ca85cc39f89d077e563fbcafaf3117'
  file: C/Users/david/Dropbox/Rari/v1/rari-governance-contracts/contracts/RariGovernanceToken.sol
  line: 148
  has: return _delegate(signatory, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-1
- id: delegate-body
  source: '0xf00d7dd883ca85cc39f89d077e563fbcafaf3117'
  file: C/Users/david/Dropbox/Rari/v1/rari-governance-contracts/contracts/RariGovernanceToken.sol
  line: 127
  has: function delegate(address delegatee) public {
  says: delegate is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-body
  source: '0xf00d7dd883ca85cc39f89d077e563fbcafaf3117'
  file: C/Users/david/Dropbox/Rari/v1/rari-governance-contracts/contracts/RariGovernanceToken.sol
  line: 23
  has: function initialize(address distributor, address vesting) public initializer {
  says: the token is set up by initialize
  for:
  - evidence-3
- id: init-open
  call: '0xf00d7dd883ca85cc39f89d077e563fbcafaf3117'
  fn: initialize(address,address)()
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x3333333333333333333333333333333333333333'
  from: '0x3333333333333333333333333333333333333333'
  is: ''
  says: 'initialize from a stranger succeeds at the block: never initialized and still open'
  for:
  - evidence-3
  - what
- id: supply
  call: '0xf00d7dd883ca85cc39f89d077e563fbcafaf3117'
  fn: totalSupply()(uint256)
  is: '0'
  says: 'no supply at this address: never initialized'
  for:
  - justification
  - what
- id: symbol
  call: '0xf00d7dd883ca85cc39f89d077e563fbcafaf3117'
  fn: symbol()(string)
  is: ''
  says: 'the symbol was never set: never initialized'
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
- who: r-f00d7dd8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated: RariGovernanceToken (RGT) at this address was never initialized: symbol and name are
    empty, totalSupply is 0, and a simulated initialize(address,address) from a stranger succeeds at block 26438999,
    so it stands alone, uninitialized, and can still be started; the runs table lists no proxy, clone or delegate
    running its code. delegateBySig (RariGovernanceToken.sol 140) recovers the signer with ecrecover (144) and delegates
    that signer''s votes (148); delegate (127) delegates the caller''s own votes, so a holder whose account takes
    real code loses only the signed delegation. No ERC-1271 selector. Dormant INFORMATIONAL PQ-19 notice, not LOW,
    filed like any other address per the rule to file everything found. Draft written by the reader from the verified
    source; the refuter agreed with no objection, and the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers the signer at RariGovernanceToken.sol 144 and delegates its votes at 148; delegate is the direct twin; uninitialized (supply 0) with initialize still open, and no proxy runs it"
  claims: "f47bd62fb36883752aff0aa8a99bb87641085d398292a2aaad009a89b0ba8a20"
related: []
---

## What happens

RGT lets a holder delegate votes with a signed delegateBySig or a direct delegate call. This address is uninitialized: symbol empty, totalSupply 0. A holder whose account takes real code can no longer use delegateBySig; an EIP-7702 delegation keeps working. Anyone can still initialize it: dormant.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xf00d7dd883ca85cc39f89d077e563fbcafaf3117#code) recovers the signer with ecrecover and delegates that signer's votes; the code never asks the signer's account.
- [delegate](https://etherscan.io/address/0xf00d7dd883ca85cc39f89d077e563fbcafaf3117#code) delegates the caller's own votes without a signature.
- [initialize](https://etherscan.io/address/0xf00d7dd883ca85cc39f89d077e563fbcafaf3117#code) is still open at this address: a simulated call from a stranger succeeds at the block.

## Reviewer notes

### Mechanism

delegateBySig (C/Users/david/Dropbox/Rari/v1/rari-governance-contracts/contracts/RariGovernanceToken.sol, line 140) recovers the signer with ecrecover on line 144, requires it to be non-zero (145) and delegates that signer's votes on line 148. delegate (line 127) delegates the caller's own votes (128). Nothing in the code calls the holder's account: neither isValidSignature selector is present. The contract is initializable (initialize, line 23); at this address it was never initialized (name and symbol empty, totalSupply 0) and a simulated initialize from a stranger succeeds, so it stands alone, uninitialized, and can still be started. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code.
- Ruled out: an implementation run by a proxy: the runs table lists no proxy, clone or delegate running this code, and no proxy points here.
- Ruled out: closed for good: initialize succeeds from a stranger at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
