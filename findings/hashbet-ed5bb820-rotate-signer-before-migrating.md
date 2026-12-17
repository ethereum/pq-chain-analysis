---
id: hashbet-ed5bb820-rotate-signer-before-migrating
format: 2
title: Dice game refuses new bets if its owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner can hand ownership to another
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed5bb8204d60aaea47b2d7e95fce0eb3c47a65a2'
  name: HashBet
  code: verified
  code_url: https://etherscan.io/address/0xed5bb8204d60aaea47b2d7e95fce0eb3c47a65a2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x873f9917f20da8db56cff8810de25f3e149b71f5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a key without real code before moving the owner's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xed5bb8204d60aaea47b2d7e95fce0eb3c47a65a2'
  file: HashBet.sol
  line: 335
  has: require (owner() == ecrecover(signatureHash, 27, r, s), "ECDSA signature is not valid.");
  says: placeBet accepts a bet only when the commit signature recovers to the owner
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xed5bb8204d60aaea47b2d7e95fce0eb3c47a65a2'
  file: HashBet.sol
  lines:
  - 156
  - 159
  has: _owner = newOwner;
  says: transferOwnership, onlyOwner, replaces the owner, which is the bet signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xed5bb8204d60aaea47b2d7e95fce0eb3c47a65a2'
  fn: owner()(address)
  is: '0x873f9917f20da8db56cff8810de25f3e149b71f5'
  says: the owner and bet signer at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x873f9917f20da8db56cff8810de25f3e149b71f5'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x873f9917f20da8db56cff8810de25f3e149b71f5'
  is: 5
  says: the owner has sent 5 transactions
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xed5bb8204d60aaea47b2d7e95fce0eb3c47a65a2'
  is: 0
  says: the game holds no ETH at the block
  for:
  - what
- id: locked
  call: '0xed5bb8204d60aaea47b2d7e95fce0eb3c47a65a2'
  fn: lockedInBets()(uint256)
  is: 0
  says: no open bet locks funds
  for:
  - what
- id: bank
  source: '0xed5bb8204d60aaea47b2d7e95fce0eb3c47a65a2'
  file: HashBet.sol
  line: 360
  has: require (lockedInBets + possibleWinAmount <= address(this).balance, "Unable to accept bet due to insufficient
    funds");
  says: a bet needs the balance to cover its possible win
  for:
  - what
- id: payable
  source: '0xed5bb8204d60aaea47b2d7e95fce0eb3c47a65a2'
  file: HashBet.sol
  line: 322
  has: bool method, bytes32 r, bytes32 s) external payable nonReentrant
  says: the stake arrives with the call, so it is in the balance checked at line 360
  for:
  - what
- id: winformula
  source: '0xed5bb8204d60aaea47b2d7e95fce0eb3c47a65a2'
  file: HashBet.sol
  line: 391
  has: winAmount = (amount - houseEdge) * modulo / realRollEdge;
  says: a bet covering every outcome wins less than its stake
  for:
  - what
- id: receive
  source: '0xed5bb8204d60aaea47b2d7e95fce0eb3c47a65a2'
  file: HashBet.sol
  line: 265
  has: receive() external payable {
  says: anyone can top up the bankroll
  for:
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
- who: r-ed5bb820, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: with no bankroll the game still accepts bets that its stake covers (for example both
    sides of a coin flip, paying 0.99 of the stake), and anyone can fund it, not only the owner. It should say:
    it holds no ETH, so it accepts only bets its stake covers until someone funds its bankroll. (the card was edited
    after this answer)'
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: HashBet placeBet needs the owner''s commit signature; the owner can transferOwnership.
    Corrected after a refuter: it accepts bets their stake covers until someone funds the bankroll. LOW -> INFORMATIONAL.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "79badd0f104a8a47625c76651c3bace18f90cbdb8fec669646723d6b96c46100"
related: []
---

## What happens

This dice game accepts a bet only with the owner's ECDSA signature over its commit. If the owner's account takes real code, new bets fail until ownership moves to another key; an EIP-7702 delegation still works. It holds no ETH, so it takes only bets their stake covers until someone funds it.

## Evidence

- [placeBet](https://etherscan.io/address/0xed5bb8204d60aaea47b2d7e95fce0eb3c47a65a2#code) requires that ecrecover of the commit signature equals owner().
- The [owner](https://etherscan.io/address/0x873f9917f20da8db56cff8810de25f3e149b71f5), an account without code, can call transferOwnership to name a new owner.

## Reviewer notes

### Mechanism

placeBet (HashBet.sol, line 335) hashes commitLastBlock and commit, recovers the signer with ecrecover (v fixed at 27) and requires it to equal owner(). The other guards on the path are nonReentrant, a clean bet slot, modulo, amount and mask ranges, the commit deadline, maxProfit, and the bankroll check of line 360 (lockedInBets plus the possible win must not exceed the balance). There is no ERC-1271 branch. Settlement (settleBet, settleBetUncleMerkleProof) is onlyOwner by direct call, and refundBet is open to anyone after 43,200 blocks, so pending bets still settle or refund if the owner migrates. transferOwnership (lines 156-160, onlyOwner) replaces the owner, which is also the bet signer; an owner with real code can still call it directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the owner: line 335 is the only ecrecover and the source has no isValidSignature.
- Ruled out: a direct path to place a bet without the signature: placeBet is the only function that records a bet.
- Ruled out: a fixed gas amount: the source calls ecrecover as a Solidity builtin, which forwards all gas.
- Ruled out: a path closed for good: the owner is an account without code with nonce 5, and anyone can fund the bankroll through receive().

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
