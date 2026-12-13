---
id: signedexclusiveswap-550cfe12-rotate-signer-before-migrating
format: 2
title: Signed-swap pools stop if their controller key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the controller key's account takes real code; the owner can set a new controller first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x550cfe1292d0d9c0d28f232b3f42edb4439b1d09'
  name: SignedExclusiveSwap
  code: verified
  code_url: https://etherscan.io/address/0x550cfe1292d0d9c0d28f232b3f42edb4439b1d09#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7711c84f1c679e97d316076a715622ca68e04ec5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1977
impact: liveness
action: Set a new pool controller with setPoolController before the current controller key's account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa-branch
  source: '0x550cfe1292d0d9c0d28f232b3f42edb4439b1d09'
  file: src/types/controllerAddress.sol
  lines:
  - 21
  - 24
  has: return ECDSA.recover(digest, signature) == ControllerAddress.unwrap(controller);
  says: a controller flagged as a plain key is checked by ECDSA recovery only; others by ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: eoa-flag
  source: '0x550cfe1292d0d9c0d28f232b3f42edb4439b1d09'
  file: src/types/controllerAddress.sol
  lines:
  - 11
  - 15
  has: result := iszero(shr(159, controller))
  says: the plain-key flag is bit 159 of the controller address being zero
  for:
  - what
- id: validate
  source: '0x550cfe1292d0d9c0d28f232b3f42edb4439b1d09'
  file: src/extensions/SignedExclusiveSwap.sol
  lines:
  - 364
  - 369
  has: revert InvalidSignature();
  says: a swap reverts unless the pool controller's signature is valid
  for:
  - what
- id: no-direct-swap
  source: '0x550cfe1292d0d9c0d28f232b3f42edb4439b1d09'
  file: src/extensions/SignedExclusiveSwap.sol
  lines:
  - 128
  - 130
  has: revert SwapMustHappenThroughForward();
  says: a swap not made through the signed forward always reverts
  for:
  - what
- id: set-controller
  source: '0x550cfe1292d0d9c0d28f232b3f42edb4439b1d09'
  file: src/extensions/SignedExclusiveSwap.sol
  lines:
  - 203
  - 211
  has: '_setPoolState({poolId: poolId, state: _getPoolState(poolId).withController(controller)});'
  says: the owner can replace a pool's controller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x550cfe1292d0d9c0d28f232b3f42edb4439b1d09'
  fn: owner()(address)
  is: '0x7711c84f1c679e97d316076a715622ca68e04ec5'
  says: the owner that can set a new controller
  for:
  - action
  - evidence-3
  - justification
- id: safe-threshold
  call: '0x7711c84f1c679e97d316076a715622ca68e04ec5'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs two signatures
  for:
  - evidence-3
- id: safe-version
  call: '0x7711c84f1c679e97d316076a715622ca68e04ec5'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe 1.4.1
  for:
  - evidence-3
- id: pool-state
  storage: '0x550cfe1292d0d9c0d28f232b3f42edb4439b1d09'
  slot: '0x158035970f75e9e11b86d8f6ac43e95d8c3b4a88faa1e77b41570ea0b8430360'
  is: '0x4f2826f91f74c315aac59eb091c4178f913d03126afd0e1f3333333333333333'
  says: the pool's state word holds controller 0x4f2826f91f74c315aac59eb091c4178f913d0312 in its top 160 bits
  for:
  - evidence-2
- id: tx-latest
  tx: '0xa0a34f713ed3bd53217c19d4925aeff96a9d6d78cd303eb16eb685701efc11d7'
  ok: true
  says: a recent swap that recovered this controller succeeded
  to: '0x50c4e75a512f2a14a7b304787adf79c4531a5909'
  for:
  - evidence-2
- id: signer-code
  code: '0x4f2826f91f74c315aac59eb091c4178f913d0312'
  is: empty
  says: the controller key's account has no code at the block
  for:
  - evidence-2
- id: tx-log
  logs: '0x550cfe1292d0d9c0d28f232b3f42edb4439b1d09'
  topic: '0xd59d72ec6d1bba1eef52ec72bd29117451b6c411faada758fdea78bf56a87648'
  from: 26351030
  to: 26351030
  has: 4f2826f91f74c315aac59eb091c4178f913d0312
  says: in that swap's block this contract logged the pool state with controller 0x4f28...0312
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-550cfe12, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: the study''s replay of tx 0x1cd34c13... with the no-code controller reverts under
    EIP-8151 alone, so it does not break only on migration; the card should not say ''only'', and a rated finding
    for what breaks at activation (tight gas) is missing; evidence-2: the ''latest swaps'' link points to a tx at
    block 26,351,030, near the start of the window, not a latest swap (last recovery at block 26,438,969) (the card
    was edited after this answer)'
