---
id: gsm4626-882285e6-gsm-signed-swap
format: 2
title: GHO USDT stability module accepts old ECDSA keys for signed swaps
status: candidate
severity: MEDIUM
justification: Forged signed swaps spend what migrated accounts approved; Aave governance can upgrade the module.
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
  says: the module holds 37,439,351.04 waEthUSDT that buys can take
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
  says: the proxy admin is owned by the Aave governance executor
  for: [justification, action]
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
  says: the module has accrued 90.66 GHO of swap fees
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
reviews: []
related: []
---

## What happens

This Aave GHO stability module swaps GHO and waEthUSDT. Its signed swaps accept an ECDSA signature of the originator before asking its account, so an account that moved to code still signs here with its old key, and a forged swap spends the GHO or waEthUSDT it approved.

## Evidence

- [buyAssetWithSig and sellAssetWithSig](https://etherscan.io/address/0x31fe806ead0a800e68627aa49bab478d20a28788#code) pass the originator's signature to a checker that tries ECDSA recovery first and ERC-1271 second.
- [A signed sell](https://etherscan.io/address/0x31fe806ead0a800e68627aa49bab478d20a28788#code) by an originator whose code rejects every signature passes the check at the block and stops at the token pull for want of an allowance.

## Reviewer notes

### Mechanism

buyAssetWithSig (Gsm.sol line 137) and sellAssetWithSig (line 174) take an originator, an amount, a receiver, a deadline and a signature; the EIP-712 digest includes the originator's nonce. Both call SignatureChecker.isValidSignatureNow (lines 158 and 195), the OpenZeppelin version that returns true when ECDSA.tryRecover gives the originator (SignatureChecker.sol lines 30 to 32) and otherwise calls ERC-1271 with the whole signature (lines 35 to 36). A buy pulls the originator's GHO with transferFrom (line 442) and sends waEthUSDT to the receiver (line 444); a sell pulls the originator's waEthUSDT (line 486) and sends GHO to the receiver (line 489). The receiver is in the signed message, so whoever forges the signature picks it. An account that moved its authorisation to code with a post-quantum signer keeps its old secp256k1 key valid here; a quantum attacker who derives that key signs a swap and takes what the account approved to the module. The proxy's implementation is changed through its proxy admin, owned by the Aave governance executor, which also holds the default admin role.

### Checks

- Header facts: this address alone, at block 26,640,000.
- A signed sell was run against the block with a fresh key whose address was given code that reverts on every call: the ECDSA signature passed and the call reverted at the token pull with an allowance error; the same signature over another amount reverted with SIGNATURE_INVALID.
- Guards on the signed path read at the block: swaps are not frozen and the module is not seized; buys can take 37,439,351.04 waEthUSDT and sells have 27,560,648.96 of room under the exposure cap; the deadline and nonce are the signer's. The path is live. The swap-freezer role can freeze it, the liquidator role can seize the module, and the configurator role sets the exposure cap.
- Its priced holdings are 90.66 GHO of accrued swap fees, which go to the GHO treasury; the waEthUSDT it holds is not in the price list.
- Not read: which accounts with code have approved this module today.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3208.
