---
id: tokenbridge-051f1d88-snark-proof-release
format: 2
title: Linea's token bridge releases tokens on messages a BN254 proof admits
status: confirmed
severity: MEDIUM
justification: A forged proof and the operator key release every token, uncapped; the fix needs a new proof system and verifier.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-14
block: 26628000
contract:
  address: "0x051f1d88f0af5763fb888ec4378b4d8b29ea3319"
  name: "TokenBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x051f1d88f0af5763fb888ec4378b4d8b29ea3319#code
  proxy_of: "0xf0e003f0de2d583ae28fa8cbf66aa096cdace3ff"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xf5058616517c068c7b8c7ebc69ff636ade9066d6"
value:
  usd: 9215682
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Set a post-quantum verifier for each of LineaRollup's proof types through the timelock, and unset the BN254 ones.
evidence_level: source
sources:
- who: "skylenet:T-01a2743f-0a8a-75df-9f09-68ee665f7a32"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: completeBridging accepts only LineaRollup delivering from the L2 bridge (TokenBridgeBase 336-337) and pays from its balance (364); roots come from finalizeBlocks after a 0x08 verifier"
  claims: "e9c2e1e8062004437c4d457c5d6fd3883ef13f95f03e3bdb3c6cf680c17fdb7f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok. In my own fork run a false root released all 69.2 billion LINEA at once. Value and rating unchanged; quote and pool depth agree with the study's price files."
  claims: "58d1cd5e22944221c02a2855e9565a034dcf3c2949dd9a3a03d67a10b997f6d6"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok. The quoter pays 6.7 WETH for all the bridge's LINEA. Same amount as the balance check; the pool is the factory's for that pair and fee. Rest unchanged since my last reading."
  claims: "698e3d2ab655dff24622b9a34ce27d01b57c9465f6a4e82b375bd21602f9295e"
related:
- plonkverifierfull-0b3943f4-bn254-plonk-proof
- plonkverifierfull-1d930e3f-plonk-verifier-bn254
- linearollup-d19d4b5d-snark-proof-release
checks:
- id: complete-guard-service
  source: "0xf0e003f0de2d583ae28fa8cbf66aa096cdace3ff"
  file: src/bridging/token/TokenBridgeBase.sol
  line: 336
  has: onlyMessagingService
  says: completeBridging runs only when the message service calls it
  for: [what, evidence-1]
- id: complete-guard-sender
  source: "0xf0e003f0de2d583ae28fa8cbf66aa096cdace3ff"
  file: src/bridging/token/TokenBridgeBase.sol
  line: 337
  has: onlyAuthorizedRemoteSender
  says: and only for a message whose L2 sender is the bridge's counterpart
  for: [what, evidence-1]
- id: complete-pay
  source: "0xf0e003f0de2d583ae28fa8cbf66aa096cdace3ff"
  file: src/bridging/token/TokenBridgeBase.sol
  line: 364
  has: IERC20Upgradeable(_nativeToken).safeTransfer(_recipient, _amount);
  says: a token native to Ethereum is paid out of the bridge's own balance
  for: [what, evidence-1]
- id: deposit
  source: "0xf0e003f0de2d583ae28fa8cbf66aa096cdace3ff"
  file: src/bridging/token/TokenBridgeBase.sol
  line: 276
  has: IERC20Upgradeable(_token).safeTransferFrom(msg.sender, escrowAddress, _amount);
  says: the tokens it holds are pulled from users who bridge them to Linea
  for: [whose]
- id: service
  call: "0x051f1d88f0af5763fb888ec4378b4d8b29ea3319"
  fn: messageService()(address)
  is: "0xd19d4b5d358258f05d7b411e21a1460d11b0876f"
  says: the bridge's message service is LineaRollup
  for: [what, evidence-1]
- id: remote
  call: "0x051f1d88f0af5763fb888ec4378b4d8b29ea3319"
  fn: remoteSender()(address)
  is: "0x353012dc4a9a6cf55c941badc267f82004a8ceb9"
  says: the authorized L2 sender
  for: [notes]
- id: rollup-impl
  storage: "0xd19d4b5d358258f05d7b411e21a1460d11b0876f"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000052b73d934e9412045bf731574463fd026d74645"
  says: LineaRollup runs the implementation whose source is cited
  for: [notes]
- id: claim-root
  source: "0x052b73d934e9412045bf731574463fd026d74645"
  file: src/messaging/l1/L1MessageService.sol
  line: 108
  has: revert L2MerkleRootDoesNotExist();
  says: the rollup delivers a message only against a recorded root
  for: [what, evidence-2]
