---
id: blockbeastsgame-a3d7aa85-sender-gas-limits
format: 2
title: BlockBeasts reward claims sent with tight gas limits fail under EIP-8151
status: confirmed
severity: LOW
justification: 'A sender''s gas limit: the recovery gets all remaining gas, and the claim passes with more gas.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa3d7aa85ac01a085d6838845abefc64f28636b4a'
  name: BlockBeastsGame
  code: verified
  code_url: https://etherscan.io/address/0xa3d7aa85ac01a085d6838845abefc64f28636b4a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8a332ae28897374d04d80c9617dd99e46e8fea5a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: 'Re-estimate claimReward gas limits under EIP-8151: a real claim used 3,100 more gas, 2,220 above the limit
  it was sent with.'
evidence_level: executed
checks:
- id: recover
  source: '0xa3d7aa85ac01a085d6838845abefc64f28636b4a'
  file: project/contracts/BlockBeastsGame.sol
  line: 79
  has: if (ECDSA.recover(digest, signature) != rewardSigner) revert InvalidSignature();
  says: claimReward recovers the signer with ECDSA and reverts unless it is the reward signer
  for:
  - evidence-1
  - what
- id: mint-caller
  source: '0xa3d7aa85ac01a085d6838845abefc64f28636b4a'
  file: project/contracts/BlockBeastsGame.sol
  line: 82
  has: token.mint(msg.sender, amount);
  says: a valid claim mints the reward to the player who sends it
  for:
  - what
  - whose
- id: ec-gas
  bytecode: '0xa3d7aa85ac01a085d6838845abefc64f28636b4a'
  has: 6020604051602081039080840390855afa
  says: the recovery is a STATICCALL given GAS, not a fixed amount
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xa3d7aa85ac01a085d6838845abefc64f28636b4a'
  fn: rewardSigner()(address)
  is: '0x8a332ae28897374d04d80c9617dd99e46e8fea5a'
  says: the reward signer at the block is the address recovered in the replayed claim
  for:
  - what
- id: minter
  call: '0xdbec2a27f306c28a7c5ae0ef05d7a83b8b456292'
  fn: minter()(address)
  is: '0xa3d7aa85ac01a085d6838845abefc64f28636b4a'
  says: this contract is the BEAST token's minter at the block
  for:
  - what
- id: tx-ok
  tx: '0xf48860abdb318b68967e356184ec361250b922116c2d0cd8c4c98544c050ea1c'
  to: '0xa3d7aa85ac01a085d6838845abefc64f28636b4a'
  ok: true
  says: the reward claim was sent straight here and succeeded
  for:
  - action
  - evidence-2
  - what
- id: replay-today
  replay: '0xf48860abdb318b68967e356184ec361250b922116c2d0cd8c4c98544c050ea1c'
  run: today
  ok: true
  says: the claim replays as sent under today's rules
  for:
  - action
  - evidence-2
  - what
- id: replay-8151
  replay: '0xf48860abdb318b68967e356184ec361250b922116c2d0cd8c4c98544c050ea1c'
  run: eip8151
  ok: false
  says: the same claim fails under EIP-8151 alone
  for:
  - evidence-2
  - justification
  - what
- id: replay-delegated
  replay: '0xf48860abdb318b68967e356184ec361250b922116c2d0cd8c4c98544c050ea1c'
  run: eip8151_signer_delegated
  ok: false
  says: it fails the same way with the signer delegated, so the gas limit decides it
  for:
  - what
- id: replay-more
  replay: '0xf48860abdb318b68967e356184ec361250b922116c2d0cd8c4c98544c050ea1c'
  run: eip8151_more_gas
  ok: true
  says: with 300,000 more gas the claim passes under EIP-8151
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0xa3d7aa85ac01a085d6838845abefc64f28636b4a'
  fn: paused()(bool)
  is: 'false'
  says: claims are open at the block
  for:
  - notes
