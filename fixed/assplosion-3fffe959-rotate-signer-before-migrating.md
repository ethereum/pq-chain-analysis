---
id: assplosion-3fffe959-rotate-signer-before-migrating
format: 2
title: 'Assplosion: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The supply is used up. If the owner raises it, a signer with real code breaks presale buys; it can be replaced first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3fffe959b92596e83a0b0e5dad9f34d2593def86'
  name: Assplosion
  code: verified
  code_url: https://etherscan.io/address/0x3fffe959b92596e83a0b0e5dad9f34d2593def86#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc5cd301c055816bc94afed82f53924546117391b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 23
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3fffe959b92596e83a0b0e5dad9f34d2593def86'
  file: contracts/Assplosion.sol
  line: 90
  has: return ECDSA.recover(ECDSA.toEthSignedMessageHash(abi.encodePacked(_msgSender())), signature_) == _signer;
  says: isInWhitelist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3fffe959b92596e83a0b0e5dad9f34d2593def86'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3fffe959b92596e83a0b0e5dad9f34d2593def86'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3fffe959b92596e83a0b0e5dad9f34d2593def86'
  file: contracts/Assplosion.sol
  line: 34
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cap-condition
  source: '0x3fffe959b92596e83a0b0e5dad9f34d2593def86'
  file: contracts/Assplosion.sol
  line: 81
  has: 'require(qty + totalSupply() <= maxSupply, "SUPPLY: Value exceeds totalSupply");'
  says: Every buy mints only within the cap
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: qty-positive
  source: '0x3fffe959b92596e83a0b0e5dad9f34d2593def86'
  file: contracts/Assplosion.sol
  line: 74
  has: qty > 0
  says: A buy mints at least one token
  for:
  - what
  - notes
- id: cap
  call: '0x3fffe959b92596e83a0b0e5dad9f34d2593def86'
  fn: maxSupply()(uint256)
  is: '5000'
  says: The cap is 5,000
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: supply
  call: '0x3fffe959b92596e83a0b0e5dad9f34d2593def86'
  fn: totalSupply()(uint256)
  is: '5000'
  says: 5,000 tokens exist
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: cap-setter
  source: '0x3fffe959b92596e83a0b0e5dad9f34d2593def86'
  file: contracts/Assplosion.sol
  lines:
  - 46
  - 47
  has: function setMaxSupply(uint newSupply) external onlyOwner { maxSupply = newSupply;
  says: The owner can raise the cap
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x3fffe959b92596e83a0b0e5dad9f34d2593def86'
  fn: owner()(address)
  is: '0xc5cd301c055816bc94afed82f53924546117391b'
  says: The owner can raise the cap and replace the signer
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0xc5cd301c055816bc94afed82f53924546117391b'
  is: empty
  says: The owner is an account without code
  for:
  - what
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xc5cd301c055816bc94afed82f53924546117391b'
  min: 1
  says: The owner has sent transactions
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed buy recovers vs _signer (Assplosion.sol:90); supply 5000 = cap 5000; owner EOA can setMaxSupply and setSigner (lines 34,46)"
  claims: "78947131ed58ea5eec87977f9cb15cfaa62c2218193e7c7bd319b242b6a3a5bb"
related: []
---

## What happens

Assplosion's presale buy needs the stored signer's ECDSA signature, but every token up to the supply cap exists, so no buy can mint. The owner can raise the cap; then presale buys fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [buy with a signature](https://etherscan.io/address/0x3fffe959b92596e83a0b0e5dad9f34d2593def86#code) recovers it with ECDSA against the stored signer, then mints only within the supply cap.
- [setSigner and setMaxSupply](https://etherscan.io/address/0x3fffe959b92596e83a0b0e5dad9f34d2593def86#code) replace the signer and raise the cap; only the owner can call them.
- Supply and cap are both 5,000; the owner is [0xc5cd…391b](https://etherscan.io/address/0xc5cd301c055816bc94afed82f53924546117391b), an account without code.

## Reviewer notes

### Mechanism

isInWhitelist (contracts/Assplosion.sol, line 89) recovers a signer on line 90 and tests it on line 90 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Assplosion.sol, line 34) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the presale is open, but _buy needs at least one token and _mintTo requires qty + totalSupply() <= maxSupply (line 81), and both are 5,000. The owner, an account without code that has sent transactions, can raise the cap with setMaxSupply (lines 46-47); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the used-up supply cap and the owner's way to raise it; migration notice and rating stand.
