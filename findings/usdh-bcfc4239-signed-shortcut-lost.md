---
id: usdh-bcfc4239-signed-shortcut-lost
format: 2
title: USDh holders whose accounts take real code lose signed permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; holders can still call approve themselves.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbcfc42391e55484129191edfcc766a2c6f9eb503'
  name: USDh
  project: hamilton
  code: verified
  code_url: https://etherscan.io/address/0x151343fee4a7156a0a785753d278a1457cf81cf2#code
  proxy_of: '0x151343fee4a7156a0a785753d278a1457cf81cf2'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell USDh holders to call approve directly, not sign a permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x151343fee4a7156a0a785753d278a1457cf81cf2'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 49
  - 72
  has: _approve(owner, spender, value);
  says: permit approves a spender for the owner named in the signed message
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x151343fee4a7156a0a785753d278a1457cf81cf2'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x151343fee4a7156a0a785753d278a1457cf81cf2'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 149
  - 153
  has: _approve(owner, spender, value);
  says: approve approves a spender for the caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sigcheck
  source: '0x151343fee4a7156a0a785753d278a1457cf81cf2'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 22
  - 29
  has: return isValidERC1271SignatureNow(signer, hash, signature);
  says: a signer with code is asked through ERC-1271, without recovery
  for:
  - what
- id: auth
  source: '0x151343fee4a7156a0a785753d278a1457cf81cf2'
  file: contracts/USDh.sol
  lines:
  - 1094
  - 1107
  has: SignatureChecker.isValidSignatureNow(
  says: the gasless-transfer functions check signatures with SignatureChecker
  for:
  - what
- id: mintuser
  source: '0x151343fee4a7156a0a785753d278a1457cf81cf2'
  file: contracts/USDh.sol
  lines:
  - 520
  - 554
  has: _mint(to, usdhAmount);
  says: users mint USDh against the stables they deposit
  for:
  - what
  - whose
- id: supply
  call: '0xbcfc42391e55484129191edfcc766a2c6f9eb503'
  fn: totalSupply()(uint256)
  is: '140897009581'
  says: about 140,897 USDh exist at the block
  for:
  - what
  - whose
- id: team
  source: '0x151343fee4a7156a0a785753d278a1457cf81cf2'
  file: contracts/USDh.sol
  line: 19
  has: Hamilton USDh stablecoin
  says: the verified source names Hamilton as the stablecoin's issuer
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bcfc4239, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-78, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USDh proxy in use (about 140,897 supply, not paused): inherited permit accepts ECDSA only; approve
    by direct call still works; the EIP-3009 transfers already ask accounts with code through ERC-1271, so only
    permit is named. PQ-19 migration notice, INFORMATIONAL; project hamilton from the verified source. Refuter agreed;
    no corrections. Settled again unchanged after it was held back from batch 3 by the Blockscout outage.'
- who: "reader-78"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; ECDSA-only permit with a direct approve, ERC-1271 transfers unaffected, a PQ-19 migration notice at INFORMATIONAL."
  claims: "965f75594df53134ec8a62dfe835e967771b951adf4dc3594a86fe97380e0680"
related: []
---

## What happens

USDh is a stablecoin whose holders can approve a spender by a direct call or by an ECDSA permit signature. A holder whose account takes real code can no longer use permit; approve still works, and so does an EIP-7702 delegation. Gasless transfers ask such an account through ERC-1271 instead.

## Evidence

- In the [verified code](https://etherscan.io/address/0x151343fee4a7156a0a785753d278a1457cf81cf2#code), permit recovers the owner with ECDSA only; approve acts for the caller with no signature.

## Reviewer notes

### Mechanism

The proxy runs USDh (UUPS, version 1.2), initialized and live at the block: total supply about 140,897 USDh, not paused. permit (ERC20PermitUpgradeable.sol, lines 49-72) recovers the signer of the EIP-712 Permit message with ECDSA.recover (line 66), requires it to equal owner and approves. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that holder; approve (ERC20Upgradeable.sol, lines 149-153) approves for the caller with no signature. The EIP-3009 functions (transferWithAuthorization, receiveWithAuthorization, cancelAuthorization) go through _requireValidSignature (USDh.sol, lines 1094-1107), which uses SignatureChecker.isValidSignatureNow: for a signer with code it asks ERC-1271 (SignatureChecker.sol, lines 22-29) and never recovers, so those paths keep working for an account whose new code answers ERC-1271.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for permit: permit has none (lines 49-72); the EIP-3009 paths have one and are not affected.
- Ruled out: funds locked: transfer, approve, mintWithStable, redeemForStable and redeemForFiat act for the caller with no signature.
- Ruled out: a fixed gas amount: ECDSA.recover and SignatureChecker use the ecrecover builtin, which forwards all gas.
- Ruled out: an unused address: the proxy is initialized (slot 1 of the initializable storage) and has a USDh supply at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
