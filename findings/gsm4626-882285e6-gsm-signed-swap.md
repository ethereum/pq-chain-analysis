---
id: gsm4626-882285e6-gsm-signed-swap
format: 2
title: GHO USDT stability module accepts old ECDSA keys for signed swaps
status: confirmed
severity: MEDIUM
justification: Forged signed swaps spend what migrated accounts approved; its admin, a payload executor, can upgrade it.
category: quantum-exposure
pattern: PQ-2
study:
as_of: 2026-12-16
block: 26640000
contract:
  address: "0x882285e62656b9623af136ce3078c6bdcc33f5e3"
  name: "Gsm4626"
  project: aave
  label:
  code: verified
  code_url: https://etherscan.io/address/0x882285e62656b9623af136ce3078c6bdcc33f5e3#code
  proxy_of: "0x31fe806ead0a800e68627aa49bab478d20a28788"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xafca3761fb08e5d67b0ec0e26059a0d6976d91f3"
value:
  usd: 91
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the module to ask ERC-1271 first for originators with code, or to verify a post-quantum scheme.
evidence_level: source
checks:
- id: buy-check
  source: '0x31fe806ead0a800e68627aa49bab478d20a28788'
  file: Gsm.sol
  line: 158
  has: SignatureChecker.isValidSignatureNow(originator, digest, signature),
  says: buyAssetWithSig accepts the swap when the signature checks out for the originator named in the call
  for: [what, evidence-1]
- id: sell-check
  source: '0x31fe806ead0a800e68627aa49bab478d20a28788'
  file: Gsm.sol
  line: 195
  has: SignatureChecker.isValidSignatureNow(originator, digest, signature),
  says: sellAssetWithSig makes the same check for its originator
  for: [what, evidence-1]
- id: ecdsa-first
  source: '0x31fe806ead0a800e68627aa49bab478d20a28788'
  file: SignatureChecker.sol
  lines: [30, 32]
  has: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature); if (error == ECDSA.RecoverError.NoError && recovered == signer) { return true;
  says: the checker accepts an ECDSA signature of the originator before it asks the account
  for: [what, evidence-1, justification]
- id: erc1271-after
  source: '0x31fe806ead0a800e68627aa49bab478d20a28788'
  file: SignatureChecker.sol
  lines: [35, 36]
  has: abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)
  says: ERC-1271 is asked second, with the whole signature
  for: [what, notes]
- id: code-owner-ecdsa
  call: '0x882285e62656b9623af136ce3078c6bdcc33f5e3'
  fn: sellAssetWithSig(address,uint256,address,uint256,bytes)(uint256,uint256)
  args: ['0x6a35f24cdae9b51d4c4c4e0079a0469b02a6b65c', '1000000', '0x00000000000000000000000000000000000000bb', '4102444800', '0x9907069926a862833385bc892d3de0763b26f06832198cda9e1e8f4fe3f3d03a5129a656fe735570467270cac418d0591cebfd2ee459939244e1342e29dfb79f1b']
  override:
    '0x6a35f24cdae9b51d4c4c4e0079a0469b02a6b65c':
      code: '0x60006000fd'
  reverts_with: '0xfb8f41b2000000000000000000000000882285e62656b9623af136ce3078c6bdcc33f5e3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4240'
  says: an ECDSA signature of an originator whose code rejects everything passes, and the swap stops at pulling its tokens
  for: [what, evidence-2, justification]
- id: wrong-signature
  call: '0x882285e62656b9623af136ce3078c6bdcc33f5e3'
  fn: sellAssetWithSig(address,uint256,address,uint256,bytes)(uint256,uint256)
  args: ['0x6a35f24cdae9b51d4c4c4e0079a0469b02a6b65c', '1000001', '0x00000000000000000000000000000000000000bb', '4102444800', '0x9907069926a862833385bc892d3de0763b26f06832198cda9e1e8f4fe3f3d03a5129a656fe735570467270cac418d0591cebfd2ee459939244e1342e29dfb79f1b']
  override:
    '0x6a35f24cdae9b51d4c4c4e0079a0469b02a6b65c':
      code: '0x60006000fd'
  reverts_with: SIGNATURE_INVALID
  says: the same signature over another amount is refused, so the passing call above passed the signature check
  for: [evidence-2, notes]
