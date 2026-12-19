---
id: brkteth-6c855016-signed-shortcut-lost
format: 2
title: BrktETH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c8550167bbd06d4610a6a443ecbed84bd1accd6'
  name: BrktETH
  code: verified
  code_url: https://etherscan.io/address/0x22ad51adcb087ed283f05173e1db478c0bdc0640#code
  proxy_of: '0x22ad51adcb087ed283f05173e1db478c0bdc0640'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe139a0c83c0735b3741b6a3782ce9019e1d28b5c'
value:
  usd: 47123
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: inherit
  source: '0x22ad51adcb087ed283f05173e1db478c0bdc0640'
  file: src/token/BrktETH.sol
  line: 21
  has: contract BrktETH is IBrktETH, ERC20PermitUpgradeable
  says: the token inherits the standard permit
  for:
  - action
  - what
- id: recover
  source: '0x22ad51adcb087ed283f05173e1db478c0bdc0640'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x22ad51adcb087ed283f05173e1db478c0bdc0640'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 157
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x22ad51adcb087ed283f05173e1db478c0bdc0640'
  file: src/token/BrktETH.sol
  line: 77
  has: _mint(msg.sender, brktAmount);
  says: tokens are minted to the users who deposit
  for:
  - whose
- id: supply
  call: '0x6c8550167bbd06d4610a6a443ecbed84bd1accd6'
  fn: totalSupply()(uint256)
  is: '76392163264174218329'
  says: about 76.39 tokens are in supply at the block
  for:
  - what
  - whose
- id: paused
  call: '0x6c8550167bbd06d4610a6a443ecbed84bd1accd6'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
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
- who: r-6c855016, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The BrktETH proxy in use (its implementation 0x22ad51ad was removed as never used alone): the
    token''s standard OpenZeppelin permit accepts only the holder''s ECDSA signature, with no ERC-1271 path, and
    approve, not overridden, is the direct path. A holder whose account takes real code loses only permit: a migration
    notice (PQ-19), INFORMATIONAL (a row added in review). In use: supply about 76.39, not paused; the depositors''
    collateral it holds (14.19 rETH among others) makes whose users. The refuter agreed. Read by the reader; no
    correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the owner by ECDSA (ERC20PermitUpgradeable.sol:66-69) with no ERC-1271 path; approve (ERC20Upgradeable.sol:155-157) stays; BrktETH overrides neither; supply and pause checks pass"
  claims: "a7645ddbcff1675546c18d0668ed94b1270d111d329b5ac865f3c077912ee0b7"
related: []
---

## What happens

This token lets a holder approve a spender by an ECDSA signature (permit) or by a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is not paused and has about 76.39 tokens in supply.

## Evidence

- [permit](https://etherscan.io/address/0x22ad51adcb087ed283f05173e1db478c0bdc0640#code) recovers the signer with ECDSA and requires it to be the owner, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0x22ad51adcb087ed283f05173e1db478c0bdc0640#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

The proxy runs BrktETH, which inherits ERC20PermitUpgradeable (BrktETH.sol line 21) and overrides neither permit nor approve. permit (ERC20PermitUpgradeable.sol lines 49-72) recovers the signer with ECDSA.recover and reverts unless it equals owner, then calls _approve. approve (ERC20Upgradeable.sol lines 155-159) calls _approve for msg.sender. Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for that owner; approve is unaffected.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 66-69).
- Ruled out: the proxy not in use: its supply is about 76.39 tokens at the block and it is not paused.
- Ruled out: the implementation 0x22ad51adcb087ed283f05173e1db478c0bdc0640 alone: removed on its own row as never used alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
