---
id: sacredfoxes-359c6b48-rotate-signer-before-migrating
format: 2
title: 'SacredFoxes: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresalesMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x359c6b48dbe553548c984daaba666fb2a94c997e'
  name: SacredFoxes
  code: verified
  code_url: https://etherscan.io/address/0x359c6b48dbe553548c984daaba666fb2a94c997e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x150587970d92eefcffb6fbee1cf9c6bf21f55686'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x359c6b48dbe553548c984daaba666fb2a94c997e'
  file: contracts/SacredFoxes.sol
  line: 168
  has: return _signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x359c6b48dbe553548c984daaba666fb2a94c997e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x359c6b48dbe553548c984daaba666fb2a94c997e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x359c6b48dbe553548c984daaba666fb2a94c997e'
  file: contracts/SacredFoxes.sol
  line: 151
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x359c6b48dbe553548c984daaba666fb2a94c997e'
  file: 'SacredFoxes.sol'
  line: 71
  has: 'require(!isPublicSaleLive && isPresaleLive, "PRESALE_NOT_LIVE");'
  says: 'presalesMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x359c6b48dbe553548c984daaba666fb2a94c997e'
  fn: 'isPublicSaleLive()(bool)'
  is: true
  says: 'isPublicSaleLive at the block: presalesMint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x359c6b48dbe553548c984daaba666fb2a94c997e'
  file: 'SacredFoxes.sol'
  lines: [92, 94]
  has: 'function togglePublicSaleStatus() external onlyOwner { isPublicSaleLive = !isPublicSaleLive;'
  says: 'the owner can turn it off with togglePublicSaleStatus'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x359c6b48dbe553548c984daaba666fb2a94c997e'
  fn: 'owner()(address)'
  is: '0x150587970d92eefcffb6fbee1cf9c6bf21f55686'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: matchAddresSigner (SacredFoxes.sol:168) checks ECDSA only against stored _signerAddress, no 1271 selector; setSignerAddress (:151) lets the live EOA owner rotate it"
  claims: "3ad0ceb47d415c83adffdc823fce6e0f015bd6e9aa04bda3ed26e3f10cbcc8b9"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presalesMint is shut at the block (isPublicSaleLive() read; SacredFoxes.sol:71); the owner can reopen it with togglePublicSaleStatus (line 92); recovery against the signer, no 1271 selector."
  claims: "22f205c734c4000378d469101bf6591a9b4380ad11a99f0e68bc67d15da21cec"
related: []
---

## What happens

SacredFoxes's presalesMint checks the stored signer's ECDSA signature, and at the block presalesMint is shut: isPublicSaleLive is on. The owner can turn it off; then a signer that takes real code breaks presalesMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x359c6b48dbe553548c984daaba666fb2a94c997e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x359c6b48dbe553548c984daaba666fb2a94c997e#code) changes the signer; only the owner can call it.
- At the block isPublicSaleLive is on; the owner can turn it off with [togglePublicSaleStatus](https://etherscan.io/address/0x359c6b48dbe553548c984daaba666fb2a94c997e#code).

## Reviewer notes

### Mechanism

matchAddresSigner (contracts/SacredFoxes.sol, line 166) recovers a signer on line 168 and tests it on line 168 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/SacredFoxes.sol, line 151) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPublicSaleLive() is true at the block, so presalesMint reverts (line 71). The owner, an account without code that has sent transactions, can turn it off with togglePublicSaleStatus (line 92); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
