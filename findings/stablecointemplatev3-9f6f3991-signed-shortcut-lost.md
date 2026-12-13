---
id: stablecointemplatev3-9f6f3991-signed-shortcut-lost
format: 2
title: OpenUSD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f6f3991d525015a6f8caf062c83b62fd3ac4436'
  name: StablecoinTemplateV3
  code: verified
  code_url: https://etherscan.io/address/0x264048239dd1b5939599fae8e6000df40248d524#code
  proxy_of: '0x264048239dd1b5939599fae8e6000df40248d524'
  copies: 1
  upgradeable: 'yes'
  admin: '0x79c6631fa15cda38777fb9dd7a6348baee794a4e'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x264048239dd1b5939599fae8e6000df40248d524'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x264048239dd1b5939599fae8e6000df40248d524'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x264048239dd1b5939599fae8e6000df40248d524'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: permit-body
  source: '0x264048239dd1b5939599fae8e6000df40248d524'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.3.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x264048239dd1b5939599fae8e6000df40248d524'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.3.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x264048239dd1b5939599fae8e6000df40248d524'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.3.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x264048239dd1b5939599fae8e6000df40248d524'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.3.0/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 149
  - 151
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: supply
  call: '0x9f6f3991d525015a6f8caf062c83b62fd3ac4436'
  fn: totalSupply()(uint256)
  is: 120731402580000
  says: 'the token has a supply at this address: it is in use here and held by its holders'
  for:
  - what
  - whose
- id: symbol
  call: '0x9f6f3991d525015a6f8caf062c83b62fd3ac4436'
  fn: symbol()(string)
  is: OUSD
  says: the token's symbol is OUSD
  for:
  - what
- id: name
  call: '0x9f6f3991d525015a6f8caf062c83b62fd3ac4436'
  fn: name()(string)
  is: OpenUSD
  says: the token's name is OpenUSD
  for:
  - notes
- id: unpaused
  call: '0x9f6f3991d525015a6f8caf062c83b62fd3ac4436'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9f6f3991, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The OpenUSD (OUSD) proxy (verified StablecoinTemplateV3), not paused, with about 120.7M OUSD:
    permit accepts only an ECDSA signer equal to the holder, with no ERC-1271 path; approve stays open. A PQ-19
    migration notice, INFORMATIONAL (added at LOW). The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer==owner (ERC20PermitUpgradeable.sol:66-67), no 1271 selector in code, and approve (ERC20Upgradeable.sol:149-151) stays as the direct path"
  claims: "b3d3c599757f3e3880a1a5f820e95edc8dd68a42aa2f42241f4b04466c20d9dd"
related: []
---

## What happens

The OpenUSD token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x264048239dd1b5939599fae8e6000df40248d524#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x264048239dd1b5939599fae8e6000df40248d524#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running StablecoinTemplateV3. permit (ERC20PermitUpgradeable.sol, line 49) builds the EIP-712 digest, recovers the signer with ECDSA on line 66 and requires it to equal the holder on line 67 before setting the allowance. approve (ERC20Upgradeable.sol, lines 149-151) sets the caller's own allowance with no signature; it does not pass through _update, so neither the pause nor the transfer policy gates it. Neither isValidSignature selector is in the implementation's code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. At the block the token is not paused and has a supply of 120,731,402.58 OUSD.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code, and permit has no such branch (lines 57-72).
- Ruled out: another signed function: the source of StablecoinTemplateV3 and its base adds wrap, unwrap, mint, burn and admin functions, none of which recovers a signature; permit is the only one.
- Ruled out: an unused address: totalSupply() here is 120,731,402,580,000 base units and paused() is false at the block.
- Ruled out: a rated issue: permit checks the signature in the same call that uses it, and ECDSA.recover forwards all gas to the precompile, so nothing breaks with nobody migrating.
- Ruled out: project: the source names its author Bridge (StablecoinTemplateV3.sol, line 13); the team's slug is not settled, so it is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
