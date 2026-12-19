---
id: mevprotectedflasharbv1-fe5554ae-fixed-signer
format: 2
title: Arbitrage contract stops if its fixed owner key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the owner moves to real code; the owner key is fixed, so only a new deployment restores
  it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe5554aed1b95c02912738ed81514138f84ab275'
  name: MEVProtectedFlashArbV1
  code: verified
  code_url: https://etherscan.io/address/0xfe5554aed1b95c02912738ed81514138f84ab275#code
  copies: 2
  family: c139499c01bda5c656e923679ad5dea8
  upgradeable: 'no'
  admin: '0xbcee5790cfa19809ee575a8c3b704442e6d52b91'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Deploy a new copy from a key that stays an EOA or a delegation before moving the owner account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfe5554aed1b95c02912738ed81514138f84ab275'
  file: MEVProtectedFlashArbV1.sol
  line: 185
  has: return ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover and nothing else
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xfe5554aed1b95c02912738ed81514138f84ab275'
  file: MEVProtectedFlashArbV1.sol
  line: 166
  has: if (signer != owner) revert InvalidSignature();
  says: the recovered address must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0xfe5554aed1b95c02912738ed81514138f84ab275'
  file: MEVProtectedFlashArbV1.sol
  line: 65
  has: address public immutable owner;
  says: the owner is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xfe5554aed1b95c02912738ed81514138f84ab275'
  file: MEVProtectedFlashArbV1.sol
  line: 98
  has: owner = msg.sender;
  says: the owner is the deployer, set in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-transfer
  selector: '0xfe5554aed1b95c02912738ed81514138f84ab275'
  fn: transferOwnership(address)
  absent: true
  says: the runtime code has no transferOwnership
  for:
  - action
  - justification
  - what
- id: no-setowner
  selector: '0xfe5554aed1b95c02912738ed81514138f84ab275'
  fn: setOwner(address)
  absent: true
  says: the runtime code has no setOwner
  for:
  - action
  - justification
  - what
- id: notpaused
  call: '0xfe5554aed1b95c02912738ed81514138f84ab275'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block
  for:
  - what
- id: unused
  storage: '0xfe5554aed1b95c02912738ed81514138f84ab275'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: slot 2 holds loanActive and activeAsset; activeAsset, which every run that reaches the flash loan sets and
    never clears, is zero
  for:
  - what
- id: owner
  call: '0xfe5554aed1b95c02912738ed81514138f84ab275'
  fn: owner()(address)
  is: '0xbcee5790cfa19809ee575a8c3b704442e6d52b91'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0xbcee5790cfa19809ee575a8c3b704442e6d52b91'
  is: empty
  says: the owner has no code at the block, so it can sign today
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-fe5554ae, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the ''unused'' check reads slot 3, which is activeAmount (zero even after a zero-amount
    run), not loanActive/activeAsset as it says; it should read slot 0x2 (loanActive and activeAsset, never cleared),
    which is zero. The card text and the fixed-signer move stand. (the card was edited after this answer)'
- who: reader-115, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: MEVProtectedFlashArbV1: executeArb requires an ECDSA signature recovered to the immutable owner;
    nothing can replace it. Moved to fixed-signer (PQ-17, INFORMATIONAL). Not paused and never completed a run.
    Correction from the refuter''s objection: the never-run check now reads slot 2 (activeAsset, zero at the block)
    instead of slot 3. The rest held, including the move.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySig (MEVProtectedFlashArbV1.sol:164-166) requires ecrecover to return the immutable owner set at line 98; no setter, no ERC-1271 branch; node shows unpaused, no run completed"
  claims: "7fe6e7b4cfbce5cd2871002186fb6bad64ef46f19c893381c7b8125fd7c12e88"
related: []
---

## What happens

This contract runs flash-loan arbitrage only when its owner signs each run with ECDSA; the owner is set once at deployment. If the owner moves that account to real code, every run is refused; an EIP-7702 delegation keeps working. It is not paused and has never completed a run.

## Evidence

- [executeArb](https://etherscan.io/address/0xfe5554aed1b95c02912738ed81514138f84ab275#code) recovers the signer with ecrecover and refuses any signer but the owner, set once in the constructor.

## Reviewer notes

### Mechanism

executeArb (lines 127-142) is callable only by the stored executor (line 88) and calls _verifySig, which builds an EIP-712 digest, recovers the signer with ecrecover (_recover, line 185) and reverts unless it equals owner (line 166). owner is immutable (line 65), set to the deployer in the constructor (line 98); the runtime code has no transferOwnership or setOwner. setExecutor and pause are owner-only by msg.sender and do not change who signs. At the block owner and executor are the same EOA (no code, nonce 7), the contract is not paused, and the storage slot of activeAsset, written by every run that reaches the flash loan, is zero, so no run has completed.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for an owner with code: _verifySig has none (lines 145-167).
- Ruled out: a direct path: executeArb always calls _verifySig, even when the owner calls it as executor (lines 127-131).
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas (line 185).
- Ruled out: a stored, replaceable key: owner is immutable and no setter exists in the runtime code.
- Ruled out: funds at stake: no ETH held at the block; the code has no function that moves tokens out at all, so migrating locks nothing that is not already locked. Unpriced token balances were not listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
