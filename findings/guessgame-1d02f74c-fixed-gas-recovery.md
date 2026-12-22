---
id: guessgame-1d02f74c-fixed-gas-recovery
format: 2
title: GuessGame players can lose a stake if the oracle leaves its proof cold
status: confirmed
severity: CRITICAL
justification: The player cannot warm the oracle callback. A failed proof leaves the stake for the owner.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d02f74ca991e415916afab11c4d853784df8d9e'
  name: GuessGame
  code: verified
  code_url: https://etherscan.io/address/0x1d02f74ca991e415916afab11c4d853784df8d9e#code
  copies: 2
  family: 9b92410f0fb30b924d7631e90b2d0bc2
  upgradeable: 'no'
  admin: '0xfb359080c0646c0f522fce38654dc99dad18e8b9'
value:
  usd: 0
  whose: mixed
  basis: held
activity: {}
impact: funds-loss
unfixed: third-party
action: Keep betting closed until the oracle warms every proof signer in each settlement transaction.
evidence_level: source
checks:
- id: amended-cost
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: A recovery costs 3,000 gas when warm and 5,900 when cold. The sender warms addresses in that transaction.
  for: [what, justification, action, notes]
- id: callback-sender
  source: '0x1d02f74ca991e415916afab11c4d853784df8d9e'
  file: GuessGame.sol
  line: 1512
  has: require(msg.sender == oraclize_cbAddress());
  says: Only the oracle callback address can settle a bet.
  for: [what, justification, action, evidence-2, notes]
