---
id: yuzuilpv3-246c6c4c-signed-shortcut-lost
format: 2
title: Yuzu USDe holders whose accounts take real code lose permit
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
  address: '0x246c6c4c4a4ab1ddd44e41a3535073e4b92dc23d'
  name: YuzuILPV3
  code: verified
  code_url: https://etherscan.io/address/0x577c202011dd122bcb0ad1bf4a71e01e9f999b68#code
  proxy_of: '0x577c202011dd122bcb0ad1bf4a71e01e9f999b68'
  copies: 7
  family: f00d4fd6cc48925c32f4af4fea440dff
  upgradeable: 'yes'
  admin: '0xd221b7400d9f4b9cdbd3e3aa0a95dee0d610f4cf'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x577c202011dd122bcb0ad1bf4a71e01e9f999b68'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x577c202011dd122bcb0ad1bf4a71e01e9f999b68'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x577c202011dd122bcb0ad1bf4a71e01e9f999b68'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x577c202011dd122bcb0ad1bf4a71e01e9f999b68'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x577c202011dd122bcb0ad1bf4a71e01e9f999b68'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 49
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x577c202011dd122bcb0ad1bf4a71e01e9f999b68'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x577c202011dd122bcb0ad1bf4a71e01e9f999b68'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x577c202011dd122bcb0ad1bf4a71e01e9f999b68'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 149
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: name
  call: '0x246c6c4c4a4ab1ddd44e41a3535073e4b92dc23d'
  fn: name()(string)
  is: Yuzu USDe
  says: this address is the Yuzu USDe token
  for:
  - what
- id: supply
  call: '0x246c6c4c4a4ab1ddd44e41a3535073e4b92dc23d'
  fn: totalSupply()(uint256)
  is: '50071749134654996149665'
  says: 'the token has a supply at this address: it is in use here'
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
- who: "reader-53"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with plain ECDSA.recover and requires signer == owner (ERC20PermitUpgradeable.sol:66-67); no 1271 anywhere; direct approve remains; own supply at this address."
  claims: "2ccd86c5851228c4ae901295add5eb31a11d527e07b24db4974fda1f04bcee94"
related: []
---

## What happens

The Yuzu USDe token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x577c202011dd122bcb0ad1bf4a71e01e9f999b68#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x577c202011dd122bcb0ad1bf4a71e01e9f999b68#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol, line 49) recovers the signer with ECDSA on line 66 and requires it to equal the holder on line 67 before setting the allowance. approve (ERC20Upgradeable.sol, line 149) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers. This address is an EIP-1967 proxy of the same implementation as the yzCash token card, but its own token: Yuzu USDe, with its own supply.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the implementation and permit has no such branch.
- Ruled out: an unused copy: totalSupply() at this address is read at the pinned block.
- Ruled out: another signed function: only permit recovers a signature in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