- id: reward-token
  call: '0xa3d7aa85ac01a085d6838845abefc64f28636b4a'
  fn: token()(address)
  is: '0xdbec2a27f306c28a7c5ae0ef05d7a83b8b456292'
  says: the reward token
  for:
  - what
- id: reward-symbol
  call: '0xdbec2a27f306c28a7c5ae0ef05d7a83b8b456292'
  fn: symbol()(string)
  is: SNACK
  says: the reward token is SNACK
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a3d7aa85, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the reward token is SNACK (''BlockBeasts Snack''), not BEAST; BEAST is the symbol of
    this contract''s soulbound pet NFT. The sentence should say it mints SNACK rewards. (the card was edited after
    this answer)'
- who: reader-78, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: BlockBeastsGame: a real claimReward (tx 0xf48860ab) succeeds today and reverts when replayed under
    EIP-8151 with its sender''s 75,838 gas limit, and passes with more gas; the recovery gets all remaining gas
    and the reward signer only has a 7702 delegation, so the sender''s limit decides. PQ-18, LOW (kept). Correction
    after the refuter''s objection: the reward token is SNACK (token() 0xdbec2a27, symbol SNACK), not BEAST, the
    pet NFT''s own symbol; new checks reward-token and reward-symbol. The reward signer is also the owner; a rotation
    notice is ruled out here.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and replay re-runs as stated; the pattern and rating follow from them"
  claims: "ba9b5a054403b2261ee2d2dbd4079012be6868367eb94b18935c79be38fa477b"
related: []
---

## What happens

BlockBeastsGame mints SNACK rewards to a player who sends a claim signed by the reward signer, recovered with no fixed gas amount. A real claim sent here succeeds, and runs out of gas under EIP-8151 on its sender's gas limit; with more gas it passes.

## Evidence

- [claimReward](https://etherscan.io/address/0xa3d7aa85ac01a085d6838845abefc64f28636b4a#code) checks the claim against the reward signer with ECDSA, which gives the precompile all remaining gas.
- [A real reward claim](https://etherscan.io/tx/0xf48860abdb318b68967e356184ec361250b922116c2d0cd8c4c98544c050ea1c) succeeds as sent, fails when replayed under EIP-8151, and passes with more gas.

## Reviewer notes

### Mechanism

claimReward (BlockBeastsGame.sol lines 68-84) builds an EIP-712 digest of the caller, runId, amount and deadline, recovers it with OpenZeppelin ECDSA.recover and reverts unless the result is rewardSigner (line 79); it then mints amount BEAST to msg.sender (line 82). ECDSA.recover calls the ecrecover builtin (ECDSA.sol line 190); the only STATICCALL in the runtime code is given GAS (DUP6 GAS STATICCALL), so no gas amount is fixed in the code. At block 26,438,999 rewardSigner and owner are both 0x8a332ae28897374d04d80c9617dd99e46e8fea5a, which holds an EIP-7702 delegation, the address recovered in the replayed transaction; the contract is not paused, and it is the token's minter. Transaction 0xf48860ab (block 26,373,884) from player 0x5b0bb757b0697bddd92baa3ae9bbbe345088bc92 called claimReward directly with a gas limit of 75,838 and used 74,958. The replay's today run succeeds with 74,958; the eip8151 run reverts; the eip8151_signer_delegated run reverts the same way, so the gas limit decides it, not the signer's account; the eip8151_more_gas run (+300,000 gas) succeeds using 78,058, 3,100 more than today and 2,220 above the sender's limit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the only STATICCALL in the runtime code is given GAS.
- Ruled out: a failure from code at the signer: the eip8151_signer_delegated run reverts like the eip8151 run, and the eip8151_more_gas run passes.
- Ruled out: a bundled signed step: the transaction calls claimReward on this contract directly from the player's account; no other signature is checked on the path.
- Ruled out: a closed path: at the block the contract is not paused and the reward signer is set.
- Ruled out: the reward signer's own migration notice (rotate-signer-before-migrating on this address, setRewardSigner lines 121-125 by the owner): a separate issue, not folded here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