- who: reader-57, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SignedExclusiveSwap (verified, an Ekubo extension): swaps in its pools go only through handleForwardData
    with the pool controller''s signature; a controller marked as a plain key is checked by ECDSA alone (controllerAddress.sol
    lines 17-25). Re-rated LOW to INFORMATIONAL, PQ-17: swaps stop only if the controller key (0x4f2826f9, no code,
    nonce 0, read for one pool) takes real code, and the owner, a Safe 1.4.1 with threshold 2 of 5, can set a new
    controller with setPoolController first. Refuter''s objections resolved: the tight replay of 0x1cd34c13 that
    reverts under EIP-8151 is sent to its sender''s own EIP-7702 account, which calls this contract among others,
    and this contract passes all gas to the recovery, so the break belongs to that account (recorded in ruled_out;
    see this address''s sender-gas-limits row); the evidence link was relabelled from ''latest swaps'' to the swap''s
    block. Resubmitted and accepted.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: controllerAddress.sol 21-24: plain-key controller checked by ECDSA only; beforeSwap reverts; setPoolController onlyOwner Safe 2-of-5"
  claims: "289848b6302369fde04d7481518f0c94a55eed28c9e8983ee2165028c550c013"
related: []
---

## What happens

Swaps in this extension's pools go only through a call that carries the pool controller's signature. A controller marked as a plain key is checked by ECDSA alone; if that account takes real code, swaps stop until the owner sets a new controller. An EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x550cfe1292d0d9c0d28f232b3f42edb4439b1d09#code) checks a plain-key controller with ECDSA only, and lets the owner replace it with setPoolController.
- The pool used in [a swap at block 26,351,030](https://etherscan.io/tx/0xa0a34f713ed3bd53217c19d4925aeff96a9d6d78cd303eb16eb685701efc11d7) is controlled by key 0x4f2826f91f74c315aac59eb091c4178f913d0312, which has no code.
- The [owner](https://etherscan.io/address/0x7711c84f1c679e97d316076a715622ca68e04ec5) is a Safe 1.4.1 with five owners and a threshold of two.

## Reviewer notes

### Mechanism

handleForwardData (lines 232-248) decodes the swap, its signed meta and signature, and calls _validateSignature with the pool's stored state; beforeSwap reverts (lines 128-130), so swaps must come through this forward. _validateSignature (lines 357-371) reverts InvalidSignature unless state.controller().isSignatureValid(digest, signature). isSignatureValid (controllerAddress.sol lines 17-25) uses ECDSA.recover and compares with the controller when bit 159 of the controller address is zero (isEoa, lines 11-15), and ERC-1271 otherwise. Solady ECDSA.recover forwards all gas to the precompile and reverts when it returns nothing (ECDSA.sol lines 68-74), so under EIP-8151 a controller with real code fails every swap. The controller sits in the top 160 bits of the pool's state word (storage slot = pool id); setPoolController (lines 203-211, onlyOwner) replaces it. Because the branch is chosen by the address's top bit, a migrated controller whose address has bit 159 zero can never be asked through ERC-1271: the owner must name a different key, or a contract at an address with that bit set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the current controller: its address 0x4f28... has bit 159 zero, so isSignatureValid takes the ECDSA branch (controllerAddress.sol lines 11-15, 21-22).
- Ruled out: an unset key: the pool state at the block holds controller 0x4f2826f91f74c315aac59eb091c4178f913d0312, an account with no code and nonce 0.
- Ruled out: a dead owner: owner() is a Safe 1.4.1 proxy with five owners and threshold two, so setPoolController can be called.
- Ruled out: a gas amount fixed in this contract: ECDSA.recover passes gas() to the precompile (ECDSA.sol line 70).
- Ruled out: the replay of 0x1cd34c131ea011c2e13b826e4f2025893b0d9530d9f52b5f2dbad2e75c6c2bdb reverts under EIP-8151 alone (today 549,410 gas, EIP-8151 618,350; the sender's limit is 634,476). The transaction is sent by 0x80be1fb4ae258de2215dc301f855200fa4592ae6 to itself; no more-gas run is listed, so its cause is not measured here. This contract fixes no gas amount; if the cause is the sender's limit, that card belongs to the sender's account, not to this notice.
- Ruled out: a direct swap path without the signature: beforeSwap always reverts (lines 128-130). Liquidity positions still update (lines 133-138), so liquidity providers are not locked out.
- Ruled out: a break with nobody migrating: the dossier's tight replay of 0x1cd34c13 reverts under EIP-8151, but that transaction is sent to its sender's own EIP-7702 account 0x80be...2ae6, which calls this contract among other calls, and this contract passes all remaining gas to the recovery; the gas-limit question belongs to that account (this address's sender-gas-limits row).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