- id: buy-pull
  source: '0x31fe806ead0a800e68627aa49bab478d20a28788'
  file: Gsm.sol
  line: 442
  has: IGhoToken(GHO_TOKEN).transferFrom(originator, address(this), ghoSold);
  says: a buy takes the GHO from the originator
  for: [what, justification]
- id: buy-pay
  source: '0x31fe806ead0a800e68627aa49bab478d20a28788'
  file: Gsm.sol
  line: 444
  has: IERC20(UNDERLYING_ASSET).safeTransfer(receiver, assetAmount);
  says: a buy sends the bought asset to the receiver named in the signed call
  for: [what, justification]
- id: sell-pull
  source: '0x31fe806ead0a800e68627aa49bab478d20a28788'
  file: Gsm.sol
  line: 486
  has: IERC20(UNDERLYING_ASSET).safeTransferFrom(originator, address(this), assetAmount);
  says: a sell takes the asset from the originator
  for: [what, justification]
- id: sell-pay
  source: '0x31fe806ead0a800e68627aa49bab478d20a28788'
  file: Gsm.sol
  line: 489
  has: IGhoToken(GHO_TOKEN).transfer(receiver, ghoBought);
  says: a sell sends the GHO to the receiver named in the signed call
  for: [what, justification]
- id: asset
  call: '0x882285e62656b9623af136ce3078c6bdcc33f5e3'
  fn: UNDERLYING_ASSET()(address)
  is: '0x7bc3485026ac48b6cf9baf0a377477fff5703af8'
  says: the asset this module swaps against GHO
  for: [what]
- id: asset-symbol
  call: '0x7bc3485026ac48b6cf9baf0a377477fff5703af8'
  fn: symbol()(string)
  is: waEthUSDT
  says: that asset is waEthUSDT
  for: [what]
- id: gho
  call: '0x882285e62656b9623af136ce3078c6bdcc33f5e3'
  fn: GHO_TOKEN()(address)
  is: '0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f'
  says: the other side of each swap is GHO
  for: [what]
- id: not-frozen
  call: '0x882285e62656b9623af136ce3078c6bdcc33f5e3'
  fn: getIsFrozen()(bool)
  is: false
  says: swaps are not frozen at the block
  for: [notes]
- id: not-seized
  call: '0x882285e62656b9623af136ce3078c6bdcc33f5e3'
  fn: getIsSeized()(bool)
  is: false
  says: the module is not seized at the block
  for: [notes]
