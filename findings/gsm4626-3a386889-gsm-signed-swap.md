---
id: gsm4626-3a386889-gsm-signed-swap
format: 2
title: GHO USDC stability module accepts old ECDSA keys for signed swaps
status: confirmed
severity: MEDIUM
justification: Forged signed swaps spend what migrated accounts approved; its admin, a payload executor, can upgrade it.
category: quantum-exposure
pattern: PQ-2
study:
as_of: 2026-12-16
block: 26640000
contract:
  address: "0x3a3868898305f04bec7fea77becff04c13444112"
  name: "Gsm4626"
  project: aave
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3a3868898305f04bec7fea77becff04c13444112#code
  proxy_of: "0x320be97b4d10b6d20a05cae53a479fa2a0187e8e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x51bbc06d0032f8fea31f4f7a39e369c5e282cc21"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the module to ask ERC-1271 first for originators with code, or to verify a post-quantum scheme.
evidence_level: source
checks:
- id: buy-check
  source: '0x320be97b4d10b6d20a05cae53a479fa2a0187e8e'
  file: Gsm.sol
  line: 158
  has: SignatureChecker.isValidSignatureNow(originator, digest, signature),
  says: buyAssetWithSig accepts the swap when the signature checks out for the originator named in the call
  for: [what, evidence-1]
- id: sell-check
  source: '0x320be97b4d10b6d20a05cae53a479fa2a0187e8e'
  file: Gsm.sol
  line: 195
  has: SignatureChecker.isValidSignatureNow(originator, digest, signature),
  says: sellAssetWithSig makes the same check for its originator
  for: [what, evidence-1]
- id: ecdsa-first
  source: '0x320be97b4d10b6d20a05cae53a479fa2a0187e8e'
  file: SignatureChecker.sol
  lines: [30, 32]
  has: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature); if (error == ECDSA.RecoverError.NoError && recovered == signer) { return true;
  says: the checker accepts an ECDSA signature of the originator before it asks the account
  for: [what, evidence-1, justification]
- id: erc1271-after
  source: '0x320be97b4d10b6d20a05cae53a479fa2a0187e8e'
  file: SignatureChecker.sol
  lines: [35, 36]
  has: abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)
  says: ERC-1271 is asked second, with the whole signature
  for: [what, notes]
- id: code-owner-ecdsa
  call: '0x3a3868898305f04bec7fea77becff04c13444112'
  fn: sellAssetWithSig(address,uint256,address,uint256,bytes)(uint256,uint256)
  args: ['0x6a35f24cdae9b51d4c4c4e0079a0469b02a6b65c', '1000000', '0x00000000000000000000000000000000000000bb', '4102444800', '0xc3e07fb63025e0d685e011702e60cc5b463b024ec8df80f7378a5f0e961e5a3f5419bc986cb3900f074f236587946cee05a7a6878bc3edd1aa11817b34139b841b']
  override:
    '0x6a35f24cdae9b51d4c4c4e0079a0469b02a6b65c':
      code: '0x60006000fd'
  reverts_with: '0xfb8f41b20000000000000000000000003a3868898305f04bec7fea77becff04c13444112000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4240'
  says: an ECDSA signature of an originator whose code rejects everything passes, and the swap stops at pulling its tokens
  for: [what, evidence-2, justification]
- id: wrong-signature
  call: '0x3a3868898305f04bec7fea77becff04c13444112'
  fn: sellAssetWithSig(address,uint256,address,uint256,bytes)(uint256,uint256)
  args: ['0x6a35f24cdae9b51d4c4c4e0079a0469b02a6b65c', '1000001', '0x00000000000000000000000000000000000000bb', '4102444800', '0xc3e07fb63025e0d685e011702e60cc5b463b024ec8df80f7378a5f0e961e5a3f5419bc986cb3900f074f236587946cee05a7a6878bc3edd1aa11817b34139b841b']
  override:
    '0x6a35f24cdae9b51d4c4c4e0079a0469b02a6b65c':
      code: '0x60006000fd'
  reverts_with: SIGNATURE_INVALID
  says: the same signature over another amount is refused, so the passing call above passed the signature check
  for: [evidence-2, notes]
- id: buy-pull
  source: '0x320be97b4d10b6d20a05cae53a479fa2a0187e8e'
  file: Gsm.sol
  line: 442
  has: IGhoToken(GHO_TOKEN).transferFrom(originator, address(this), ghoSold);
  says: a buy takes the GHO from the originator
  for: [what, justification]
- id: buy-pay
  source: '0x320be97b4d10b6d20a05cae53a479fa2a0187e8e'
  file: Gsm.sol
  line: 444
  has: IERC20(UNDERLYING_ASSET).safeTransfer(receiver, assetAmount);
  says: a buy sends the bought asset to the receiver named in the signed call
  for: [what, justification]
