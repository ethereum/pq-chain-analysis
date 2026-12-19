---
id: hashbet-877e7d38-rotate-signer-before-migrating
format: 2
title: HashBet stops taking bets if its owner's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the owner moves its account to real code; the owner can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x877e7d38e8164078b919a128e35aff5468c7f0d8'
  name: HashBet
  code: verified
  code_url: https://etherscan.io/address/0x877e7d38e8164078b919a128e35aff5468c7f0d8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0b585cf2711f1711e93cd73e48b1db781909b325'
value:
  usd: 63
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key with transferOwnership before the owner's account takes real code.
evidence_level: source
checks:
- id: placebet
  source: '0x877e7d38e8164078b919a128e35aff5468c7f0d8'
  file: HashBet.sol
  line: 324
  has: function placeBet(uint betMask, uint modulo, uint commitLastBlock, uint commit, bool method, bytes32 r, bytes32
    s) external payable nonReentrant {
  says: placeBet is the payable function that takes a bet
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x877e7d38e8164078b919a128e35aff5468c7f0d8'
  file: HashBet.sol
  line: 337
  has: require (owner() == ecrecover(signatureHash, 27, r, s), "ECDSA signature is not valid.");
  says: placeBet reverts unless the ECDSA signer of the commit is the current owner
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: rotate
  source: '0x877e7d38e8164078b919a128e35aff5468c7f0d8'
  file: HashBet.sol
  lines:
  - 156
  - 160
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can set a new owner, which replaces the key placeBet checks
  for:
  - action
  - evidence-3
  - justification
- id: owner
  call: '0x877e7d38e8164078b919a128e35aff5468c7f0d8'
  fn: owner()(address)
  is: '0x0b585cf2711f1711e93cd73e48b1db781909b325'
  says: the owner, and so the commit signer, is 0x0b58...b325
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x0b585cf2711f1711e93cd73e48b1db781909b325'
  is: empty
  says: the owner has no code at the block, so its signatures still recover
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x0b585cf2711f1711e93cd73e48b1db781909b325'
  is: 294
  says: the owner key has sent 294 transactions, so it is live
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x877e7d38e8164078b919a128e35aff5468c7f0d8'
  is: '34862000000000000'
  says: the contract holds 0.034862 ETH
  for:
  - what
- id: locked
  call: '0x877e7d38e8164078b919a128e35aff5468c7f0d8'
  fn: lockedInBets()(uint256)
  is: '0'
  says: no possible winnings are locked for open bets
  for:
  - what
  - whose
- id: bankroll
  source: '0x877e7d38e8164078b919a128e35aff5468c7f0d8'
  file: HashBet.sol
  lines:
  - 263
  - 266
  has: // Fallback payable function used to top up the bank roll.
  says: ETH sent without a bet is the house bankroll
  for:
  - what
  - whose
- id: withdraw
  source: '0x877e7d38e8164078b919a128e35aff5468c7f0d8'
  file: HashBet.sol
  lines:
  - 309
  - 313
  has: function withdrawFunds(address payable beneficiary, uint withdrawAmount) external onlyOwner {
  says: the owner withdraws whatever is not locked in open bets
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-877e7d38, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification/what: the card speaks as if the game runs (''Works until...''), but no bets in
    90 days and last recoveries in 2022; it should state the dormancy (the live owner can restart it)'
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HashBet dice game: placeBet takes a bet only on a commit whose ECDSA signer equals owner(), no
    ERC-1271; the owner (a live account without code, 294 transactions) hands the role to a new key with transferOwnership.
    A migration notice: INFORMATIONAL PQ-17 (was LOW), impact liveness; 0.035 ETH of operator bankroll, no winnings
    locked. Refuter''s objection (card should call the game dormant) not upheld: no pause, phase or other guard
    stops a bet at the block, inactivity is not a state the card must state, and the card''s activity line already
    shows 0 transactions in 90 days. No edit.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: placeBet requires owner() == ecrecover (HashBet.sol:337), transferOwnership (156-160) rotates it, and the node shows owner 0x0b58...b325 codeless, nonce 294, lockedInBets 0"
  claims: "51ead02bdeaa078c47234bfdc9fb14a2f4a5c8607ce6088924dc621d90337269"
related: []
---

## What happens

HashBet, a dice game, takes a bet only with a commit signed by the owner's key. If the owner's account takes real code, every new bet is refused; an EIP-7702 delegation keeps working. It holds 0.035 ETH of bankroll and no winnings are locked for open bets.

## Evidence

- [placeBet](https://etherscan.io/address/0x877e7d38e8164078b919a128e35aff5468c7f0d8#code) requires the ECDSA signer of the commit to equal owner().
- [The owner](https://etherscan.io/address/0x0b585cf2711f1711e93cd73e48b1db781909b325) is an account without code that has sent 294 transactions.
- [transferOwnership](https://etherscan.io/address/0x877e7d38e8164078b919a128e35aff5468c7f0d8#code) lets the owner name a new owner, whose key then signs the commits.

## Reviewer notes

### Mechanism

placeBet (lines 324-337) checks the bet inputs and the commit's expiry, hashes uint40(commitLastBlock) and commit, and requires owner() == ecrecover(hash, 27, r, s); the recovery is the precompile with all gas. There is no other way to place a bet: the fallback and receive functions only add to the bankroll. The signer is therefore the Ownable owner, stored in the contract and replaceable by the owner through transferOwnership (lines 156-160). The owner at the block is 0x0b58...b325, an account without code with nonce 294, so its key is live. If that account takes real code, ecrecover no longer returns it and every placeBet reverts; the owner-only functions (settleBet, withdrawFunds, kill, transferOwnership) take a direct call and do not need a signature. Gamblers refund an unsettled bet themselves after 43,200 blocks without a signature (refundBet, lines 547-556). lockedInBets is 0 at the block, so no winnings are locked for open bets.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: placeBet compares the ecrecover result with owner() directly (line 337) and has no other branch.
- Ruled out: a direct path that places a bet without the owner's signature: the only payable entry points besides placeBet are fallback and receive, which only add to cumulativeDeposit (lines 264-269).
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's builtin, which forwards all gas; the dossier lists no replays.
- Ruled out: a signature another party already holds and relies on: the commit is checked in the same call that takes the bet, so it is not rechecked later.
- Ruled out: copies: the dossier lists no other address with this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
