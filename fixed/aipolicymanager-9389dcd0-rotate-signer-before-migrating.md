---
id: aipolicymanager-9389dcd0-rotate-signer-before-migrating
format: 2
title: KAIRO fee policy updates stop if the AI signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can name a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  name: AIPolicyManager
  project: kairo
  code: verified
  code_url: https://etherscan.io/address/0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3#code
  copies: 2
  family: 1fd1bc47b8be41891d293443b476b337
  upgradeable: 'no'
  admin: '0x33f74bd972305fb8fe0f8b778cd92018be250c35'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Install a new AI signer with setAiSigner before the current signer key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  file: src/AIPolicyManager.sol
  has: address recovered = policyId.recover(signature);
  says: submitPolicy recovers the signer of the policy digest with ECDSA
  line: 125
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  file: src/AIPolicyManager.sol
  has: if (recovered != aiSigner) revert InvalidSignature();
  says: submitPolicy reverts unless the recovered address is the stored aiSigner
  line: 126
  for:
  - evidence-1
  - justification
  - what
- id: pending
  source: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  file: src/AIPolicyManager.sol
  has: pendingPolicy = policy;
  says: an accepted policy becomes the pending policy and the nonce goes up by one
  lines:
  - 128
  - 131
  for:
  - what
- id: activate
  source: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  file: src/AIPolicyManager.sol
  has: activePolicy = pendingPolicy;
  says: after the delay anyone can make the pending policy the active one
  lines:
  - 136
  - 147
  for:
  - what
- id: fees
  source: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  file: src/AIPolicyManager.sol
  has: 'return isBuy ? activePolicy.buyHookFeeBps : activePolicy.sellHookFeeBps;'
  says: hookFeeBps and lpFeePips answer from the active policy unless paused
  lines:
  - 150
  - 158
  for:
  - what