- id: claim-proof
  source: "0x052b73d934e9412045bf731574463fd026d74645"
  file: src/messaging/l1/L1MessageService.sol
  line: 135
  has: revert InvalidMerkleProof();
  says: and only with a Merkle proof against that root
  for: [what, evidence-2]
- id: roots
  source: "0x052b73d934e9412045bf731574463fd026d74645"
  file: src/rollup/LineaRollupBase.sol
  line: 487
  has: _addL2MerkleRoots(_finalizationData.l2MerkleRoots, _finalizationData.l2MerkleTreesDepth);
  says: roots are recorded by finalizeBlocks
  for: [what, evidence-2]
- id: finalize-guard
  source: "0x052b73d934e9412045bf731574463fd026d74645"
  file: src/rollup/LineaRollupBase.sol
  line: 363
  has: onlyRole(OPERATOR_ROLE)
  says: finalizeBlocks runs only for the operator
  for: [what, justification]
- id: verify-revert
  source: "0x052b73d934e9412045bf731574463fd026d74645"
  file: src/rollup/LineaRollupBase.sol
  line: 741
  has: revert InvalidProof();
  says: a proof the verifier rejects reverts the finalization
  for: [what, evidence-2]
- id: verifier-0
  call: "0xd19d4b5d358258f05d7b411e21a1460d11b0876f"
  fn: verifiers(uint256)(address)
  args: [0]
  is: "0x0b3943f4b1397c7a9f268d8b84f127a78c66414c"
  says: proof type 0's verifier
  for: [evidence-2]
- id: verifier-1
  call: "0xd19d4b5d358258f05d7b411e21a1460d11b0876f"
  fn: verifiers(uint256)(address)
  args: [1]
  is: "0x1d930e3fac9fbc7026ec17962d2f57d558d37532"
  says: proof type 1's verifier
  for: [evidence-2]
- id: pairing-0
  bytecode: "0x0b3943f4b1397c7a9f268d8b84f127a78c66414c"
  has: "60085afa"
  says: the type-0 verifier calls the BN254 pairing precompile 0x08
  for: [what, evidence-2]
- id: pairing-1
  bytecode: "0x1d930e3fac9fbc7026ec17962d2f57d558d37532"
  has: "60085afa"
  says: the type-1 verifier calls the BN254 pairing precompile 0x08
  for: [what, evidence-2]
