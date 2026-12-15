---
id: arcanaprime-25174a08-entry-by-own-signature-only
format: 2
title: Arcana public mint refuses buyers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A buyer loses the public mint only by moving its own account to real code first.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25174a08c0161bcfebcb02b40df3e21e7f71ed07'
  name: ArcanaPrime
  code: verified
  code_url: https://etherscan.io/address/0x25174a08c0161bcfebcb02b40df3e21e7f71ed07#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6e6ee71cfcece2b4da61c9fd34c1a101a4976b15'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before reopening the public mint, tell buyers that accounts with real code cannot use it; EIP-7702 delegations
  still can.
evidence_level: source
checks:
- id: sig
  source: '0x25174a08c0161bcfebcb02b40df3e21e7f71ed07'
  file: src/ArcanaPrime.sol
  line: 338
  has: if (msg.sender != _hash.toEthSignedMessageHash().recover(v, r, s)) revert SignedHashMismatched();
  says: mintPublic reverts unless the signature recovers to the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: hash
  source: '0x25174a08c0161bcfebcb02b40df3e21e7f71ed07'
  file: src/ArcanaPrime.sol
  line: 336
  has: if (_hash != keccak256(abi.encodePacked(msg.sender, _quantity, _nonce))) revert HashMismatched();
  says: the signed hash covers the caller, the quantity and the nonce
  for:
  - evidence-1
  - justification
  - what
- id: gasall
  source: '0x25174a08c0161bcfebcb02b40df3e21e7f71ed07'
  file: lib/solady/src/utils/ECDSA.sol
  line: 124
  has: gas(), // Amount of gas left for the transaction.
  says: the recovery forwards all remaining gas to the precompile
  for:
  - what
- id: no1271
  selector: '0x25174a08c0161bcfebcb02b40df3e21e7f71ed07'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: paused
  call: '0x25174a08c0161bcfebcb02b40df3e21e7f71ed07'
  fn: paused()(bool)
  is: true
  says: minting is paused at the block
  for:
  - what
- id: phase
  call: '0x25174a08c0161bcfebcb02b40df3e21e7f71ed07'
  fn: currentPhase()(uint8)
  is: 0
  says: the mint phase is CLOSED at the block
  for:
  - what
- id: pause-set
  source: '0x25174a08c0161bcfebcb02b40df3e21e7f71ed07'
  file: src/ArcanaPrime.sol
  lines:
  - 183
  - 185
  has: function togglePause(bool _state) external payable onlyOwner {
  says: the owner can lift the pause
  for:
  - action
  - what
- id: phase-set
  source: '0x25174a08c0161bcfebcb02b40df3e21e7f71ed07'
  file: src/ArcanaPrime.sol
  lines:
  - 204
  - 206
  has: currentPhase = uint8(Phases.PUBLIC);
  says: the owner's setCurrentPhase can open the public phase
  for:
  - action
  - what
- id: owner
  call: '0x25174a08c0161bcfebcb02b40df3e21e7f71ed07'
  fn: owner()(address)
  is: '0x6e6ee71cfcece2b4da61c9fd34c1a101a4976b15'
  says: the owner at the block
  for:
  - action
  - what
- id: owner-eoa
  nonce: '0x6e6ee71cfcece2b4da61c9fd34c1a101a4976b15'
  min: 122
  says: the owner is an account that has sent transactions
  for:
  - action
  - what
- id: owner-code
  code: '0x6e6ee71cfcece2b4da61c9fd34c1a101a4976b15'
  is: empty
  says: the owner's account has no code at the block
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-25174a08, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: refuter agrees: mintPublic needs the buyer''s own signature, no direct path; PQ-21 INFORMATIONAL,
    sale dormant but reopenable by the owner'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPublic requires a signature recovering to the caller (src/ArcanaPrime.sol:338) with no ERC-1271 path; paused and CLOSED at the block, reopenable by the code-less owner via togglePause and setCurrentPhase."
  claims: "5e379ad6f62b88db52dfa171673f5c0185ef6d701892ca202f420c93d86e3530"
related: []
---

## What happens

Arcana's public mint needs the buyer's own signature, which must recover to the caller. The sale is paused and closed at this block; the owner can reopen it. A buyer whose account takes real code can no longer mint there; an EIP-7702 delegation keeps working.

## Evidence

- [mintPublic](https://etherscan.io/address/0x25174a08c0161bcfebcb02b40df3e21e7f71ed07#code) reverts unless the ECDSA signature recovers to the caller.

## Reviewer notes

### Mechanism

mintPublic (src/ArcanaPrime.sol, lines 325-351) requires tx.origin == msg.sender (line 332), an unused nonce, _hash == keccak256(msg.sender, quantity, nonce) (line 336), and that the eth-signed hash recovers with Solady ECDSA.recover to msg.sender (line 338), then mints to the caller. Solady's recover forwards all gas to the precompile (ECDSA.sol line 124), so no fixed gas amount is involved. There is no ERC-1271 path. The function is gated by isNotPaused and isMintOpen(PUBLIC); at the block paused() is true and currentPhase() is 0 (CLOSED). The owner, an account without code with nonce 122, can call togglePause (lines 183-185) and setCurrentPhase (lines 191-207) to reopen it. Under EIP-8141 an account with real code is tx.origin of its own frame transaction and passes line 332, then fails at line 338.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored signer key (the row's old issue): the recovered address is compared with msg.sender, not with a stored value (line 338).
- Ruled out: a fixed gas amount: Solady's recover passes gas() to the precompile (ECDSA.sol line 124).
- Ruled out: a direct mint for the public: the list mints need a Merkle proof and run in other phases; only the owner's mintWarChestReserve mints without a signature.
- Ruled out: an ERC-1271 path: the code has no isValidSignature selector.
- Ruled out: closed for good: the owner account has no code and has sent 122 transactions, and can unpause and set the phase.
- Ruled out: copies: the code-copy table lists only this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
