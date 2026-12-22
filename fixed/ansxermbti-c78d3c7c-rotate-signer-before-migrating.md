---
id: ansxermbti-c78d3c7c-rotate-signer-before-migrating
format: 2
title: 'AnsxerMBTI: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The allowlist sale is off. If the owner turns it on, a signer with real code breaks allowlist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc78d3c7c8eb13ffa7f02267f43b6ee415d8b3eb4'
  name: AnsxerMBTI
  code: verified
  code_url: https://etherscan.io/address/0xc78d3c7c8eb13ffa7f02267f43b6ee415d8b3eb4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc6392d3072081a00d4c1f55c7dbedd8c1a21a903'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc78d3c7c8eb13ffa7f02267f43b6ee415d8b3eb4'
  file: contracts/AnsxerMBTI.sol
  line: 184
  has: require(_signer == ecrecover(messageDigest, uint8(v), r, s), "You are not eligible for allowlist mint");
  says: allowlistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc78d3c7c8eb13ffa7f02267f43b6ee415d8b3eb4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc78d3c7c8eb13ffa7f02267f43b6ee415d8b3eb4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc78d3c7c8eb13ffa7f02267f43b6ee415d8b3eb4'
  file: contracts/AnsxerMBTI.sol
  line: 116
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x0f21fcad38a9675276c35a11fa1e869f2f55ce36'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xc78d3c7c8eb13ffa7f02267f43b6ee415d8b3eb4'
  file: 'contracts/AnsxerMBTI.sol'
  line: 180
  has: 'require(isAllowlistSaleOn, "Contract is not ready for allowlist");'
  says: allowlistMint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xc78d3c7c8eb13ffa7f02267f43b6ee415d8b3eb4'
  fn: 'isAllowlistSaleOn()(bool)'
  is: false
  says: At the block isAllowlistSaleOn() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xc78d3c7c8eb13ffa7f02267f43b6ee415d8b3eb4'
  file: 'contracts/AnsxerMBTI.sol'
  lines:
  - 124
  - 126
  has: 'function setAllowlistSaleOn() external onlyOwner {'
  says: The owner can turn it on with setAllowlistSaleOn
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xc78d3c7c8eb13ffa7f02267f43b6ee415d8b3eb4'
  fn: 'owner()(address)'
  is: '0xc6392d3072081a00d4c1f55c7dbedd8c1a21a903'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(isAllowlistSaleOn, \"Contract is not ready for allowlist\");') that fails at the block ( fn: 'isAllowlistSaleOn()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setAllowlistSaleOn() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "f1d1fbdd4ef2085ff406538441561fd54459f281ffb1ca864c43bf72862f664b"
related: []
---

## What happens

AnsxerMBTI checks the signer's ECDSA signature for allowlist mints, but the allowlist sale is off. The owner can turn it on; then a signer that takes real code breaks allowlist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [allowlistMint](https://etherscan.io/address/0xc78d3c7c8eb13ffa7f02267f43b6ee415d8b3eb4#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setAllowlistSaleOn](https://etherscan.io/address/0xc78d3c7c8eb13ffa7f02267f43b6ee415d8b3eb4#code) change the signer and turn the allowlist sale on, which is off; only the owner can call them.
- The address recovered in its latest signature check on record is [0x0f21…ce36](https://etherscan.io/address/0x0f21fcad38a9675276c35a11fa1e869f2f55ce36), an account without code.

## Reviewer notes

### Mechanism

allowlistMint (contracts/AnsxerMBTI.sol, line 179) recovers a signer on line 184 and tests it on line 184 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/AnsxerMBTI.sol, line 116) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isAllowlistSaleOn() is false, so allowlistMint, the signed entry, reverts at line 180. The owner, an account without code that has sent transactions, can turn it on with setAllowlistSaleOn (line 124); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