- id: sell-pull
  source: '0x320be97b4d10b6d20a05cae53a479fa2a0187e8e'
  file: Gsm.sol
  line: 486
  has: IERC20(UNDERLYING_ASSET).safeTransferFrom(originator, address(this), assetAmount);
  says: a sell takes the asset from the originator
  for: [what, justification]
- id: sell-pay
  source: '0x320be97b4d10b6d20a05cae53a479fa2a0187e8e'
  file: Gsm.sol
  line: 489
  has: IGhoToken(GHO_TOKEN).transfer(receiver, ghoBought);
  says: a sell sends the GHO to the receiver named in the signed call
  for: [what, justification]
- id: asset
  call: '0x3a3868898305f04bec7fea77becff04c13444112'
  fn: UNDERLYING_ASSET()(address)
  is: '0xd4fa2d31b7968e448877f69a96de69f5de8cd23e'
  says: the asset this module swaps against GHO
  for: [what]
- id: asset-symbol
  call: '0xd4fa2d31b7968e448877f69a96de69f5de8cd23e'
  fn: symbol()(string)
  is: waEthUSDC
  says: that asset is waEthUSDC
  for: [what]
- id: gho
  call: '0x3a3868898305f04bec7fea77becff04c13444112'
  fn: GHO_TOKEN()(address)
  is: '0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f'
  says: the other side of each swap is GHO
  for: [what]
- id: not-frozen
  call: '0x3a3868898305f04bec7fea77becff04c13444112'
  fn: getIsFrozen()(bool)
  is: false
  says: swaps are not frozen at the block
  for: [notes]
- id: not-seized
  call: '0x3a3868898305f04bec7fea77becff04c13444112'
  fn: getIsSeized()(bool)
  is: false
  says: the module is not seized at the block
  for: [notes]
