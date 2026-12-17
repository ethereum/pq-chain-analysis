---
id: gsm4626-3a386889-gsm-signed-swap
format: 2
title: GHO USDC stability module accepts old ECDSA keys for signed swaps
status: candidate
severity: MEDIUM
justification: Forged signed swaps spend what migrated accounts approved; Aave governance can upgrade the module.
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
  says: the module holds 9,777,132.43 waEthUSDC that buys can take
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
  says: the proxy admin is owned by the Aave governance executor
  for: [justification, action]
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
reviews: []
related: []
---

## What happens

This Aave GHO stability module swaps GHO and waEthUSDC. Its signed swaps accept an ECDSA signature of the originator before asking its account, so an account that moved to code still signs here with its old key, and a forged swap spends the GHO or waEthUSDC it approved.

## Evidence

- [buyAssetWithSig and sellAssetWithSig](https://etherscan.io/address/0x320be97b4d10b6d20a05cae53a479fa2a0187e8e#code) pass the originator's signature to a checker that tries ECDSA recovery first and ERC-1271 second.
- [A signed sell](https://etherscan.io/address/0x320be97b4d10b6d20a05cae53a479fa2a0187e8e#code) by an originator whose code rejects every signature passes the check at the block and stops at the token pull for want of an allowance.

## Reviewer notes

### Mechanism

buyAssetWithSig (Gsm.sol line 137) and sellAssetWithSig (line 174) take an originator, an amount, a receiver, a deadline and a signature; the EIP-712 digest includes the originator's nonce. Both call SignatureChecker.isValidSignatureNow (lines 158 and 195), the OpenZeppelin version that returns true when ECDSA.tryRecover gives the originator (SignatureChecker.sol lines 30 to 32) and otherwise calls ERC-1271 with the whole signature (lines 35 to 36). A buy pulls the originator's GHO with transferFrom (line 442) and sends waEthUSDC to the receiver (line 444); a sell pulls the originator's waEthUSDC (line 486) and sends GHO to the receiver (line 489). The receiver is in the signed message, so whoever forges the signature picks it. An account that moved its authorisation to code with a post-quantum signer keeps its old secp256k1 key valid here; a quantum attacker who derives that key signs a swap and takes what the account approved to the module. The proxy's implementation is changed through its proxy admin, owned by the Aave governance executor, which also holds the default admin role.

### Checks

- Header facts: this address alone, at block 26,640,000.
- A signed sell was run against the block with a fresh key whose address was given code that reverts on every call: the ECDSA signature passed and the call reverted at the token pull with an allowance error; the same signature over another amount reverted with SIGNATURE_INVALID.
- Guards on the signed path read at the block: swaps are not frozen and the module is not seized; buys can take 9,777,132.43 waEthUSDC and sells have 10,222,867.57 of room under the exposure cap; the deadline and nonce are the signer's. The path is live. The swap-freezer role can freeze it, the liquidator role can seize the module, and the configurator role sets the exposure cap.
- The waEthUSDC it holds is not in the price list, so the priced value is zero.
- Not read: which accounts with code have approved this module today.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3208.
