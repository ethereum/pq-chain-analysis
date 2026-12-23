---
id: shadowdropv1-d1c60e41-rotate-signer-before-migrating
format: 2
title: 'ShadowDropV1: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract holds nothing to pay at the block. Once funded, a trusted signer with real code breaks harvests.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1c60e41d0e6041e36ae720c455a50cb083f5477'
  name: ShadowDropV1
  code: verified
  code_url: https://etherscan.io/address/0xd1c60e41d0e6041e36ae720c455a50cb083f5477#code
  copies: 1
  upgradeable: 'no'
  admin: '0x855e6d897ddf4302d837674793a71a51cc1a6548'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setTrustedSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xd1c60e41d0e6041e36ae720c455a50cb083f5477'
  file: ShadowDropV1.sol
  line: 637
  has: address signedBy = _msgForSign.recover(_signature);
  says: harvest recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd1c60e41d0e6041e36ae720c455a50cb083f5477'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd1c60e41d0e6041e36ae720c455a50cb083f5477'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd1c60e41d0e6041e36ae720c455a50cb083f5477'
  file: ShadowDropV1.sol
  line: 638
  has: require(trustedSigner[signedBy] == true, "Signature check failed!");
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd1c60e41d0e6041e36ae720c455a50cb083f5477'
  file: ShadowDropV1.sol
  line: 675
  has: function setTrustedSigner
  says: setTrustedSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xd1c60e41d0e6041e36ae720c455a50cb083f5477'
  file: 'ShadowDropV1.sol'
  lines: [626, 627]
  has: 'require(_amount > 0, "Amount must positive number"); require(token.balanceOf(address(this)) >= _amount, "Insufficient funds");'
  says: 'harvest pays a positive amount from what the contract holds'
  for: [what, justification, notes]
- id: shut-token
  call: '0xd1c60e41d0e6041e36ae720c455a50cb083f5477'
  fn: 'token()(address)'
  is: '0x08037036451c768465369431da5c671ad9b37dbc'
  says: 'the token it pays'
  for: [notes]
- id: shut-flag
  call: '0x08037036451c768465369431da5c671ad9b37dbc'
  fn: 'balanceOf(address)(uint256)'
  args: ['0xd1c60e41d0e6041e36ae720c455a50cb083f5477']
  is: 0
  says: 'the contract holds none of it at the block: every harvest reverts'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: harvest recovers with ECDSA (line 637) and checks trustedSigner (line 638), with no 1271 selector; onlyOwner setTrustedSigner (line 675) is held by a live EOA owner (nonce 40)."
  claims: "82d254a6b8b11278329c8da4b9db8a65edc3a6609b95e68decfc2837c08f96fc"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: harvest needs amount>0 and token balance >= amount (lines 626-627); the token balance is 0; funding reopens it"
  claims: "01747402cb6dd62dcdb7edf25f76805f3f68827f8c0e3be03bf0590a53b8681f"
related: []
---

## What happens

ShadowDropV1's harvest checks a trusted signer's ECDSA signature and is shut at the block: the contract holds none of the token it pays, so every harvest reverts. Anyone who sends it tokens reopens it; then a signer with real code breaks harvests. EIP-7702 delegations still work.

## Evidence

- [harvest](https://etherscan.io/address/0xd1c60e41d0e6041e36ae720c455a50cb083f5477#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [setTrustedSigner](https://etherscan.io/address/0xd1c60e41d0e6041e36ae720c455a50cb083f5477#code) changes who may sign; harvest is shut at the block because the contract holds none of its token.

## Reviewer notes

### Mechanism

harvest (ShadowDropV1.sol, line 625) recovers a signer on line 637 and tests it on line 638 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setTrustedSigner (ShadowDropV1.sol, line 675) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the contract holds none of its token, so harvest reverts at line 627 for any amount, and line 626 refuses zero. Anyone who sends it tokens reopens it; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#589) states the shut signed path and how it reopens; migration notice and rating stand.
