---
id: grillzgang-bd9071b6-rotate-signer-before-migrating
format: 2
title: 'GrillzGang: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'MintGrillz is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd9071b63f25dd199079ed80b3b384d78042956b'
  name: GrillzGang
  code: verified
  code_url: https://etherscan.io/address/0xbd9071b63f25dd199079ed80b3b384d78042956b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4d498f05799ce7afa07c4811dab837180022be02'
value:
  usd: 325
  basis: held
activity:
  txs_90d: 429
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbd9071b63f25dd199079ed80b3b384d78042956b'
  file: contracts/GrillzGang.sol
  line: 166
  has: return _signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbd9071b63f25dd199079ed80b3b384d78042956b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbd9071b63f25dd199079ed80b3b384d78042956b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbd9071b63f25dd199079ed80b3b384d78042956b'
  file: contracts/GrillzGang.sol
  line: 189
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xa191360c816b04751936151fb5e644df3ae3fd51'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xbd9071b63f25dd199079ed80b3b384d78042956b'
  file: 'GrillzGang.sol'
  line: 77
  has: 'require(SALE_IS_ACTIVE, "Sale not active");'
  says: 'mintGrillz reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xbd9071b63f25dd199079ed80b3b384d78042956b'
  fn: 'SALE_IS_ACTIVE()(bool)'
  is: false
  says: 'SALE_IS_ACTIVE at the block: mintGrillz is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xbd9071b63f25dd199079ed80b3b384d78042956b'
  file: 'GrillzGang.sol'
  lines: [193, 194]
  has: 'function toggleSaleStatus() external onlyOwner { SALE_IS_ACTIVE = !SALE_IS_ACTIVE;'
  says: 'the owner can turn it on with toggleSaleStatus'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xbd9071b63f25dd199079ed80b3b384d78042956b'
  fn: 'owner()(address)'
  is: '0x4d498f05799ce7afa07c4811dab837180022be02'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintGrillz is shut at the block (SALE_IS_ACTIVE() read; GrillzGang.sol:77); the owner can reopen it with toggleSaleStatus (line 193); recovery against the signer, no 1271 selector."
  claims: "bc55f33ae71a27942a735310d4bd2fae16920fa0fa7048660b5493d6a8a90d08"
related: []
---

## What happens

GrillzGang's mintGrillz checks the stored signer's ECDSA signature, and at the block mintGrillz is shut: SALE_IS_ACTIVE is off. The owner can turn it on; then a signer that takes real code breaks mintGrillz. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0xbd9071b63f25dd199079ed80b3b384d78042956b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and toggleSaleStatus](https://etherscan.io/address/0xbd9071b63f25dd199079ed80b3b384d78042956b#code) change the signer and reopen mintGrillz, which is shut at the block.
- The address recovered in its latest signature check on record is [0xa191…fd51](https://etherscan.io/address/0xa191360c816b04751936151fb5e644df3ae3fd51), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (contracts/GrillzGang.sol, line 165) recovers a signer on line 166 and tests it on line 166 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/GrillzGang.sol, line 189) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: SALE_IS_ACTIVE() is false at the block, so mintGrillz reverts (line 77). The owner, an account without code that has sent transactions, can turn it on with toggleSaleStatus (line 193); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
