---
id: rubitoken-1456a189-signed-shortcut-lost
format: 2
title: RUBI permit and delegation signatures fail for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a holder moves its own account to real code; approve and delegate by direct call stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1456a1897509bb9a42610d8ff5fe869d2612c181'
  name: RubiToken
  code: verified
  code_url: https://etherscan.io/address/0xe82803a52d951dea19846a4c2eb0e922b8d33886#code
  proxy_of: '0xe82803a52d951dea19846a4c2eb0e922b8d33886'
  copies: 4
  family: a86a7853d54b7008fea80ea8aa4e6f1c
  upgradeable: 'yes'
  admin: '0x4140620cb591c15ef31510c602c40ab8b972d897'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve and delegate by direct call from the account, and stop relying on signed permits, before moving
  a holder account to real code.
evidence_level: source
checks:
- id: permit
  source: '0xe82803a52d951dea19846a4c2eb0e922b8d33886'
  file: contracts/rubi-token/token/RubiToken.sol
  line: 128
  has: require(owner == ecrecover(digest, v, r, s), "INVALID_SIGNATURE");
  says: permit accepts only a signature that recovers the owner's address
  for:
  - evidence-1
  - justification
  - what
- id: delegatebysig
  source: '0xe82803a52d951dea19846a4c2eb0e922b8d33886'
  file: contracts/rubi-token/token/RubiToken.sol
  line: 271
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig delegates for the recovered address
  for:
  - evidence-2
  - what
- id: approve
  source: '0xe82803a52d951dea19846a4c2eb0e922b8d33886'
  file: contracts/rubi-token/open-zeppelin/ERC20.sol
  line: 141
  has: function approve(
  says: a holder can approve by a direct call
  for:
  - action
  - justification
  - what
- id: delegate
  source: '0xe82803a52d951dea19846a4c2eb0e922b8d33886'
  file: contracts/rubi-token/token/base/GovernancePowerDelegationERC20.sol
  line: 48
  has: function delegate(address delegatee) external override {
  says: a holder can delegate by a direct call
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x1456a1897509bb9a42610d8ff5fe869d2612c181'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: the token's supply is 10 billion RUBI
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1456a189, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RubiToken (RUBI, 10 billion supply, 0 calls in 90 days): permit and delegateBySig/delegateByTypeBySig
    recover the holder with ecrecover and have no ERC-1271 path; direct approve and delegate stay open. PQ-19 INFORMATIONAL
    (a migration notice: it breaks only if a holder moves its own account to code), was LOW; fix: approve or delegate
    directly before moving the account. Refuter agreed; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (RubiToken.sol:128) and delegateBySig (:271) accept only ecrecover of the holder; no ERC-1271 or pause guard in source, direct approve/delegate remain, as PQ-19 describes."
  claims: "5c9d0f9ca0295239d49d8d5b34865cc207d5f93b7c15825073ac07b251cf4121"
- who: "skylenet:T-01a264c0-4d6e-76d1-84f9-c207fa419123, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires owner==ecrecover (RubiToken.sol:128), delegateBySig recovers (271); direct approve and delegate exist; supply 10B at 18 decimals"
  claims: "5c9d0f9ca0295239d49d8d5b34865cc207d5f93b7c15825073ac07b251cf4121"
related: []
---

## What happens

The RUBI token accepts a signed permit or a signed delegation only when ECDSA recovers the holder's own address. A holder whose account takes real code can no longer sign these; an EIP-7702 delegation keeps working. Direct approve and delegate still work.

## Evidence

- [permit](https://etherscan.io/address/0xe82803a52d951dea19846a4c2eb0e922b8d33886#code) requires the owner to equal the recovered address.
- [delegateBySig](https://etherscan.io/address/0xe82803a52d951dea19846a4c2eb0e922b8d33886#code) delegates for whoever ecrecover returns.

## Reviewer notes

### Mechanism

permit (RubiToken.sol line 128) requires owner == ecrecover(digest,v,r,s) and then calls _approve. delegateBySig (line 271) and delegateByTypeBySig (line 241) delegate for the recovered signatory. None asks the owner through ERC-1271. Under EIP-8151 ecrecover returns nothing for an account with real code, so these calls revert. approve (ERC20.sol line 141) and delegate / delegateByType (msg.sender) need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: No ERC-1271 path exists in permit or the two delegation functions (lines 98-130, 220-275).
- Ruled out: Not a fixed-gas recovery: ecrecover is a plain Solidity call with all gas forwarded.
- Ruled out: Holdings were not read for an unpriced-asset claim: the card makes none. The token's own supply is the value basis.
- Ruled out: The dossier shows no calls to this address in the last 90 days; the card does not claim current use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