- id: session-proof
  source: '0x1d02f74ca991e415916afab11c4d853784df8d9e'
  file: GuessGame.sol
  line: 1225
  has: if (!verifySig(sha256(tosign1), sig1, sessionPubkey)) {
  says: The proof checks the session signature before it can succeed.
  for: [what, notes]
- id: proof-error
  source: '0x1d02f74ca991e415916afab11c4d853784df8d9e'
  file: GuessGame.sol
  line: 1181
  has: return 2;
  says: A proof that does not verify returns code 2.
  for: [what, notes]
- id: pay-player
  source: '0x1d02f74ca991e415916afab11c4d853784df8d9e'
  file: GuessGame.sol
  line: 1534
  has: query.user.transfer(prize);
  says: The player is paid only after the proof requirement.
  for: [what, justification, evidence-2, notes]
- id: fixed-gas
  source: '0x1d02f74ca991e415916afab11c4d853784df8d9e'
  file: GuessGame.sol
  line: 1273
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the signature precompile a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: fixed-gas-bytecode
  bytecode: '0x1d02f74ca991e415916afab11c4d853784df8d9e'
  has: 60006001610bb8f1
  says: the deployed code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: callback-proof
  source: '0x1d02f74ca991e415916afab11c4d853784df8d9e'
  file: GuessGame.sol
  lines:
  - 1511
  - 1518
  has: require(oraclize_randomDS_proofVerify__returnCode(
  says: the callback that settles a bet reverts unless the randomness proof passes
  for:
  - evidence-2
  - what
- id: withdraw
  source: '0x1d02f74ca991e415916afab11c4d853784df8d9e'
  file: GuessGame.sol
  lines:
  - 1672
  - 1675
  has: function withdraw(uint amount) external onlyOwner {
  says: the owner can withdraw any amount of ETH the contract holds
  for:
  - action
  - evidence-2
  - what
  - whose
- id: owner-deposit
  source: '0x1d02f74ca991e415916afab11c4d853784df8d9e'
  file: GuessGame.sol
  line: 1479
  has: if (msg.sender == owner) return;
  says: the owner's ETH sent to play stays as the game's bankroll
  for:
  - whose
- id: play-balance
  source: '0x1d02f74ca991e415916afab11c4d853784df8d9e'
  file: GuessGame.sol
  line: 1481
  has: address(this).balance >= maxPrize + valueReserved
  says: a player's bet is accepted only while the balance covers the top prize
  for:
  - whose
- id: no-proxy
  storage: '0x1d02f74ca991e415916afab11c4d853784df8d9e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x1d02f74ca991e415916afab11c4d853784df8d9e'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: owner
  call: '0x1d02f74ca991e415916afab11c4d853784df8d9e'
  fn: owner()(address)
  is: '0xfb359080c0646c0f522fce38654dc99dad18e8b9'
  says: the owner at the block
  for:
  - action
- id: owner-nonce
  nonce: '0xfb359080c0646c0f522fce38654dc99dad18e8b9'
  is: 36
  says: the owner is an account that has sent transactions
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1d02f74ca991e415916afab11c4d853784df8d9e'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - what
- id: oraclize-a-12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first known Oraclize callback sender's count at block 12,000,000
  for:
  - what
- id: oraclize-a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'the same count at the block: it sent nothing since'
  for:
  - what
- id: oraclize-b-13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second known Oraclize callback sender's count in August 2021
  for:
  - what
- id: oraclize-b-14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: oraclize-b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'the same count at the block: it sent nothing since January 2022'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-1d02f74c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: GuessGame (verified): each signature check in the Oraclize proof gives the precompile a constant
    3,000 gas (line 1273, same in bytecode), so under EIP-8151 no bet settles; no proxy, upgrade or setting. PQ-14
    CRITICAL, re-rated from MEDIUM. Holds 0 ETH, all 6 past bets settled; funds-loss because no refund exists and
    a stake leaves only through the owner''s withdraw. Oracle dormant, connector can register senders. Refuter agreed;
    no corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: fixed-gas and fixed-gas-bytecode confirm the literal 3,000-gas call to precompile 0x01; callback-proof, withdraw, no-proxy and no-upgrade settle the consequence and no update path (PQ-14)."
  claims: "bd2d37beeff48c43265699f74d240e93d88cec7b52c3f7cd614ac189ae3adba1"
- who: "vs77bb:bc-359c56e1-feab-522e-aa5b-67ecb16b0717, Grok 4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only the oracle can settle a bet, and a cold 3,000-gas proof pays the player nothing while the owner can withdraw."
  claims: "db73257c6a3d7fe56cb49530968a23210a00abec9bce385f05a0af933cf4ed95"
related: []
---

## What happens

Only Oraclize can settle a bet, and the player cannot warm that transaction. The proof check has 3,000 gas, enough warm but not 5,900 cold. A failed proof pays nothing, and the owner can withdraw the stake. It holds no ETH; known senders have been silent since early 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x1d02f74ca991e415916afab11c4d853784df8d9e#code) calls the signature precompile with a constant 3,000 gas.
- [__callback](https://etherscan.io/address/0x1d02f74ca991e415916afab11c4d853784df8d9e#code) reverts unless the proof passes, and the owner can withdraw without a proof.

## Reviewer notes

### Mechanism

play takes a bet and asks Oraclize for a proof (GuessGame.sol 1478-1481). Only the callback address can settle it (1512). The proof checks the session signature (1225) and compares the recovered address with the expected key (1138-1143) through a fixed 3,000-gas call (1273). The amended schedule is 3,000 warm and 5,900 cold, so a cold signer can make that call fail and return proof code 2 (1180-1182). The callback then reverts before the player is paid (1513-1534). The player cannot submit this transaction or warm its signers. The oracle can retry once those addresses are warm; a vouch does not raise the gas cap. There is no player refund. The owner can withdraw the balance (1672-1675), including a stake the failed settlement did not pay.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a closed path: the contract holds 0 ETH, so play reverts on its balance check today, but the owner (a live EOA, nonce 36) can refill it through play, so the path can reopen.
- Ruled out: a handled failure: the precompile call's success flag is not used to fall back; verifySig compares the stale output and returns false.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-17: Kept because the player cannot warm the oracle callback. A warm recovery fits the fixed gas budget.
