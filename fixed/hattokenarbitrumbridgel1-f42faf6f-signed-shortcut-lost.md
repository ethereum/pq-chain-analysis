---
id: hattokenarbitrumbridgel1-f42faf6f-signed-shortcut-lost
format: 2
title: HAT holders whose accounts take real code lose permit and signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by moving its account to real code; the direct calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf42faf6f01db30cbc79973ec578821ab645143da'
  name: HATTokenArbitrumBridgeL1
  code: verified
  code_url: https://etherscan.io/address/0xf42faf6f01db30cbc79973ec578821ab645143da#code
  copies: 2
  family: 3184c97c25ede3abcaddd11af6608759
  upgradeable: 'no'
  admin: '0x1885b7c7a3ae1f35ba71c0392c13153a95c4914f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  calls keep working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xf42faf6f01db30cbc79973ec578821ab645143da'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf42faf6f01db30cbc79973ec578821ab645143da'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0xf42faf6f01db30cbc79973ec578821ab645143da'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: permit-recover
  source: '0xf42faf6f01db30cbc79973ec578821ab645143da'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xf42faf6f01db30cbc79973ec578821ab645143da'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must be the holder
  for:
  - evidence-1
- id: bysig-body
  source: '0xf42faf6f01db30cbc79973ec578821ab645143da'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 146
  has: function delegateBySig(
  says: delegateBySig is defined here
  for:
  - what
- id: bysig-recover
  source: '0xf42faf6f01db30cbc79973ec578821ab645143da'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 155
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: bysig-acts
  source: '0xf42faf6f01db30cbc79973ec578821ab645143da'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 162
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-1
- id: approve-body
  source: '0xf42faf6f01db30cbc79973ec578821ab645143da'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 136
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-body
  source: '0xf42faf6f01db30cbc79973ec578821ab645143da'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 139
  has: function delegate(address delegatee) public virtual override {
  says: delegate is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xf42faf6f01db30cbc79973ec578821ab645143da'
  fn: totalSupply()(uint256)
  is: '4001000000000000000000000'
  says: the token has a supply at this address
  for:
  - notes
- id: symbol
  call: '0xf42faf6f01db30cbc79973ec578821ab645143da'
  fn: symbol()(string)
  is: HAT
  says: the token's symbol is HAT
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
- who: r-f42faf6f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated: HAT token (hats.finance), HATTokenArbitrumBridgeL1 used at its own address: permit
    (draft-ERC20Permit.sol 49) recovers the signer with ECDSA.recover (64) and requires it to be the holder (65),
    and delegateBySig (ERC20Votes.sol 146) recovers the signer (155) and delegates that signer''s votes (162); approve
    (ERC20.sol 136) and delegate (ERC20Votes.sol 139) act for the caller, so a holder whose account takes real code
    loses only the two signed paths. No ERC-1271 selector in the runtime code. totalSupply is 4,001,000e18 and the
    symbol HAT at this address; transferable() is true at the block, so the token is live; not a proxy. INFORMATIONAL
    PQ-19 notice, not LOW. Draft written by the reader from the verified source; the refuter agreed with no objection,
    and the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the holder at draft-ERC20Permit.sol 64 and delegateBySig at ERC20Votes.sol 155; approve and delegate are the direct twins, no ERC-1271 selector, supply 4.001e24"
  claims: "1bce37a10f3aa6f4a73b771525fea3498108700b8d40baad69a6a7ecc0c79fd6"
related: []
---

## What happens

The HAT token lets a holder approve a spender with a signed permit or a direct approve call, and delegate its votes with a signed delegateBySig or a direct delegate call. A holder whose account takes real code can no longer use permit or delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xf42faf6f01db30cbc79973ec578821ab645143da#code) recovers the signer with ECDSA and requires it to equal the holder; [delegateBySig](https://etherscan.io/address/0xf42faf6f01db30cbc79973ec578821ab645143da#code) recovers the signer with ECDSA and delegates that signer's votes. The code never asks the signer's account.
- [approve](https://etherscan.io/address/0xf42faf6f01db30cbc79973ec578821ab645143da#code) sets the caller's own allowance, and [delegate](https://etherscan.io/address/0xf42faf6f01db30cbc79973ec578821ab645143da#code) delegates the caller's own votes, both without a signature.

## Reviewer notes

### Mechanism

permit (@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol, line 49) recovers the signer with ECDSA.recover on line 64 and requires it to equal the owner on line 65 before the allowance is set. delegateBySig (@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol, line 146) recovers the signer on line 155 and delegates that signer's votes on line 162. approve (@openzeppelin/contracts/token/ERC20/ERC20.sol, line 136) and delegate (@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol, line 139) act for the caller. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code.
- Ruled out: a proxy or unused implementation: not a proxy, and totalSupply is 4,001,000e18 at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
