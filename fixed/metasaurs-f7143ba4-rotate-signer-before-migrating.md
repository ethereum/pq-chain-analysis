---
id: metasaurs-f7143ba4-rotate-signer-before-migrating
format: 2
title: 'Metasaurs: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The supply is at its cap. If a holder burns a token, a signer with real code breaks public buys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf7143ba42d40eaeb49b88dac0067e54af042e963'
  name: Metasaurs
  code: verified
  code_url: https://etherscan.io/address/0xf7143ba42d40eaeb49b88dac0067e54af042e963#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcdb5e2f36ffed93c85f55a8b681b2ecd69abd81a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 226
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf7143ba42d40eaeb49b88dac0067e54af042e963'
  file: contracts/Metasaurs.sol
  line: 135
  has: return _signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf7143ba42d40eaeb49b88dac0067e54af042e963'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf7143ba42d40eaeb49b88dac0067e54af042e963'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf7143ba42d40eaeb49b88dac0067e54af042e963'
  file: contracts/Metasaurs.sol
  line: 116
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x1e5e13a144753365f1404f87b58af48cd1ba5d32'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xf7143ba42d40eaeb49b88dac0067e54af042e963'
  file: 'contracts/Metasaurs.sol'
  line: 54
  has: 'require(totalSupply() + 1 <= maxSupply, "out of stock");'
  says: 'publicBuy, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xf7143ba42d40eaeb49b88dac0067e54af042e963'
  fn: 'totalSupply()(uint256)'
  is: 9999
  says: 'At the block totalSupply() is 9999, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xf7143ba42d40eaeb49b88dac0067e54af042e963'
  file: 'contracts/Metasaurs.sol'
  lines:
  - 155
  - 157
  has: 'function burn(uint256 tokenId) public virtual {'
  says: 'The owner can burn a token with burn'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xf7143ba42d40eaeb49b88dac0067e54af042e963'
  fn: 'owner()(address)'
  is: '0xcdb5e2f36ffed93c85f55a8b681b2ecd69abd81a'
  says: 'The owner, who can replace the signer'
  for:
  - what
  - evidence-2
  - notes
- id: cap
  call: '0xf7143ba42d40eaeb49b88dac0067e54af042e963'
  fn: 'maxSupply()(uint256)'
  is: 9999
  says: 'The cap is 9,999; decreaseMaxSupply can only lower it'
  for:
  - what
  - evidence-2
  - notes
- id: sale-live
  call: '0xf7143ba42d40eaeb49b88dac0067e54af042e963'
  fn: 'saleLive()(bool)'
  is: true
  says: 'The public sale itself is live'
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
  note: "tools/verify_card.py, another model, from --prepare: publicBuy reverts while totalSupply()+1 exceeds maxSupply (line 54); totalSupply and maxSupply are 9999 and the sale is live; burn (line 155) is open to holders and ERC721Enumerable's totalSupply counts burns out, so a burn reopens it. Every claim is backed."
  claims: "585f1b27c2110aab99e8c2d914a55a267c7d81f5d76ff5e43dbe4296ac4b07d3"
related: []
---

## What happens

Metasaurs checks the signer's ECDSA signature for public buys, which are live, but the supply is at its 9,999 cap. A holder who burns a token frees a slot; then a signer that takes real code breaks public buys. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0xf7143ba42d40eaeb49b88dac0067e54af042e963#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and burn](https://etherscan.io/address/0xf7143ba42d40eaeb49b88dac0067e54af042e963#code) change the signer and free a slot under the 9,999 cap; the owner calls the first, any holder the second.
- The address recovered in its latest signature check on record is [0x1e5e…5d32](https://etherscan.io/address/0x1e5e13a144753365f1404f87b58af48cd1ba5d32), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (contracts/Metasaurs.sol, line 134) recovers a signer on line 135 and tests it on line 135 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/Metasaurs.sol, line 116) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply() is 9999, the cap, so publicBuy, the signed entry, reverts at line 54 (presaleBuy needs presaleLive, which is false). burn (line 155) lets any holder remove a token, and totalSupply counts burns out, so the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
