---
id: signedexclusiveswap-55b703ee-rotate-signer-before-migrating
format: 2
title: Ekubo signed-swap pool controller must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Swaps stop once the controller's account takes real code; the owner Safe can set a new controller
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x55b703eed01b35641963da2fb2e14885993605a3'
  name: SignedExclusiveSwap
  project: ekubo
  code: verified
  code_url: https://etherscan.io/address/0x55b703eed01b35641963da2fb2e14885993605a3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7711c84f1c679e97d316076a715622ca68e04ec5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6134
impact: liveness
action: Set a new pool controller with setPoolController before the current controller's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x55b703eed01b35641963da2fb2e14885993605a3'
  file: src/types/controllerAddress.sol
  lines:
  - 21
  - 24
  has: return ECDSA.recover(digest, signature) == ControllerAddress.unwrap(controller);
  says: a plain-key controller's signature is recovered with ECDSA and compared with the controller; others are
    asked through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: iseoa
  source: '0x55b703eed01b35641963da2fb2e14885993605a3'
  file: src/types/controllerAddress.sol
  line: 13
  has: result := iszero(shr(159, controller))
  says: a controller is treated as a plain key when bit 159 of its address is 0
  for:
  - what
- id: swapsig
  source: '0x55b703eed01b35641963da2fb2e14885993605a3'
  file: src/extensions/SignedExclusiveSwap.sol
  lines:
  - 206
  - 208
  has: _validateSignature(poolId, meta, minBalanceUpdate, signature, state);
  says: every forwarded swap checks the pool controller's signature
  for:
  - justification
  - what
- id: onlyforward
  source: '0x55b703eed01b35641963da2fb2e14885993605a3'
  file: src/extensions/SignedExclusiveSwap.sol
  lines:
  - 96
  - 99
  has: revert SwapMustHappenThroughForward();
  says: a swap not forwarded through this extension reverts
  for:
  - what
- id: rotate
  source: '0x55b703eed01b35641963da2fb2e14885993605a3'
  file: src/extensions/SignedExclusiveSwap.sol
  lines:
  - 163
  - 171
  has: function setPoolController(PoolKey memory poolKey, ControllerAddress controller) external onlyOwner
  says: the owner can replace a pool's controller
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x55b703eed01b35641963da2fb2e14885993605a3'
  fn: owner()(address)
  args: []
  is: '0x7711c84f1c679e97d316076a715622ca68e04ec5'
  says: the owner at the block
  for:
  - action
  - justification
- id: safe
  call: '0x7711c84f1c679e97d316076a715622ca68e04ec5'
  fn: getThreshold()(uint256)
  args: []
  is: '2'
  says: the owner is a live multisig with threshold 2
  for:
  - action
- id: pool
  storage: '0x55b703eed01b35641963da2fb2e14885993605a3'
  slot: '0x9efd723a29a4e7f40c955f7b968144a5e2a7261a4a0f1573fbb0e2653600e4a4'
  is: '0x4f2826f91f74c315aac59eb091c4178f913d03126ae545870000000000000000'
  says: the pool's stored controller is 0x4f2826f91f74c315aac59eb091c4178f913d0312, with bit 159 clear
  for:
  - evidence-2
  - what
- id: ctrlcode
  code: '0x4f2826f91f74c315aac59eb091c4178f913d0312'
  is: empty
  says: the controller has no code at the block
  for:
  - evidence-2
  - what
- id: team
  source: '0x55b703eed01b35641963da2fb2e14885993605a3'
  file: src/extensions/SignedExclusiveSwap.sol
  line: 1
  has: ekubo-license-v1.eth
  says: the verified source carries Ekubo's license
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-55b703ee, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: tx 0xb8671f2a... is a position withdrawal with fee collection (Positions.withdraw),
    not a swap, and checks no signature; the card should cite a real signed forwarded swap on this pool or drop
    the bullet (the card was edited after this answer)'
- who: reader-56, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x55b703ee is Ekubo''s SignedExclusiveSwap extension (verified): beforeSwap always reverts, so
    swaps go only through a forwarded call that needs a signature from the pool''s stored controller; a controller
    whose top address bit is clear is checked with Solady ECDSA, others through ERC-1271. The live pool''s controller
    0x4f28…0312 is a plain key with no code, so if that account takes real code, swaps on its pool stop until the
    owner (a 2-of-5 Safe 1.4.1) sets a new controller address with setPoolController. PQ-17, INFORMATIONAL (re-rated
    from LOW). Refuter objected that evidence-2 cited transaction 0xb8671f2a as a swap while it is a liquidity withdrawal;
    reader''s correction: that bullet now cites the controller key itself (storage and code checks), and the transaction
    and its log check are dropped.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: all claims settled: swaps need the stored controller's ECDSA signature (controllerAddress.sol:21-24, SignedExclusiveSwap.sol:208), controller 0x4f28\u20260312 is codeless, setPoolController rotates it"
  claims: "a4cd23fc69739dfcc2f423cf6b732de0dcfa1ee29aea86e17019a78e66e462b8"
related: []
---

## What happens

Swaps in this extension's pools go through a forwarded call that needs a signature from the pool's controller. The live pool's controller is a plain key checked with ECDSA; if that account takes real code, its signatures stop counting and swaps stop. An EIP-7702 delegation keeps working.

## Evidence

- [isSignatureValid](https://etherscan.io/address/0x55b703eed01b35641963da2fb2e14885993605a3#code) recovers a plain-key controller's signature with ECDSA; setPoolController, owner only, replaces the controller.
- The live pool's stored controller, [0x4f28…0312](https://etherscan.io/address/0x4f2826f91f74c315aac59eb091c4178f913d0312), is a plain key with no code.

## Reviewer notes

### Mechanism

beforeSwap always reverts (SignedExclusiveSwap.sol line 98), so swaps happen only through Core's forward into handleForwardData, which calls _validateSignature (line 208) on the pool's stored controller. isSignatureValid (controllerAddress.sol lines 21-24) uses ECDSA.recover and compares with the controller when bit 159 of the controller is 0, and asks ERC-1271 otherwise. Solady recover calls the precompile with all gas. The pool 0x9efd...e4a4 stores controller 0x4f2826f91f74c315aac59eb091c4178f913d0312: bit 159 is 0, no code, nonce 0 (signs off chain). setPoolController (lines 163-171, onlyOwner) replaces the controller; the owner is a Safe 1.4.1 with threshold 2 of 5 owners. Because the type is the address's top bit, the same address 0x4f28... cannot be switched to the ERC-1271 branch: a new controller address is needed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for this controller: the ERC-1271 branch applies only to controller addresses with bit 159 set; 0x4f28... has it clear (controllerAddress.sol line 13).
- Ruled out: a fixed gas amount: Solady ECDSA.recover calls the precompile with gas() (ECDSA.sol line 70).
- Ruled out: a direct swap without signature: beforeSwap reverts (line 98).
- Ruled out: an unreachable setter: owner() is a Safe 1.4.1 with threshold 2 and five owners at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