- id: freeze-setter
  source: '0x31fe806ead0a800e68627aa49bab478d20a28788'
  file: Gsm.sol
  line: 222
  has: function setSwapFreeze(bool enable) external onlyRole(SWAP_FREEZER_ROLE) {
  says: an account with the swap-freezer role can freeze and unfreeze swaps
  for: [notes]
- id: seize-setter
  source: '0x31fe806ead0a800e68627aa49bab478d20a28788'
  file: Gsm.sol
  line: 233
  has: function seize() external notSeized onlyRole(LIQUIDATOR_ROLE) returns (uint256) {
  says: an account with the liquidator role can seize the module
  for: [notes]
- id: buy-room
  call: '0x882285e62656b9623af136ce3078c6bdcc33f5e3'
  fn: getAvailableLiquidity()(uint256)
  is: '37439351039129'
  says: buys can take up to 37,439,351.04 waEthUSDT
  for: [notes]
- id: sell-room
  call: '0x882285e62656b9623af136ce3078c6bdcc33f5e3'
  fn: getAvailableUnderlyingExposure()(uint256)
  is: '27560648960871'
  says: sells can still add 27,560,648.96 under the exposure cap
  for: [notes]
- id: cap-setter
  source: '0x31fe806ead0a800e68627aa49bab478d20a28788'
  file: Gsm.sol
  line: 270
  has: function updateExposureCap(uint128 exposureCap) external onlyRole(CONFIGURATOR_ROLE) {
  says: the configurator role sets the exposure cap
  for: [notes]
- id: proxy-admin
  storage: '0x882285e62656b9623af136ce3078c6bdcc33f5e3'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0xafca3761fb08e5d67b0ec0e26059a0d6976d91f3'
  says: the EIP-1967 admin slot names the proxy admin contract
  for: [justification, action]
- id: proxy-admin-owner
  call: '0xafca3761fb08e5d67b0ec0e26059a0d6976d91f3'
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
  call: '0x7bc3485026ac48b6cf9baf0a377477fff5703af8'
  fn: paused()(bool)
  is: false
  says: waEthUSDT transfers, which both swaps make, are not paused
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
  call: '0x882285e62656b9623af136ce3078c6bdcc33f5e3'
  fn: getGhoReserve()(address)
  is: '0x54c58157def387a880ae62332d1445f03adbe7e9'
  says: the GHO reserve that sells draw on
  for: [notes]
- id: reserve-limit
  call: '0x882285e62656b9623af136ce3078c6bdcc33f5e3'
  fn: getLimit()(uint256)
  is: '100000000000000000000000000'
  says: the module may use up to 100,000,000 GHO from the reserve
  for: [notes]
- id: reserve-used
  call: '0x882285e62656b9623af136ce3078c6bdcc33f5e3'
  fn: getUsed()(uint256)
  is: '44405251328081000000000000'
  says: it has used 44,405,251.33 GHO, so 55,594,748.67 remain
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
  call: '0x882285e62656b9623af136ce3078c6bdcc33f5e3'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x6dac4cc0544e34aa1a4ed2862f6de78290e3f18f00fe77179ee8ef34de9dfa24', '0x733ab16005c39d07fd3d9d1a350aa6768d10125b']
  is: true
  says: contract 0x733a…125b holds the swap-freezer role
  for: [notes]
- id: freezer-public
  source: '0x733ab16005c39d07fd3d9d1a350aa6768d10125b'
  file: ChainlinkOracleSwapFreezer.sol
  line: 51
  has: function performUpkeep(bytes calldata) external {
  says: that freezer acts on a public call, by its oracle price bounds
  for: [notes]
- id: freezer-executor
  call: '0x882285e62656b9623af136ce3078c6bdcc33f5e3'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x6dac4cc0544e34aa1a4ed2862f6de78290e3f18f00fe77179ee8ef34de9dfa24', '0x5300a1a15135ea4dc7ad5a167152c01efc9b192a']
  is: true
  says: the executor also holds the swap-freezer role
  for: [notes]
- id: steward-configurator
  call: '0x882285e62656b9623af136ce3078c6bdcc33f5e3'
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
  call: '0x882285e62656b9623af136ce3078c6bdcc33f5e3'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x3b49a237fe2d18fa4d9642b8a0e065923cceb71b797783b619a030a61d848bf0', '0x5300a1a15135ea4dc7ad5a167152c01efc9b192a']
  is: true
  says: the executor also holds the configurator role
  for: [notes]
- id: digest-receiver-nonce
  source: '0x31fe806ead0a800e68627aa49bab478d20a28788'
  file: Gsm.sol
  lines: [188, 189]
  has: receiver, nonces[originator]++,
  says: the signed digest binds the receiver and the originator's nonce
  for: [notes]
- id: oz-version
  source: '0x31fe806ead0a800e68627aa49bab478d20a28788'
  file: SignatureChecker.sol
  line: 2
  has: OpenZeppelin Contracts (last updated v4.8.0)
  says: the checker is OpenZeppelin's v4.8.0
  for: [notes]
- id: default-admin
  call: '0x882285e62656b9623af136ce3078c6bdcc33f5e3'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x5300a1a15135ea4dc7ad5a167152c01efc9b192a']
  is: true
  says: the same executor holds the module's default admin role
  for: [notes]
- id: author
  source: '0x31fe806ead0a800e68627aa49bab478d20a28788'
  file: Gsm.sol
  line: 20
  has: '@author Aave'
  says: the verified source names Aave as its author
  for: [project]
- id: address-book
  ref: 'https://github.com/bgd-labs/aave-address-book/blob/6edf97ef912ad58688518f9acf454c92bb89d25d/src/GhoEthereum.sol#L41'
  says: the Aave address book lists this address as the GHO USDT stability module
  for: [project]
- id: fees
  call: '0x882285e62656b9623af136ce3078c6bdcc33f5e3'
  fn: getAccruedFees()(uint256)
  is: '90657588733000000000'
  says: the module has accrued 90.66 GHO of fees
  for: [whose]
- id: gho-held
  call: '0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f'
  fn: balanceOf(address)(uint256)
  args: ['0x882285e62656b9623af136ce3078c6bdcc33f5e3']
  is: '90657588733000000000'
  says: the GHO it holds equals those fees
  for: [whose]
- id: fees-to-treasury
  source: '0x31fe806ead0a800e68627aa49bab478d20a28788'
  file: Gsm.sol
  line: 284
  has: IERC20(GHO_TOKEN).transfer(_ghoTreasury, accruedFees);
  says: accrued fees go to the GHO treasury
  for: [whose]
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
  claims: "0200995ca972899bf5c5016e739f2fe326e24b16981ec8d76429090690b295bc"
related: []
---

## What happens

This Aave GHO stability module swaps GHO and waEthUSDT. Its signed swaps accept an ECDSA signature of the originator before asking its account, so an account that moved to code still signs here with its old key, and a forged swap spends the GHO or waEthUSDT it approved.

## Evidence

- [buyAssetWithSig and sellAssetWithSig](https://etherscan.io/address/0x31fe806ead0a800e68627aa49bab478d20a28788#code) pass the originator's signature to a checker that tries ECDSA recovery first and ERC-1271 second.
- [A simulated signed sell](https://etherscan.io/address/0x31fe806ead0a800e68627aa49bab478d20a28788#code) whose originator was given code that rejects every signature passes the signature check and stops at the token pull for want of an allowance.

## Reviewer notes

### Mechanism

buyAssetWithSig (Gsm.sol line 137) and sellAssetWithSig (line 174) take an originator, an amount, a receiver, a deadline and a signature; the EIP-712 digest includes the receiver and the originator's nonce. Both call SignatureChecker.isValidSignatureNow (lines 158 and 195), OpenZeppelin v4.8.0, which returns true when ECDSA.tryRecover gives the originator (SignatureChecker.sol lines 30 to 32) and otherwise calls ERC-1271 with the whole signature (lines 35 to 36). A buy pulls the originator's GHO with transferFrom (line 442) and sends waEthUSDT to the receiver (line 444); a sell pulls the originator's waEthUSDT (line 486) and sends GHO to the receiver (line 489). The receiver is in the signed message, so whoever forges the signature picks it. An account that moved its authorisation to code with a post-quantum signer keeps its old secp256k1 key valid here; a quantum attacker who derives that key signs a swap and takes what the account approved to the module. The implementation is changed through the proxy admin, owned by a payload executor (itself owned by 0xdaba…aec5) that also holds the default admin role.

### Checks

- Header facts: this address alone, at block 26,640,000.
- A signed sell was run against the block with a fresh key whose address was given code that reverts on every call: the ECDSA signature passed and the call reverted at the token pull with an allowance error; the same signature over another amount reverted with SIGNATURE_INVALID.
- Guards on the signed path read at the block: swaps are not frozen and the module is not seized; waEthUSDT transfers are not paused (its pause guardian is the Aave pool's emergency admin); buys can take up to 37,439,351.04 waEthUSDT; sells have 27,560,648.96 of room under the exposure cap and 55,594,748.67 GHO left of the module's 100,000,000 limit at its GHO reserve, which holds 253,888,079.20 GHO; the deadline and nonce are the signer's. The path is live.
- Who can change the guards: the swap-freezer role (an oracle freezer contract anyone can trigger, and the executor) freezes swaps; the liquidator role seizes the module (the executor, as default admin, grants it); the configurator role (the executor and the GSM steward) sets the exposure cap; the reserve's limit-manager role sets the reserve limit.
- Its priced holdings are 90.66 GHO of accrued fees, which go to the GHO treasury; the waEthUSDT it holds is not in the price list.
- Not read: which accounts with code have approved this module today.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3208.
- 2026-12-17: confirm review for #3240: added the token pause and GHO reserve guards, role holders and the admin's identity ("Aave governance" reworded to a payload executor); evidence-2 marked simulated; MEDIUM kept.