- id: limit-eth-only
  source: "0x052b73d934e9412045bf731574463fd026d74645"
  file: src/security/limiting/RateLimiter.sol
  line: 61
  has: if (_usedAmount != 0) {
  says: the rollup's rate limit counts only ETH, so a token release carrying no ETH is not limited
  for: [justification, evidence-3]
- id: setter-role
  call: "0xd19d4b5d358258f05d7b411e21a1460d11b0876f"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x32937fd5162e282df7e9a14a5073a2425321c7966eaf70ed6c838a1006d84c4c", "0xd6b95c960779c72b8c6752119849318e5d550574"]
  is: true
  says: the timelock holds LineaRollup's verifier-setter role
  for: [evidence-3, justification, action]
- id: timelock-delay
  call: "0xd6b95c960779c72b8c6752119849318e5d550574"
  fn: getMinDelay()(uint256)
  is: 0
  says: the timelock has no minimum delay
  for: [evidence-3, justification]
- id: timelock-proposer
  call: "0xd6b95c960779c72b8c6752119849318e5d550574"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x892bb7eed71efb060ab90140e7825d8127991dd3"]
  is: true
  says: the Safe proposes to the timelock
  for: [justification, action]
- id: safe-threshold
  call: "0x892bb7eed71efb060ab90140e7825d8127991dd3"
  fn: getThreshold()(uint256)
  is: 5
  says: the Safe needs 5 signatures
  for: [justification]
- id: operator-role
  call: "0xd19d4b5d358258f05d7b411e21a1460d11b0876f"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929", "0x52ff08f313a00a54e3beffb5c4a7f7446efb6754"]
  is: true
  says: this account holds the operator role
  for: [what, justification]
- id: operator-eoa
  code: "0x52ff08f313a00a54e3beffb5c4a7f7446efb6754"
  is: empty
  says: the operator is a plain ECDSA account
  for: [what, justification]
- id: sell-linea
  call: "0xb27308f9f90d607463bb33ea1bebb41c27ce5ab6"
  fn: "quoteExactInputSingle(address,address,uint24,uint256,uint160)(uint256)"
  args: ["0x1789e0043623282d5dcc7f213d703c6d8bafbb04", "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", 10000, "69228131836498681979778850567", 0]
  at: 26700000
  is: "6706321771603966904"
  says: "Uniswap v3's 1% pool 0x7bd14d4230cca852e40d45537f58988314cfcbf1 would pay 6.7 WETH for all of that LINEA"
  for: [notes]
- id: unpriced-linea
  call: "0x1789e0043623282d5dcc7f213d703c6d8bafbb04"
  fn: "balanceOf(address)(uint256)"
  args: ["0x051f1d88f0af5763fb888ec4378b4d8b29ea3319"]
  at: 26700000
  is: "69228131836498681979778850567"
  says: "at block 26,700,000 it holds 69,228,131,836.50 LINEA"
  for: [what, notes]
---

## What happens

This bridge pays out Ethereum tokens, 69 billion LINEA among them, on messages from LineaRollup. The rollup delivers messages proven against roots that a BN254 PLONK proof admitted. With the setup secret a quantum computer recovers and the operator's key, a false root releases every token here.

## Evidence

- [completeBridging](https://etherscan.io/address/0xf0e003f0de2d583ae28fa8cbf66aa096cdace3ff#code) accepts only LineaRollup as caller and the L2 bridge as sender, then transfers the token from its own balance.
- [LineaRollup](https://etherscan.io/address/0x052b73d934e9412045bf731574463fd026d74645#code) delivers a message only against a root its proof admitted; both [proof](https://etherscan.io/address/0x0b3943f4b1397c7a9f268d8b84f127a78c66414c#code) [verifiers](https://etherscan.io/address/0x1d930e3fac9fbc7026ec17962d2f57d558d37532#code) end in a BN254 pairing call.
- The rollup's 10,000 ETH daily limit counts ETH only, so tokens leave uncapped; a [timelock](https://etherscan.io/address/0xd6b95c960779c72b8c6752119849318e5d550574) with no delay sets the verifiers.

## Reviewer notes

### Mechanism

A withdrawal from Linea reaches this bridge as an L2 message: claimMessageWithProof on LineaRollup (L1MessageService lines 108 and 135) checks a Merkle proof against a root recorded by finalizeBlocks (LineaRollupBase line 487), and calls this bridge with the L2 sender set. completeBridging (TokenBridgeBase lines 326-340) requires msg.sender to be the message service (line 336, MessageServiceBase line 49) and the message's sender to be remoteSender (line 337, MessageServiceBase line 63), then pays a token native to Ethereum from its balance (line 364); a bridged token is minted instead. finalizeBlocks runs only for the operator (line 363) and reverts unless the proof type's verifier accepts (line 741). Both verifiers are gnark PLONK over BN254 ending in one call to precompile 0x08. The rate limiter skips zero-value claims (RateLimiter line 61), and token messages carry no ETH. A quantum computer that derives the setup trapdoor and also signs as the operator (a plain account) finalizes a false root with a message from the L2 bridge's address and takes every token. Fix path: the timelock 0xd6b95c96 (delay 0, proposer a 5-of-9 Safe) holds LineaRollup's VERIFIER_SETTER_ROLE; the switch is a setting, but the fix is a new proof system, prover and verifier deployment first, so it rates MEDIUM by the fix. The bridge's own proxy admin is 0xf5058616, the same as LineaRollup's. The tokens here are users': bridging pulls them from the sender (line 276). Against a classical attacker who breaks BN254 but not secp256k1, the operator's ECDSA key remains a second barrier: only the operator finalizes.

### Checks

- Every read is at block 26,628,000: messageService and remoteSender, LineaRollup's implementation slot, verifiers(0) and verifiers(1) and their 0x08 pairing call bytes, the setter and operator roles, the timelock's delay and proposer, the Safe's threshold, the operator's code.
- The scaffold values the bridge at $9,215,682 in 17 priced tokens, no ETH.
- Not read: the remote sender's code on L2 (another chain).
- The bridge's 69.2 billion LINEA have no approved price and are not in the value. Uniswap's pool 0x7bd14d42 would have paid 6.7 WETH for all of them; other pools aren't counted.

### History

- 2026-12-14: filed at block 26,628,000 for #2599 (validity rollups' escrows); the verifiers are carded.
- 2026-12-14: re-rated LOW to MEDIUM by the lead's ruling on #2599 (comment 7698819590): rate by the fix; the setter only switches to a verifier that needs a new proof system, prover and deployment first (step 3).
- 2026-12-14: confirmed on #2632: the deposit path checked for whose; rating MEDIUM as the lead ruled on #2599.
- 2026-12-26: unpriced tokens named for #5394; value unchanged.
