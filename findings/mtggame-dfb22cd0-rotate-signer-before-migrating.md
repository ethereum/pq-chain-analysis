---
id: mtggame-dfb22cd0-rotate-signer-before-migrating
format: 2
title: MTGGame's signer key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Plays stop if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdfb22cd0447aa9ccf09c5386ff19d5ad035d32bc'
  name: MTGGame
  code: verified
  code_url: https://etherscan.io/address/0xdfb22cd0447aa9ccf09c5386ff19d5ad035d32bc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6d666789fba8b56d33e989bc59f8218253c18e60'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before the signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xdfb22cd0447aa9ccf09c5386ff19d5ad035d32bc'
  file: contracts/MTGGame.sol
  lines:
  - 40
  - 43
  has: return messagehash.toEthSignedMessageHash().recover(signature);
  says: the seed signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-req
  source: '0xdfb22cd0447aa9ccf09c5386ff19d5ad035d32bc'
  file: contracts/MTGGame.sol
  line: 83
  has: require(signerAddress == getSignerAddress(seed, signature), "Invalid signature.");
  says: play requires the recovered address to be the stored signer
  for:
  - evidence-1
  - what
- id: signer
  storage: '0xdfb22cd0447aa9ccf09c5386ff19d5ad035d32bc'
  slot: '0x2'
  is: '0x0000000000000000000000008fd406d0b1a95d52c0e2d85de41e11f5fce94373'
  says: the stored signer is set
  for:
  - what
- id: signer-code
  code: '0x8fd406d0b1a95d52c0e2d85de41e11f5fce94373'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: no1271
  selector: '0xdfb22cd0447aa9ccf09c5386ff19d5ad035d32bc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract never asks a signer through ERC-1271
  for:
  - what
- id: rotate
  source: '0xdfb22cd0447aa9ccf09c5386ff19d5ad035d32bc'
  file: contracts/MTGGame.sol
  lines:
  - 66
  - 68
  has: function setSignerAddress(address signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xdfb22cd0447aa9ccf09c5386ff19d5ad035d32bc'
  fn: owner()(address)
  is: '0x6d666789fba8b56d33e989bc59f8218253c18e60'
  says: the owner is set
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0x6d666789fba8b56d33e989bc59f8218253c18e60'
  is: 104
  says: the owner account has sent transactions
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x6d666789fba8b56d33e989bc59f8218253c18e60'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: chances
  call: '0xdfb22cd0447aa9ccf09c5386ff19d5ad035d32bc'
  fn: totalChancesToWin()(uint256)
  is: '0'
  says: no games are left at the block
  for:
  - evidence-2
  - what
- id: chances-req
  source: '0xdfb22cd0447aa9ccf09c5386ff19d5ad035d32bc'
  file: contracts/MTGGame.sol
  line: 85
  has: require(totalChancesToWin > 0, "No more games.");
  says: play requires games left
  for:
  - evidence-2
  - what
- id: settotal
  source: '0xdfb22cd0447aa9ccf09c5386ff19d5ad035d32bc'
  file: contracts/MTGGame.sol
  lines:
  - 74
  - 76
  has: function setTotalChancesToWin(uint number) external onlyOwner {
  says: the owner can set the number of games left
  for:
  - evidence-2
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
- who: r-dfb22cd0, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: MTG game play needs one stored signer''s ECDSA signature; the live owner can setSignerAddress;
    no games left (dormant). LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "0d30f4443037ade28063233c9c0ba58c93699d98f2e8594d49047dbb53664f66"
related: []
---

## What happens

MTGGame lets a player play only with a seed signed by one stored signer key, checked with ECDSA. If that signer's account takes real code, no play passes; an EIP-7702 delegation keeps working. Today no games are left: the owner can reopen them, and can replace the signer.

## Evidence

- [play](https://etherscan.io/address/0xdfb22cd0447aa9ccf09c5386ff19d5ad035d32bc#code) requires the ECDSA-recovered seed signer to equal the stored signer; the owner sets it with setSignerAddress.
- [play](https://etherscan.io/address/0xdfb22cd0447aa9ccf09c5386ff19d5ad035d32bc#code) also requires games left, which is zero; the owner can raise it with setTotalChancesToWin.

## Reviewer notes

### Mechanism

play (MTGGame.sol, lines 82-104) requires signerAddress == getSignerAddress(seed, signature) (line 83), where getSignerAddress (lines 40-43) recovers an Ethereum signed message over keccak256(seed) with OpenZeppelin ECDSA.recover. The stored signer (slot 2) is 0x8fd406d0..., an account with no code. play then requires a 400-token balance, totalChancesToWin > 0 (line 85), a Merkle proof of the player and a win cap, and burns 400 tokens from the player. totalChancesToWin is 0 at the block, so play reverts today. setSignerAddress and setTotalChancesToWin are onlyOwner (lines 66-76); the owner is an account without code that has sent 104 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the isValidSignature selector is absent from the runtime code.
- Ruled out: a play without a signature: play is the only game function and line 83 is its first require; the owner functions only set parameters.
- Ruled out: an upgrade path: the contract is not a proxy; the signer changes only through setSignerAddress.
- Ruled out: path closed for good: totalChancesToWin is 0, but the owner account is live and setTotalChancesToWin can raise it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
