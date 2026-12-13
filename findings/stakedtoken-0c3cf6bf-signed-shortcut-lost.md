---
id: stakedtoken-0c3cf6bf-signed-shortcut-lost
format: 2
title: Stakers whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed way to delegate votes is lost; stakers can still call delegate themselves.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c3cf6bf9faffa39a8a9b6891e1777a898bb5754'
  name: StakedToken
  code: verified
  code_url: https://etherscan.io/address/0xd7551bb8cb406e8afa45d0d10b0938597bec184b#code
  proxy_of: '0xd7551bb8cb406e8afa45d0d10b0938597bec184b'
  copies: 3
  family: d43df3a0a44b83f282113b9322bdbb7a
  upgradeable: 'yes'
  admin: '0x5fe12feabcb63a2ccb1704863358535981647555'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Tell stakers to delegate by calling delegate directly, not by signature, once their accounts take real code.
evidence_level: source
checks:
- id: bysig
  source: '0xd7551bb8cb406e8afa45d0d10b0938597bec184b'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 165
  - 184
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the address recovered from the signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xd7551bb8cb406e8afa45d0d10b0938597bec184b'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 176
  has: address signer = ECDSA.recover(
  says: the signer is recovered with ECDSA only
  for:
  - evidence-1
  - what
- id: delegate
  source: '0xd7551bb8cb406e8afa45d0d10b0938597bec184b'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 157
  - 160
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: stake
  source: '0xd7551bb8cb406e8afa45d0d10b0938597bec184b'
  file: contracts/token/StakedToken.sol
  line: 158
  has: IERC20(baseToken).safeTransferFrom(_msgSender(), address(this), amount);
  says: stake pulls the base token from the staker into the contract
  for:
  - what
  - whose
- id: base
  call: '0x0c3cf6bf9faffa39a8a9b6891e1777a898bb5754'
  fn: baseToken()(address)
  is: '0xEA87148a703ADc0DE89dB2aC2b6b381093aE8ee0'
  says: the staked token is 0xea87…8ee0
  for:
  - what
- id: held
  call: '0xea87148a703adc0de89db2ac2b6b381093ae8ee0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0c3cf6bf9faffa39a8a9b6891e1777a898bb5754'
  is: '82754191371390500000000000'
  says: the contract holds about 82.75 million of the staked token
  for:
  - what
  - whose
- id: tokname
  call: '0xea87148a703adc0de89db2ac2b6b381093ae8ee0'
  fn: name()(string)
  is: I.R.I.S by Virtuals
  says: the staked token is I.R.I.S by Virtuals
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0c3cf6bf, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Staked I.R.I.S token behind a proxy: delegateBySig recovers the staker''s ECDSA signature with
    no ERC-1271 path; stakers whose accounts take real code lose it but keep delegate. Holds about 82.75M I.R.I.S
    staked by users, unpriced. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok at the block; the card's signer, setter and pattern match the source and state; INFORMATIONAL migration notice"
  claims: "e9bf0ede5f72417a103451975c39c1342e041e453c6d3246bb6e617117244052"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: delegateBySig recovers ECDSA only while delegate acts for the caller; the proxy holds 82,754,191.37 I.R.I.S (18 decimals) staked by users"
  claims: "e9bf0ede5f72417a103451975c39c1342e041e453c6d3246bb6e617117244052"
related: []
---

## What happens

This contract holds I.R.I.S tokens that users stake, and gives them votes they can delegate by a direct call or by an ECDSA signature. A staker whose account takes real code can no longer delegate by signature; the direct call still works, and so does an EIP-7702 delegation.

## Evidence

- In the [verified code](https://etherscan.io/address/0xd7551bb8cb406e8afa45d0d10b0938597bec184b#code), delegateBySig recovers the signer with ECDSA; delegate acts for the caller with no signature.

## Reviewer notes

### Mechanism

The proxy runs StakedToken (VotesUpgradeable). delegateBySig (VotesUpgradeable.sol, lines 165-184) checks the expiry, recovers the signer of the EIP-712 Delegation message with ECDSA.recover (line 176), uses its nonce and calls _delegate(signer, delegatee). delegate (lines 157-160) calls _delegate(_msgSender(), delegatee) with no signature. Under EIP-8151 the recovery fails for a signer whose account has real code, so ECDSA.recover reverts and that staker can only delegate by calling delegate itself. stake (StakedToken.sol, line 158) pulls the base token from the caller; withdraw (lines 203-224) pays the caller its own lock, no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: delegateBySig has none (lines 165-184).
- Ruled out: funds locked: stake, withdraw, extend and toggleAutoRenew act for the caller and take no signature (StakedToken.sol lines 149-255).
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards all gas.
- Ruled out: copies: the dossier counts 2 more addresses with this code; their state was not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