- id: setter
  source: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  file: src/AIPolicyManager.sol
  has: function setAiSigner(address signer) external onlyOwner {
  says: setAiSigner, owner only, stores any nonzero new signer
  lines:
  - 102
  - 106
  for:
  - action
  - evidence-1
  - justification
- id: onlyowner
  source: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  has: revert OwnableUnauthorizedAccount(_msgSender());
  says: owner-only functions revert for any caller but the owner
  lines:
  - 63
  - 67
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: if (signer == address(0)) {
  says: a zero recovery is returned as an invalid signature
  lines:
  - 190
  - 193
  for:
  - justification
  - what
- id: ecdsa-throw
  source: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature
  lines:
  - 273
  - 277
  for:
  - what
- id: init-nonce
  source: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  file: src/AIPolicyManager.sol
  has: nextNonce = 1;
  says: the constructor sets the next nonce to 1
  line: 99
  for:
  - what
- id: inc-nonce
  source: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  file: src/AIPolicyManager.sol
  has: nextNonce += 1;
  says: submitPolicy is the only place the nonce goes up
  line: 131
  for:
  - what
- id: pause
  source: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  file: src/AIPolicyManager.sol
  has: function setEmergencyPaused(bool paused) external onlyOwner {
  says: setEmergencyPaused, owner only, sets the emergency pause on or off and nothing else
  lines:
  - 114
  - 117
  for:
  - what
- id: pause-fee
  source: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  file: src/AIPolicyManager.sol
  has: if (emergencyPaused || activePolicy.mode == Mode.Paused) return 0;
  says: while the emergency pause is on, hookFeeBps returns zero for buys and sells
  line: 151
  for:
  - what
- id: pause-lp
  source: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  file: src/AIPolicyManager.sol
  has: if (emergencyPaused || activePolicy.mode == Mode.Paused) return 3_000;
  says: while the emergency pause is on, lpFeePips returns 3,000
  line: 156
  for:
  - what
- id: init-policy
  source: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  file: src/AIPolicyManager.sol
  has: activePolicy = Policy({
  says: the constructor sets the default active policy; activatePolicy (line 142) is the only other write to it
  line: 85
  for:
  - what
- id: team
  source: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  file: src/AIPolicyManager.sol
  has: // https://www.kairo-agent.com/
  says: the verified source names the KAIRO project
  line: 11
  for:
  - project
- id: owner
  call: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  fn: owner()(address)
  is: '0x33f74Bd972305Fb8fe0F8b778Cd92018be250C35'
  says: the owner is 0x33f74bd9
  for:
  - action
  - justification
- id: signer
  call: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  fn: aiSigner()(address)
  is: '0x33f74Bd972305Fb8fe0F8b778Cd92018be250C35'
  says: the stored AI signer is the owner's own address, 0x33f74bd9
  for:
  - action
  - what
- id: owner-code
  code: '0x33f74bd972305fb8fe0f8b778cd92018be250c35'
  is: empty
  says: 'the owner and signer account has no code: a plain key'
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x33f74bd972305fb8fe0f8b778cd92018be250c35'
  is: 13
  says: the owner has sent 13 transactions by block 26,438,999
  for:
  - action
  - justification
- id: owner-nonce-deploy
  nonce: '0x33f74bd972305fb8fe0f8b778cd92018be250c35'
  is: 4
  at: 25430488
  says: the owner had sent 4 at the deployment block, so 9 since
  for:
  - notes
- id: before
  code: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  is: empty
  at: 25430487
  says: no code at block 25,430,487
  for:
  - notes
- id: deployed
  code: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  is: contract
  at: 25430488
  says: the contract exists from block 25,430,488
  for:
  - notes
- id: next-nonce
  call: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  fn: nextNonce()(uint256)
  is: '1'
  says: 'the next nonce is still 1: no policy has been accepted'
  for:
  - what
- id: paused
  call: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  fn: emergencyPaused()(bool)
  is: 'false'
  says: the emergency pause is off
  for:
  - what
- id: fee-buy
  call: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  fn: hookFeeBps(bool)(uint16)
  args:
  - 'true'
  is: '50'
  says: the hook fee on buys is 50 basis points
  for:
  - what
- id: fee-sell
  call: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  fn: hookFeeBps(bool)(uint16)
  args:
  - 'false'
  is: '200'
  says: the hook fee on sells is 200 basis points
  for:
  - what
- id: fee-lp
  call: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  fn: lpFeePips()(uint24)
  is: '3000'
  says: the LP fee is 3,000 pips
  for:
  - what
- id: sim-live
  call: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  data: '0x00414e2100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000bb8000000000000000000000000000000000000000000000000000000000000003200000000000000000000000000000000000000000000000000000000000000c8000000000000000000000000000000000000000000000000000000000000012c00000000000000000000000000000000000000000000000000000000000007080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000ffffffffffffffff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000041791051df7a950a7e180da6f8423e27aa3d32c052b1d4827a13f8f5474563b2d056396b9cc44254a485ea9376dd4e474cf7b30546c2215ec3c5f673aa01d631a61c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000007087e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: '0x3d2612c563545c9865fc2945c03ae9ecbcbfa6ae82f6e3312ba9dc05811a8145'
  says: 'with a test key installed as signer, a policy it signs is accepted today: the path is open'
  for:
  - notes
- id: sim-wrong
  call: '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  data: '0x00414e2100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000bb8000000000000000000000000000000000000000000000000000000000000003200000000000000000000000000000000000000000000000000000000000000c8000000000000000000000000000000000000000000000000000000000000012c00000000000000000000000000000000000000000000000000000000000007080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000ffffffffffffffff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000041791051df7a950a7e180da6f8423e27aa3d32c052b1d4827a13f8f5474563b2d056396b9cc44254a485ea9376dd4e474cf7b30546c2215ec3c5f673aa01d631a61c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: the same policy signed by a key that is not the stored signer reverts with InvalidSignature
  for:
  - notes
- id: hook-pm
  call: '0xf2ed615091a43e077b45c7654ca7916ab139d0c4'
  fn: policyManager()(address)
  is: '0x9389dcD09ea5eEb2DD7bf94390C41c133dC16eB3'
  says: KAIRO's AIBuybackHook names this contract its policy manager
  for:
  - evidence-2
  - what
- id: hook-lp
  source: '0xf2ed615091a43e077b45c7654ca7916ab139d0c4'
  file: src/AIBuybackHook.sol
  has: uint24 fee = IAIPolicyManager(policyManager).lpFeePips();
  says: the hook sets each swap's LP fee from this contract
  line: 156
  for:
  - evidence-2
  - what
- id: hook-fee
  source: '0xf2ed615091a43e077b45c7654ca7916ab139d0c4'
  file: src/AIBuybackHook.sol
  has: uint16 feeBps = IAIPolicyManager(policyManager).hookFeeBps(isBuy);
  says: the hook takes its vault fee on each swap at this contract's rate
  line: 174
  for:
  - evidence-2
  - what
- id: hook-init
  call: '0xf2ed615091a43e077b45c7654ca7916ab139d0c4'
  fn: poolInitialized()(bool)
  is: 'true'
  says: the hook's pool is initialized
  for:
  - notes
- id: hook-buys
  call: '0xf2ed615091a43e077b45c7654ca7916ab139d0c4'
  fn: buyCount()(uint256)
  is: '1'
  says: the hook has recorded one buy
  for:
  - notes
- id: hook-sells
  call: '0xf2ed615091a43e077b45c7654ca7916ab139d0c4'
  fn: sellCount()(uint256)
  is: '0'
  says: the hook has recorded no sell
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: tok
  call: '0x3a11f397a1f7f92f38ea1ae6c1bea8ba0546f91c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3'
  is: '0'
  says: the contract holds none of the KAIRO token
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
- who: r-9389dcd0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AIPolicyManager 0x9389dcd0 (KAIRO). submitPolicy recovers the policy signer with OZ ECDSA.recover
    (line 125) and reverts unless it equals the stored aiSigner (line 126). Accepted policies become active via
    activatePolicy, and AIBuybackHook 0xf2ed6150 reads hookFeeBps and lpFeePips on every swap. setEmergencyPaused
    (owner only, lines 114-117) is the only unsigned change: while it is on, vault fees are zero and the LP fee
    is 3,000 (lines 151, 156). Owner and aiSigner are both 0x33f74bd9, a plain key with no code (nonce 13 at block
    26438999). Live: the pause is off and nextNonce=1, so no policy has been accepted and the default fees apply.
    Under EIP-8151 a zero recovery reverts, so new policies stop until the owner runs setAiSigner. The contract
    holds no ETH and no KAIRO. INFORMATIONAL PQ-17, liveness, whose null. A refuter objected; the author corrected
    the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks establish a live ECDSA-only policy path, owner-controlled signer rotation, and hook use; no alternative policy submission or duplicate covers it."
  claims: "f8585b1ac08fddb10ec303aed2e65372d60614c3f6fa9e3156a8299a9db94c69"
related: []
---

## What happens

KAIRO's buyback hook takes swap fees from this contract: as set by policies one stored AI signer key signs, or, while the owner pauses, no vault fee and a 3,000 LP fee. No policy accepted yet; fees are the defaults. If the key's account takes real code, new policies fail; EIP-7702 delegation works.

## Evidence

- [submitPolicy](https://etherscan.io/address/0x9389dcd09ea5eeb2dd7bf94390c41c133dc16eb3#code) recovers the signer by ECDSA and reverts unless it is the stored aiSigner; owner-only setAiSigner replaces it.
- [AIBuybackHook](https://etherscan.io/address/0xf2ed615091a43e077b45c7654ca7916ab139d0c4#code) sets each swap's LP fee and vault fee from this contract's lpFeePips and hookFeeBps.

## Reviewer notes

### Mechanism

submitPolicy (lines 119-134) validates the policy's bounds, expiry and nonce, recovers the signer of policyDigest with OpenZeppelin ECDSA.recover (line 125) and reverts with InvalidSignature unless it equals the stored aiSigner (line 126). An accepted policy becomes pending and nextNonce rises (lines 128-131); after minActivationDelay anyone calls activatePolicy (lines 136-147). hookFeeBps and lpFeePips answer from the active policy (lines 150-158), and KAIRO's AIBuybackHook 0xf2ed6150 reads both on every swap (hook lines 156, 174). Under EIP-8151 a signer with real code makes ecrecover return zero; ECDSA.recover turns a zero recovery into ECDSAInvalidSignature (lines 190-193, 273-277), so submitPolicy reverts and the active policy stays. setAiSigner (lines 102-106, onlyOwner) installs a new signer. At block 26,438,999 the owner and the aiSigner are the same codeless account 0x33f74bd9, which has sent 9 transactions since deployment at block 25,430,488. nextNonce is 1, so no policy has been accepted; the pause is off. Simulated at the block: with a test key installed as signer, its signed policy is accepted; signed by another key it reverts with InvalidSignature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: submitPolicy compares only the ECDSA recovery with aiSigner (lines 125-126).
- Ruled out: a direct path for the same act: no function sets the policy without the signature; setEmergencyPaused (lines 114-117) only pauses, zeroing hook fees, which is a different act (pause).
- Ruled out: a dead owner or an already-migrated key: the owner and signer account has no code and has sent transactions since deployment (owner-code, owner-nonce, owner-nonce-deploy).
- Ruled out: a closed path: the pause is off and a test key's policy is accepted in simulation at the block (paused, sim-live).
- Ruled out: a break with nobody migrating: the recovery is Solidity's ecrecover with no gas limit (ECDSA line 190).
- Ruled out: funds held: the contract holds no ETH and none of the KAIRO token (eth, tok).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
