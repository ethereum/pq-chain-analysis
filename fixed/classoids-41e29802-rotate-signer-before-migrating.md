---
id: classoids-41e29802-rotate-signer-before-migrating
format: 2
title: 'CLASSOIDS: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleBuy is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41e29802c132d7335b62c24f4fde947c93891da1'
  name: CLASSOIDS
  code: verified
  code_url: https://etherscan.io/address/0x41e29802c132d7335b62c24f4fde947c93891da1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x65718a861664e5939b9a6af4541e73c264521a0b'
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
  source: '0x41e29802c132d7335b62c24f4fde947c93891da1'
  file: CLASSOIDS.sol
  line: 1703
  has: return _signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x41e29802c132d7335b62c24f4fde947c93891da1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x41e29802c132d7335b62c24f4fde947c93891da1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x41e29802c132d7335b62c24f4fde947c93891da1'
  file: CLASSOIDS.sol
  line: 1769
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x41e29802c132d7335b62c24f4fde947c93891da1'
  file: 'CLASSOIDS.sol'
  line: 1734
  has: 'require(!saleLive && presaleLive, "PRESALE_CLOSED");'
  says: 'presaleBuy reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x41e29802c132d7335b62c24f4fde947c93891da1'
  fn: 'presaleLive()(bool)'
  is: false
  says: 'presaleLive at the block: presaleBuy is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x41e29802c132d7335b62c24f4fde947c93891da1'
  file: 'CLASSOIDS.sol'
  lines: [1761, 1762]
  has: 'function togglePresaleStatus() external onlyOwner { presaleLive = !presaleLive;'
  says: 'the owner can turn it on with togglePresaleStatus'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x41e29802c132d7335b62c24f4fde947c93891da1'
  fn: 'owner()(address)'
  is: '0x65718a861664e5939b9a6af4541e73c264521a0b'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: matchAddresSigner (CLASSOIDS.sol:1703) checks recover against stored _signerAddress, no 1271 selector; onlyOwner setSignerAddress (1769) rotates it and the owner is a live EOA."
  claims: "d0535254241b3e16a0f463f7389e79eb89e80d363910dd71b4187a0f8a9b820a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleBuy is shut at the block (presaleLive() read; CLASSOIDS.sol:1734); the owner can reopen it with togglePresaleStatus (line 1761); recovery against the signer, no 1271 selector."
  claims: "1d6a27bec6ffda8dcc09b87992ce46c66de0a589148010e1a4d0fa02ff06afad"
related: []
---

## What happens

CLASSOIDS's presaleBuy checks the stored signer's ECDSA signature, and at the block presaleBuy is shut: presaleLive is off. The owner can turn it on; then a signer that takes real code breaks presaleBuy. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x41e29802c132d7335b62c24f4fde947c93891da1#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x41e29802c132d7335b62c24f4fde947c93891da1#code) changes the signer; only the owner can call it.
- At the block presaleLive is off; the owner can turn it on with [togglePresaleStatus](https://etherscan.io/address/0x41e29802c132d7335b62c24f4fde947c93891da1#code).

## Reviewer notes

### Mechanism

matchAddresSigner (CLASSOIDS.sol, line 1698) recovers a signer on line 1703 and tests it on line 1703 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (CLASSOIDS.sol, line 1769) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleLive() is false at the block, so presaleBuy reverts (line 1734). The owner, an account without code that has sent transactions, can turn it on with togglePresaleStatus (line 1761); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
