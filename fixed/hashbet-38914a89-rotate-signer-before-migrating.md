---
id: hashbet-38914a89-rotate-signer-before-migrating
format: 2
title: HashBet refuses new bets if its owner's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner can hand ownership to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38914a8907c15569819f9683b46969e4f4d5b96e'
  name: HashBet
  project: hashbet
  code: verified
  code_url: https://etherscan.io/address/0x38914a8907c15569819f9683b46969e4f4d5b96e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xecccb43f75ec3acab285bbad5bab79a8d8e161c2'
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to an account without real code before the owner's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x38914a8907c15569819f9683b46969e4f4d5b96e'
  file: HashBet.sol
  line: 788
  has: require (owner() == ecrecover(signatureHash, 27, r, s), "ECDSA signature is not valid.");
  says: the bet's signature must recover to the owner with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: place
  source: '0x38914a8907c15569819f9683b46969e4f4d5b96e'
  file: HashBet.sol
  line: 382
  has: validateArguments(amount, betMask, modulo, commitLastBlock, commit, isLarger, r, s);
  says: placeBet runs the signature check
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x38914a8907c15569819f9683b46969e4f4d5b96e'
  file: HashBet.sol
  lines:
  - 169
  - 172
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can move ownership, and with it the signing role, to a new address
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x38914a8907c15569819f9683b46969e4f4d5b96e'
  fn: owner()(address)
  is: '0xecccb43f75ec3acab285bbad5bab79a8d8e161c2'
  says: the owner whose key signs bets and who can transfer ownership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xecccb43f75ec3acab285bbad5bab79a8d8e161c2'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xecccb43f75ec3acab285bbad5bab79a8d8e161c2'
  is: 80
  says: the owner has sent 80 transactions
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x38914a8907c15569819f9683b46969e4f4d5b96e'
  is: '10000000000000000'
  says: the contract holds 0.01 ETH
  for:
  - what
- id: locked
  call: '0x38914a8907c15569819f9683b46969e4f4d5b96e'
  fn: lockedInBets()(uint256)
  is: '0'
  says: no possible winnings are locked for open bets
  for:
  - what
  - whose
- id: bankroll
  source: '0x38914a8907c15569819f9683b46969e4f4d5b96e'
  file: HashBet.sol
  line: 304
  has: // Fallback payable function used to top up the bank roll.
  says: plain deposits are the house bankroll
  for:
  - whose
- id: withdraw
  source: '0x38914a8907c15569819f9683b46969e4f4d5b96e'
  file: HashBet.sol
  lines:
  - 361
  - 363
  has: withdrawAmount <= address(this).balance - lockedInBets
  says: the owner can withdraw everything not locked in bets
  for:
  - whose
- id: team
  source: '0x38914a8907c15569819f9683b46969e4f4d5b96e'
  file: HashBet.sol
  line: 590
  has: just contact hashbet support
  says: the verified source names HashBet's support team as the party behind the contract
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-38914a89, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HashBet: placeBet takes a bet only with a signature recovering to owner(); the owner can hand
    the role on with transferOwnership by direct call; no owner path bets for a gambler. PQ-17 migration notice,
    INFORMATIONAL from LOW; project hashbet from the source. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: placeBet requires recovery to owner() (line 788); transferOwnership is direct; lockedInBets 0"
  claims: "d4d720ec65801934b707be83c5c7d2ea29cf6a976b8dd523ec3a0fb679d2298d"
related: []
---

## What happens

HashBet takes a bet only with a commit signed by its owner's key, checked with ECDSA. If the owner's account takes real code, every new bet is refused; an EIP-7702 delegation keeps working. It holds 0.01 ETH of bankroll and no open bets.

## Evidence

- [validateArguments](https://etherscan.io/address/0x38914a8907c15569819f9683b46969e4f4d5b96e#code) requires that the signature recovers to owner(); placeBet calls it.
- [transferOwnership](https://etherscan.io/address/0x38914a8907c15569819f9683b46969e4f4d5b96e#code) lets the owner, an account without code, hand the role to a new key.

## Reviewer notes

### Mechanism

placeBet (line 375) calls validateArguments (line 382), which hashes betMask, modulo, commitLastBlock, commit and isLarger and requires owner() == ecrecover(hash, 27, r, s) (line 788). The owner is the Ownable _owner; transferOwnership (lines 169-172) is onlyOwner and checks msg.sender, not a signature, so the owner can move the role to a fresh key before or even after its account takes real code. settleBet and withdrawFunds are onlyOwner by msg.sender and keep working for an owner with code. refundBet lets a gambler recover an unsettled bet after 43,200 blocks without any signature. At the block the owner 0xecccb43f75ec3acab285bbad5bab79a8d8e161c2 has no code and nonce 80, the contract holds 0.01 ETH and lockedInBets is 0, so no gambler funds are open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or code-size branch for an owner with code: validateArguments has only the ecrecover comparison (line 788).
- Ruled out: a direct path: no function places a bet without the owner's signature; the owner itself cannot place a bet for a gambler.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's builtin, which forwards all gas.
- Ruled out: a signature held by another party and rechecked later: the signed commit is used only at placeBet, and refundBet returns open bets without a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
