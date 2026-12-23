---
id: artsdaoclaim-43f98200-rotate-signer-before-migrating
format: 2
title: 'ArtsDaoClaim: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "Signed ETH claims cannot pay from an empty balance. A deposit can reopen payouts."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43f98200937419edbc6da9ebade90f02025535e2'
  name: ArtsDaoClaim
  code: verified
  code_url: https://etherscan.io/address/0x43f98200937419edbc6da9ebade90f02025535e2#code
  copies: 2
  family: 6c578e041ab70e22becdd94270114aba
  upgradeable: 'no'
  admin: '0x33c9f9146a7f719c6e4bb6d4e17428b6419c1833'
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
  source: '0x43f98200937419edbc6da9ebade90f02025535e2'
  file: contracts/ArtsDaoClaim.sol
  line: 27
  has: return signerAddress == ECDSA.recover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", messageHa
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x43f98200937419edbc6da9ebade90f02025535e2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x43f98200937419edbc6da9ebade90f02025535e2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x43f98200937419edbc6da9ebade90f02025535e2'
  file: contracts/ArtsDaoClaim.sol
  line: 21
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x43f98200937419edbc6da9ebade90f02025535e2'
  fn: signerAddress()(address)
  is: '0xda0ec837d9dc48075827c702bdd6f784653f6fa1'
  says: The signer it keeps in storage is 0xda0ec837d9dc48075827c702bdd6f784653f6fa1 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xda0ec837d9dc48075827c702bdd6f784653f6fa1'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-1
  source: '0x43f98200937419edbc6da9ebade90f02025535e2'
  file: contracts/ArtsDaoClaim.sol
  line: 47
  has: claimed[msg.sender] < value
  says: Claims require an increased allocation
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0x43f98200937419edbc6da9ebade90f02025535e2'
  file: contracts/ArtsDaoClaim.sol
  line: 53
  has: address(this).balance >= difference
  says: All of the increase must be covered
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  source: '0x43f98200937419edbc6da9ebade90f02025535e2'
  file: contracts/ArtsDaoClaim.sol
  line: 34
  has: public payable
  says: The contract accepts deposits
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x43f98200937419edbc6da9ebade90f02025535e2'
  is: 0
  says: The contract holds no ETH
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  call: '0x43f98200937419edbc6da9ebade90f02025535e2'
  fn: owner()(address)
  is: '0x33c9f9146a7f719c6e4bb6d4e17428b6419c1833'
  says: The owner at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims must pay a positive difference and the historical ETH balance is zero. The public payable deposit can restore backing."
  claims: "e5917a04706c718683e7b0158983876101370269f6210051a93b98ac331651ba"
related: []
---

## What happens

ArtsDaoClaim has no ETH to pay a positive claim. Anyone can deposit ETH; a funded claim still requires the stored signer’s signature. The owner can replace that signer. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- [claim](https://etherscan.io/address/0x43f98200937419edbc6da9ebade90f02025535e2#code) requires a positive increase covered by the contract balance. That balance is zero.
- [setSignerAddress](https://etherscan.io/address/0x43f98200937419edbc6da9ebade90f02025535e2#code) changes the signer; only the owner can call it.
- The signer at the block is [0xda0e…6fa1](https://etherscan.io/address/0xda0ec837d9dc48075827c702bdd6f784653f6fa1), an account without code.

## Reviewer notes

### Mechanism

verifyAddressSigner (contracts/ArtsDaoClaim.sol, line 26) recovers a signer on line 27 and tests it on line 27 against the signer it keeps in storage (signerAddress() returns 0xda0ec837d9dc48075827c702bdd6f784653f6fa1). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/ArtsDaoClaim.sol, line 21) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The claim transfers only the difference from the previous signed amount. The payable deposit accepts additional backing.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.