- id: freeze-setter
  source: '0x320be97b4d10b6d20a05cae53a479fa2a0187e8e'
  file: Gsm.sol
  line: 222
  has: function setSwapFreeze(bool enable) external onlyRole(SWAP_FREEZER_ROLE) {
  says: an account with the swap-freezer role can freeze and unfreeze swaps
  for: [notes]
- id: seize-setter
  source: '0x320be97b4d10b6d20a05cae53a479fa2a0187e8e'
  file: Gsm.sol
  line: 233
  has: function seize() external notSeized onlyRole(LIQUIDATOR_ROLE) returns (uint256) {
  says: an account with the liquidator role can seize the module
  for: [notes]
- id: buy-room
  call: '0x3a3868898305f04bec7fea77becff04c13444112'
  fn: getAvailableLiquidity()(uint256)
  is: '9777132431488'
  says: buys can take up to 9,777,132.43 waEthUSDC
  for: [notes]
- id: sell-room
  call: '0x3a3868898305f04bec7fea77becff04c13444112'
  fn: getAvailableUnderlyingExposure()(uint256)
  is: '10222867568512'
  says: sells can still add 10,222,867.57 under the exposure cap
  for: [notes]
- id: cap-setter
  source: '0x320be97b4d10b6d20a05cae53a479fa2a0187e8e'
  file: Gsm.sol
  line: 270
  has: function updateExposureCap(uint128 exposureCap) external onlyRole(CONFIGURATOR_ROLE) {
  says: the configurator role sets the exposure cap
  for: [notes]
- id: proxy-admin
  storage: '0x3a3868898305f04bec7fea77becff04c13444112'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x51bbc06d0032f8fea31f4f7a39e369c5e282cc21'
  says: the EIP-1967 admin slot names the proxy admin contract
  for: [justification, action]
- id: proxy-admin-owner
  call: '0x51bbc06d0032f8fea31f4f7a39e369c5e282cc21'
  fn: owner()(address)
  is: '0x5300a1a15135ea4dc7ad5a167152c01efc9b192a'
  says: the proxy admin is owned by 0x5300…192a
  for: [justification, action]
- id: owner-executor
  source: '0x5300a1a15135ea4dc7ad5a167152c01efc9b192a'
  file: Executor.sol
  line: 11
  has: this contract contains the logic to execute a payload.
  says: the proxy admin's owner is a payload executor
  for: [justification, notes]
- id: owner-owner
  call: '0x5300a1a15135ea4dc7ad5a167152c01efc9b192a'
  fn: owner()(address)
  is: '0xdabad81af85554e9ae636395611c58f7ec1aaec5'
  says: the executor is itself owned by contract 0xdaba…aec5
  for: [notes]
- id: token-not-paused
  call: '0xd4fa2d31b7968e448877f69a96de69f5de8cd23e'
  fn: paused()(bool)
  is: false
  says: waEthUSDC transfers, which both swaps make, are not paused
  for: [notes]
- id: token-pause-setter
  source: '0x487c2c53c0866f0a73ae317bd1a28f63adcd9ad1'
  file: StataTokenV2.sol
  line: 57
  has: function setPaused(bool paused) external onlyPauseGuardian {
  says: the token's pause guardian can pause its transfers
  for: [notes]
- id: token-pause-holder
  source: '0x487c2c53c0866f0a73ae317bd1a28f63adcd9ad1'
  file: StataTokenV2.sol
  line: 82
  has: return IACLManager(POOL_ADDRESSES_PROVIDER.getACLManager()).isEmergencyAdmin(actor);
  says: the pause guardian is the Aave pool's emergency admin
  for: [notes]
- id: reserve
  call: '0x3a3868898305f04bec7fea77becff04c13444112'
  fn: getGhoReserve()(address)
  is: '0x54c58157def387a880ae62332d1445f03adbe7e9'
  says: the GHO reserve that sells draw on
  for: [notes]
- id: reserve-limit
  call: '0x3a3868898305f04bec7fea77becff04c13444112'
  fn: getLimit()(uint256)
  is: '30000000000000000000000000'
  says: the module may use up to 30,000,000 GHO from the reserve
  for: [notes]
- id: reserve-used
  call: '0x3a3868898305f04bec7fea77becff04c13444112'
  fn: getUsed()(uint256)
  is: '11706669472438000000000000'
  says: it has used 11,706,669.47 GHO, so 18,293,330.53 remain
  for: [notes]
- id: reserve-gho
  call: '0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f'
  fn: balanceOf(address)(uint256)
  args: ['0x54c58157def387a880ae62332d1445f03adbe7e9']
  is: '253888079199481000000000000'
  says: the reserve holds 253,888,079.20 GHO to hand out
  for: [notes]
- id: reserve-limit-check
  source: '0x4f381f0827cb081b3ce2b7d7062402d43c4efbe6'
  file: GhoReserve.sol
  line: 65
  has: require(entity.limit >= entity.used + amount, 'LIMIT_EXCEEDED');
  says: the reserve refuses use beyond the module's limit
  for: [notes]
- id: reserve-limit-setter
  source: '0x4f381f0827cb081b3ce2b7d7062402d43c4efbe6'
  file: GhoReserve.sol
  line: 103
  has: function setLimit(address entity, uint256 limit) external onlyRole(LIMIT_MANAGER_ROLE) {
  says: the reserve's limit-manager role sets that limit
  for: [notes]
- id: freezer-role
  call: '0x3a3868898305f04bec7fea77becff04c13444112'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x6dac4cc0544e34aa1a4ed2862f6de78290e3f18f00fe77179ee8ef34de9dfa24', '0x6e51936e0ed4256f9da4794b536b619c88ff0047']
  is: true
  says: contract 0x6e51…0047 holds the swap-freezer role
  for: [notes]
- id: freezer-public
  source: '0x6e51936e0ed4256f9da4794b536b619c88ff0047'
  file: ChainlinkOracleSwapFreezer.sol
  line: 51
  has: function performUpkeep(bytes calldata) external {
  says: that freezer acts on a public call, by its oracle price bounds
  for: [notes]
- id: freezer-executor
  call: '0x3a3868898305f04bec7fea77becff04c13444112'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x6dac4cc0544e34aa1a4ed2862f6de78290e3f18f00fe77179ee8ef34de9dfa24', '0x5300a1a15135ea4dc7ad5a167152c01efc9b192a']
  is: true
  says: the executor also holds the swap-freezer role
  for: [notes]
- id: steward-configurator
  call: '0x3a3868898305f04bec7fea77becff04c13444112'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x3b49a237fe2d18fa4d9642b8a0e065923cceb71b797783b619a030a61d848bf0', '0xd1e856a947cdf56b4f000ee29d34f5808e0a6848']
  is: true
  says: contract 0xd1e8…6848 holds the configurator role
  for: [notes]
- id: steward-source
  source: '0xd1e856a947cdf56b4f000ee29d34f5808e0a6848'
  file: GhoGsmSteward.sol
  line: 17
  has: contract GhoGsmSteward is RiskCouncilControlled, IGhoGsmSteward {
  says: that contract is the GSM steward run by a risk council
  for: [notes]
- id: executor-configurator
  call: '0x3a3868898305f04bec7fea77becff04c13444112'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x3b49a237fe2d18fa4d9642b8a0e065923cceb71b797783b619a030a61d848bf0', '0x5300a1a15135ea4dc7ad5a167152c01efc9b192a']
  is: true
  says: the executor also holds the configurator role
  for: [notes]
- id: digest-receiver-nonce
  source: '0x320be97b4d10b6d20a05cae53a479fa2a0187e8e'
  file: Gsm.sol
  lines: [188, 189]
  has: receiver, nonces[originator]++,
  says: the signed digest binds the receiver and the originator's nonce
  for: [notes]
- id: oz-version
  source: '0x320be97b4d10b6d20a05cae53a479fa2a0187e8e'
  file: SignatureChecker.sol
  line: 2
  has: OpenZeppelin Contracts (last updated v4.8.0)
  says: the checker is OpenZeppelin's v4.8.0
  for: [notes]
- id: default-admin
  call: '0x3a3868898305f04bec7fea77becff04c13444112'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x5300a1a15135ea4dc7ad5a167152c01efc9b192a']
  is: true
  says: the same executor holds the module's default admin role
  for: [notes]
- id: author
  source: '0x320be97b4d10b6d20a05cae53a479fa2a0187e8e'
  file: Gsm.sol
  line: 20
  has: '@author Aave'
  says: the verified source names Aave as its author
  for: [project]
- id: address-book
  ref: 'https://github.com/bgd-labs/aave-address-book/blob/6edf97ef912ad58688518f9acf454c92bb89d25d/src/GhoEthereum.sol#L38'
  says: the Aave address book lists this address as the GHO USDC stability module
  for: [project]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Gsm.sol lines 158/195 call OZ v4.8.0 SignatureChecker (tryRecover before ERC-1271); simulated sell passes ECDSA for a code-holding originator; not frozen or seized, path live"
  claims: "07d361e79bf9f0488af625d849fae3c9babb7072faf26be6e3bb943e2d461280"
related: []
---

## What happens

This Aave GHO stability module swaps GHO and waEthUSDC. Its signed swaps accept an ECDSA signature of the originator before asking its account, so an account that moved to code still signs here with its old key, and a forged swap spends the GHO or waEthUSDC it approved.

## Evidence

- [buyAssetWithSig and sellAssetWithSig](https://etherscan.io/address/0x320be97b4d10b6d20a05cae53a479fa2a0187e8e#code) pass the originator's signature to a checker that tries ECDSA recovery first and ERC-1271 second.
- [A simulated signed sell](https://etherscan.io/address/0x320be97b4d10b6d20a05cae53a479fa2a0187e8e#code) whose originator was given code that rejects every signature passes the signature check and stops at the token pull for want of an allowance.

## Reviewer notes

### Mechanism

buyAssetWithSig (Gsm.sol line 137) and sellAssetWithSig (line 174) take an originator, an amount, a receiver, a deadline and a signature; the EIP-712 digest includes the receiver and the originator's nonce. Both call SignatureChecker.isValidSignatureNow (lines 158 and 195), OpenZeppelin v4.8.0, which returns true when ECDSA.tryRecover gives the originator (SignatureChecker.sol lines 30 to 32) and otherwise calls ERC-1271 with the whole signature (lines 35 to 36). A buy pulls the originator's GHO with transferFrom (line 442) and sends waEthUSDC to the receiver (line 444); a sell pulls the originator's waEthUSDC (line 486) and sends GHO to the receiver (line 489). The receiver is in the signed message, so whoever forges the signature picks it. An account that moved its authorisation to code with a post-quantum signer keeps its old secp256k1 key valid here; a quantum attacker who derives that key signs a swap and takes what the account approved to the module. The implementation is changed through the proxy admin, owned by a payload executor (itself owned by 0xdaba…aec5) that also holds the default admin role.

### Checks

- Header facts: this address alone, at block 26,640,000.
- A signed sell was run against the block with a fresh key whose address was given code that reverts on every call: the ECDSA signature passed and the call reverted at the token pull with an allowance error; the same signature over another amount reverted with SIGNATURE_INVALID.
- Guards on the signed path read at the block: swaps are not frozen and the module is not seized; waEthUSDC transfers are not paused (its pause guardian is the Aave pool's emergency admin); buys can take up to 9,777,132.43 waEthUSDC; sells have 10,222,867.57 of room under the exposure cap and 18,293,330.53 GHO left of the module's 30,000,000 limit at its GHO reserve, which holds 253,888,079.20 GHO; the deadline and nonce are the signer's. The path is live.
- Who can change the guards: the swap-freezer role (an oracle freezer contract anyone can trigger, and the executor) freezes swaps; the liquidator role seizes the module (the executor, as default admin, grants it); the configurator role (the executor and the GSM steward) sets the exposure cap; the reserve's limit-manager role sets the reserve limit.
- The waEthUSDC it holds is not in the price list, so the priced value is zero.
- Not read: which accounts with code have approved this module today.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3208.
- 2026-12-17: confirm review for #3240: added the token pause and GHO reserve guards, role holders and the admin's identity ("Aave governance" reworded to a payload executor); evidence-2 marked simulated; MEDIUM kept.
