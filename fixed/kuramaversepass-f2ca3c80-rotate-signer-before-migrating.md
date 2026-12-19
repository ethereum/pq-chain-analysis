---
id: kuramaversepass-f2ca3c80-rotate-signer-before-migrating
format: 2
title: 'KuramaVersePass: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The mint is public, off and sold out. If the owner reopens a signed phase, a signer with real code breaks it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf2ca3c80992b803afd719c3618060f970d198299'
  name: KuramaVersePass
  code: verified
  code_url: https://etherscan.io/address/0xf2ca3c80992b803afd719c3618060f970d198299#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8a99ffe6fe2e70188495476e502532d39917544a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf2ca3c80992b803afd719c3618060f970d198299'
  file: src/KuramaVersePass.sol
  line: 69
  has: address recoveredAddress = _hash.toEthSignedMessageHash().recover(signature);
  says: mintKuramaVersePass recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf2ca3c80992b803afd719c3618060f970d198299'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf2ca3c80992b803afd719c3618060f970d198299'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf2ca3c80992b803afd719c3618060f970d198299'
  file: src/KuramaVersePass.sol
  line: 70
  has: if (recoveredAddress != signerAddress) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf2ca3c80992b803afd719c3618060f970d198299'
  file: src/KuramaVersePass.sol
  line: 142
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x3a62c75883a86c36e5c22aa42d5d02b696bde1c9'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: phase-condition
  source: '0xf2ca3c80992b803afd719c3618060f970d198299'
  file: src/KuramaVersePass.sol
  line: 61
  has: _currentMintPhase == MintPhase.GUARANTEED || _currentMintPhase == MintPhase.WHITELIST;
  says: A signature is checked only in the guaranteed or whitelist phase
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: phase-public
  storage: '0xf2ca3c80992b803afd719c3618060f970d198299'
  slot: 6
  is: '0x0000000000000000000000028a99ffe6fe2e70188495476e502532d39917544a'
  says: Slot 6 holds the owner and, in the next byte, the phase 2 (public) at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: active-condition
  source: '0xf2ca3c80992b803afd719c3618060f970d198299'
  file: src/KuramaVersePass.sol
  line: 92
  has: if (!isMintActive) {
  says: Every mint needs the mint to be active
  for:
  - what
  - notes
- id: supply-condition
  source: '0xf2ca3c80992b803afd719c3618060f970d198299'
  file: src/KuramaVersePass.sol
  line: 95
  has: if (currentTokenId + _mintQuantity > maxSupply) {
  says: Every mint must stay within the maximum supply
  for:
  - what
  - notes
- id: inactive-soldout
  storage: '0xf2ca3c80992b803afd719c3618060f970d198299'
  slot: 9
  is: '0x000000000000003a62c75883a86c36e5c22aa42d5d02b696bde1c90006022b00'
  says: Slot 9 holds isMintActive false (low byte) and maxSupply 555 (next two bytes) at the block
  for:
  - what
  - evidence-3
  - notes
- id: minted
  call: '0xf2ca3c80992b803afd719c3618060f970d198299'
  fn: currentTokenId()(uint256)
  is: '555'
  says: 555 tokens have been minted at the block
  for:
  - what
  - evidence-3
  - notes
- id: phase-setter
  source: '0xf2ca3c80992b803afd719c3618060f970d198299'
  file: src/KuramaVersePass.sol
  line: 128
  has: function updateMintPhase(MintPhase _mintState, uint256 _mintPrice, uint16 _maxMintQuantity) external onlyOwner {
  says: The owner can set the phase back to a signed one
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: active-setter
  source: '0xf2ca3c80992b803afd719c3618060f970d198299'
  file: src/KuramaVersePass.sol
  line: 134
  has: function setIsMintActive(bool _isMintActive) external onlyOwner {
  says: The owner can reactivate the mint
  for:
  - what
  - evidence-2
  - notes
- id: supply-setter
  source: '0xf2ca3c80992b803afd719c3618060f970d198299'
  file: src/KuramaVersePass.sol
  line: 138
  has: function setMaxSupply(uint16 _maxSupply) external onlyOwner {
  says: The owner can raise the maximum supply
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xf2ca3c80992b803afd719c3618060f970d198299'
  fn: owner()(address)
  is: '0x8a99ffe6fe2e70188495476e502532d39917544a'
  says: The owner at the block
  for:
  - what
  - evidence-3
  - notes
- id: owner-code
  code: '0x8a99ffe6fe2e70188495476e502532d39917544a'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x8a99ffe6fe2e70188495476e502532d39917544a'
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
  note: "tools/verify_card.py, another model, from --prepare: phase public (slot 6), mint off and 555/555 (slot 9, currentTokenId); recover only in guaranteed/whitelist (KuramaVersePass.sol:61-70); owner setters reopen"
  claims: "59f5b55477ad9463bc889ab95fd4dd6f49b4d5e21fe55e64656c5ea19a525686"
related: []
---

## What happens

KuramaVersePass checks the stored signer's ECDSA signature only in its guaranteed and whitelist phases. It is in the public phase, the mint is off and 555 of 555 are minted. The owner can reopen a signed phase; then mints fail if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [mintKuramaVersePass](https://etherscan.io/address/0xf2ca3c80992b803afd719c3618060f970d198299#code) checks the signature only in the guaranteed or whitelist phase, and mints only while active and within supply.
- [updateMintPhase, setIsMintActive and setMaxSupply](https://etherscan.io/address/0xf2ca3c80992b803afd719c3618060f970d198299#code) reopen it; only the owner can call them, and setSignerAddress replaces the signer.
- The phase is public, the mint is off and 555 are minted of 555; the owner is [0x8a99…544a](https://etherscan.io/address/0x8a99ffe6fe2e70188495476e502532d39917544a), an account without code.

## Reviewer notes

### Mechanism

mintKuramaVersePass (src/KuramaVersePass.sol, line 55) recovers a signer on line 69 and tests it on line 70 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (src/KuramaVersePass.sol, line 142) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the phase (slot 6) is public, so line 61 skips the recovery; isMintActive is false and currentTokenId equals maxSupply, 555 (slot 9, lines 92 and 95). The owner, an account without code that has sent transactions, can call updateMintPhase (line 128), setIsMintActive (line 134) and setMaxSupply (line 138); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the public phase, the paused and sold-out mint, and the owner's setters that reopen it; migration notice and rating stand.
