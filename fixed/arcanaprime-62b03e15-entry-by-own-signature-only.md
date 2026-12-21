---
id: arcanaprime-62b03e15-entry-by-own-signature-only
format: 2
title: ArcanaPrime public mint refuses buyers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a buyer that moves its account to real code loses the public mint; tokens already minted are
  unaffected.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x62b03e15d415df18beb0602b4f5b0c9d0e0611cd'
  name: ArcanaPrime
  code: verified
  code_url: https://etherscan.io/address/0x62b03e15d415df18beb0602b4f5b0c9d0e0611cd#code
  copies: 2
  family: a9c6cdb9d01b6043b96574c695c85d5a
  upgradeable: 'no'
  admin: '0xcf6175a7cbc90df488fab534f346b00807a87268'
value:
  usd: 18
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Mint in the public phase before moving the buying account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x62b03e15d415df18beb0602b4f5b0c9d0e0611cd'
  file: src/ArcanaPrime.sol
  line: 281
  has: if (msg.sender != ecrecover(message, v, r, s)) revert SignedHashMismatched();
  says: mintPublic reverts unless the ECDSA signature recovers to the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: hash
  source: '0x62b03e15d415df18beb0602b4f5b0c9d0e0611cd'
  file: src/ArcanaPrime.sol
  lines:
  - 275
  - 277
  has: abi.encodePacked(msg.sender, _quantity, _nonce)
  says: the signed hash binds the caller, the quantity and a nonce
  for:
  - what
- id: mint
  source: '0x62b03e15d415df18beb0602b4f5b0c9d0e0611cd'
  file: src/ArcanaPrime.sol
  lines:
  - 270
  - 294
  has: _mint(msg.sender, _quantity);
  says: mintPublic mints new tokens to the caller after the signature check
  for:
  - action
  - evidence-1
  - justification
- id: paused
  call: '0x62b03e15d415df18beb0602b4f5b0c9d0e0611cd'
  fn: paused()(bool)
  is: 'true'
  says: the mint is paused at the block
  for:
  - evidence-2
  - what
- id: phase
  call: '0x62b03e15d415df18beb0602b4f5b0c9d0e0611cd'
  fn: currentPhase()(uint256)
  is: '0'
  says: the current phase is CLOSED
  for:
  - evidence-2
  - what
- id: pauseset
  source: '0x62b03e15d415df18beb0602b4f5b0c9d0e0611cd'
  file: src/ArcanaPrime.sol
  lines:
  - 161
  - 163
  has: function togglePause(bool _state) external payable onlyOwner {
  says: only the owner sets the pause
  for:
  - evidence-2
  - what
- id: phaseset
  source: '0x62b03e15d415df18beb0602b4f5b0c9d0e0611cd'
  file: src/ArcanaPrime.sol
  lines:
  - 169
  - 185
  has: function setCurrentPhase(uint index) external payable onlyOwner {
  says: only the owner sets the phase, including PUBLIC
  for:
  - evidence-2
  - what
- id: owner
  call: '0x62b03e15d415df18beb0602b4f5b0c9d0e0611cd'
  fn: owner()(address)
  is: '0xcf6175a7cbc90df488fab534f346b00807a87268'
  says: the owner at the block
  for:
  - what
- id: ownernonce
  nonce: '0xcf6175a7cbc90df488fab534f346b00807a87268'
  is: 5
  says: the owner is an account that has sent transactions
  for:
  - what
- id: ownercode
  code: '0xcf6175a7cbc90df488fab534f346b00807a87268'
  is: empty
  says: the owner has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-62b03e15, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Arcana Prime: mintPublic needs the caller''s own ECDSA signature, no stored signer and no ERC-1271;
    other mints are different acts. Moved to entry-by-own-signature-only, PQ-21, INFORMATIONAL; paused, the live
    owner can reopen. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPublic requires recovery to msg.sender (line 281), no 1271; paused and phase closed, owner setters; owner live"
  claims: "8f8a6cde99468398cb363cf83ede6b4ebe9c8878d41e98abca20b78346ff82b2"
related: []
---

## What happens

ArcanaPrime's public mint accepts a buyer only with an ECDSA signature that recovers to the caller itself. A buyer whose account has real code can no longer mint there; an EIP-7702 delegation keeps working. The sale is paused and closed; its owner, a live key, can reopen it.

## Evidence

- [mintPublic](https://etherscan.io/address/0x62b03e15d415df18beb0602b4f5b0c9d0e0611cd#code) mints only when the ECDSA signature recovers to the caller, with no ERC-1271 path.
- [paused and currentPhase](https://etherscan.io/address/0x62b03e15d415df18beb0602b4f5b0c9d0e0611cd#readContract) read true and 0 (closed); the owner sets both with togglePause and setCurrentPhase.

## Reviewer notes

### Mechanism

mintPublic (src/ArcanaPrime.sol, lines 270-295) requires tx.origin == msg.sender (271), checks that _hash is keccak256(msg.sender, quantity, nonce) (275-277), wraps it as an eth_sign message and reverts unless ecrecover returns msg.sender (281), then takes 0.08 ETH per token and mints to the caller (294). There is no ERC-1271 branch. Under EIP-8151 ecrecover returns nothing for an account with real code, so such a caller always reverts with SignedHashMismatched. The modifiers isNotPaused and isMintOpen(Phases.PUBLIC) gate it; at the block paused() is true and currentPhase() is 0 (CLOSED). togglePause (161-163) and setCurrentPhase (169-185) are onlyOwner; owner() is 0xcf6175a7cbc90df488fab534f346b00807a87268, an account with no code and nonce 5, so the sale can be reopened. totalSupply() is 512, the war chest reserve (217-219); no public mint has happened.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a direct call doing the same act: mintArcanaList, mintAspirantList and mintAllianceList need a Merkle proof against an owner-set list and run only in their own phases (224, 239, 255), so they are not the public mint.
- Ruled out: the tx.origin == msg.sender gate (271): under EIP-8141 an account with code sends its own frame transaction and is tx.origin, so the signature check is what refuses it.
- Ruled out: an ERC-1271 path: mintPublic has none (270-295).
- Ruled out: path closed for good: the owner is a live account (no code, nonce 5) and can unpause and open the public phase.
- Ruled out: the old row's stored-signer claim: no stored signer exists; the recovered address is compared with msg.sender (281), so this is entry by own signature, not a key to rotate.
- Ruled out: the family's second address (another code hash, 0xcf81cb74...) is not named in the dossier; its address and state were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
