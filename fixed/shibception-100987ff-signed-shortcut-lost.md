---
id: shibception-100987ff-signed-shortcut-lost
format: 2
title: Shibception holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still approve by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x100987ffc36927645fd57a35c813cc4961fc583a'
  name: Shibception
  code: verified
  code_url: https://etherscan.io/address/0x100987ffc36927645fd57a35c813cc4961fc583a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x76f0199b0acce3c482ef9eb0755def83ce34d9d4'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to approve spenders with approve() from their own account once it takes real code; permit stops
  working.
evidence_level: source
checks:
- id: name
  call: '0x100987ffc36927645fd57a35c813cc4961fc583a'
  fn: name()(string)
  is: Shibception
  says: the token names itself Shibception
  for:
  - name
  - what
- id: supply
  call: '0x100987ffc36927645fd57a35c813cc4961fc583a'
  fn: erc20TotalSupply()(uint256)
  is: '10000000000000000000000'
  says: 10,000 ISHI are minted, so holders exist who can use permit
  for:
  - what
- id: permit-guards
  source: '0x100987ffc36927645fd57a35c813cc4961fc583a'
  file: contracts/Shibception.sol
  lines:
  - 1284
  - 1304
  has: if (deadline_ < block.timestamp) {
  says: permit checks only the deadline, the value and the spender before recovering; no pause flag
  for:
  - what
- id: permit-recover
  source: '0x100987ffc36927645fd57a35c813cc4961fc583a'
  file: contracts/Shibception.sol
  line: 1306
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x100987ffc36927645fd57a35c813cc4961fc583a'
  file: contracts/Shibception.sol
  line: 1330
  has: if (recoveredAddress == address(0) || recoveredAddress != owner_) {
  says: permit reverts unless the recovered address is the owner; no other way to validate
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x100987ffc36927645fd57a35c813cc4961fc583a'
  file: contracts/Shibception.sol
  line: 1334
  has: allowance[recoveredAddress][spender_] = value_;
  says: a valid permit sets an allowance over the holder's own tokens
  for:
  - what
  - whose
- id: approve-direct
  source: '0x100987ffc36927645fd57a35c813cc4961fc583a'
  file: contracts/Shibception.sol
  lines:
  - 1112
  - 1122
  has: allowance[msg.sender][spender_] = value_;
  says: erc20Approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x100987ffc36927645fd57a35c813cc4961fc583a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the token's runtime has no ERC-1271 function; the account contract in the source is separate code
  for:
  - notes
- id: no-proxy
  storage: '0x100987ffc36927645fd57a35c813cc4961fc583a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-100987ff, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or relayed call, direct path open; the refuter
    agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "11f543e81b26b4ee8edcf63c7a07e6f7dfa27c6eb7af84a3ed2c212c84c77c16"
related: []
---

## What happens

The Shibception (ISHI) token lets a holder grant an allowance with an ECDSA-signed permit or by calling approve itself. Permit is live: no pause guards it and the supply is minted. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x100987ffc36927645fd57a35c813cc4961fc583a#code) recovers the signer with ecrecover and requires it to equal the owner; there is no ERC-1271 path.
- [erc20Approve](https://etherscan.io/address/0x100987ffc36927645fd57a35c813cc4961fc583a#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (Shibception.sol lines 1284-1337) checks the deadline, rejects a value that is a valid NFT id and a zero spender, then calls ecrecover on the EIP-712 Permit digest (line 1306) and reverts unless the recovered address is non-zero and equals owner_ (line 1330); it then sets allowance[owner_][spender_] (line 1334). No pause flag or owner switch guards it. erc20Approve (lines 1112-1127) and approve (line 1074) set allowance[msg.sender][spender] with no signature, so a holder whose account takes real code still grants allowances by a direct call. Under EIP-8151 ecrecover returns nothing for such an account and permit reverts; nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: lines 1306-1332 use only ecrecover.
- Ruled out: the ERC6551Account contract in the same source file uses SignatureChecker (ECDSA then ERC-1271), but it is deployed separately: this address's runtime has no isValidSignature(bytes32,bytes) selector.
- Ruled out: an upgrade: the EIP-1967 slot is empty and the token has no upgrade function; the owner's functions set the URI, exemptions and limits, none touches permit.
- Ruled out: a fixed gas amount: ecrecover is called with all remaining gas, so nothing breaks with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
