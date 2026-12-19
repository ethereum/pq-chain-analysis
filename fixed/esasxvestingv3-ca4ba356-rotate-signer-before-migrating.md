---
id: esasxvestingv3-ca4ba356-rotate-signer-before-migrating
format: 2
title: Asymetrix vesting's price signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: ETH purchases stop only if the price supplier moves to real code; the owner can replace the supplier
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca4ba356474cbe13cceff570cf9fc1bab15f11e4'
  name: ESASXVestingV3
  project: asymetrix
  code: verified
  code_url: https://etherscan.io/address/0x8f9f5cc7c7949886e09846204f9798afbc47ec5e#code
  proxy_of: '0x8f9f5cc7c7949886e09846204f9798afbc47ec5e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa2df4ce7d785ecc61953065a383f2163cb382f75'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the price supplier with setPriceSupplier before moving that account to real code.
evidence_level: source
checks:
- id: ethbranch
  source: '0x8f9f5cc7c7949886e09846204f9798afbc47ec5e'
  file: contracts/vesting/ESASXVestingV3.sol
  lines:
  - 145
  - 152
  has: _buybackAndBurn(_paymentNeeded, 0, _asxPriceInEthOffchain, _signature);
  says: an ETH purchase passes the signed price to _buybackAndBurn
  for:
  - justification
  - what
- id: asxbranch
  source: '0x8f9f5cc7c7949886e09846204f9798afbc47ec5e'
  file: contracts/vesting/ESASXVestingV3.sol
  lines:
  - 138
  - 144
  has: IERC20(_asx).safeTransferFrom(msg.sender, address(this), _amountToBurn);
  says: a purchase without ETH pays in ASX and takes no signature
  for:
  - what
- id: ecdsa
  source: '0x8f9f5cc7c7949886e09846204f9798afbc47ec5e'
  file: contracts/vesting/BuybackV2.sol
  lines:
  - 164
  - 169
  has: ).recover(_signature) != priceSupplier
  says: the signed price must recover to the stored price supplier, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: tryrecover
  source: '0x8f9f5cc7c7949886e09846204f9798afbc47ec5e'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin through OpenZeppelin ECDSA
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8f9f5cc7c7949886e09846204f9798afbc47ec5e'
  file: contracts/vesting/BuybackV2.sol
  lines:
  - 64
  - 66
  has: function setPriceSupplier(address _newPriceSupplier) external onlyOwner {
  says: the owner can set a new price supplier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0x8f9f5cc7c7949886e09846204f9798afbc47ec5e'
  file: contracts/vesting/ESASXVestingV3.sol
  line: 15
  has: '@author Asymetrix Protocol Inc Team'
  says: the verified source names Asymetrix Protocol as its author
  for:
  - project
- id: supplier
  call: '0xca4ba356474cbe13cceff570cf9fc1bab15f11e4'
  fn: getPriceSupplier()(address)
  is: '0xE4EC70b21932891676f70d72B390aC2DED4DDF34'
  says: the stored price supplier is 0xe4ec…df34
  for:
  - what
- id: supplier-code
  code: '0xe4ec70b21932891676f70d72b390ac2ded4ddf34'
  is: empty
  says: the price supplier has no code at the block
  for:
  - what
- id: supplier-nonce
  nonce: '0xe4ec70b21932891676f70d72b390ac2ded4ddf34'
  is: 0
  says: the price supplier has sent no transaction; it signs off chain
  for:
  - notes
- id: avail
  call: '0xca4ba356474cbe13cceff570cf9fc1bab15f11e4'
  fn: getUpdatedAvailableToBuyWithDiscountedEsAsx()(uint256)
  is: '4263304610897539'
  says: some esASX is still available to buy at a discount
  for:
  - what
- id: topup
  call: '0xca4ba356474cbe13cceff570cf9fc1bab15f11e4'
  fn: additionalDiscountedEsAsxPerSecond()(uint256)
  is: '0'
  says: the discounted supply grows by nothing per second at the block
  for:
  - notes
- id: topup-setter
  source: '0x8f9f5cc7c7949886e09846204f9798afbc47ec5e'
  file: contracts/vesting/ESASXVestingV3.sol
  lines:
  - 82
  - 84
  has: additionalDiscountedEsAsxPerSecond = _newAdditionalDiscountedEsAsxPerSecond;
  says: the owner sets the per-second growth of the discounted supply
  for:
  - notes
- id: penalty
  source: '0x8f9f5cc7c7949886e09846204f9798afbc47ec5e'
  file: contracts/vesting/ESASXVestingV3.sol
  line: 392
  has: availableToBuyWithDiscount += _unreleasedTokens - _tokensToRelease;
  says: early releases with penalty add the forfeited amount to the discounted supply
  for:
  - notes
- id: oracle
  call: '0x0bfd0a9917fd74a0e191749fb86b5378d750cdc8'
  fn: latestAnswer()(int256)
  is: '377265053767'
  says: the ASX price oracle answers at the block
  for:
  - what
- id: wrapper-code
  code: '0xe18999043b95e96af6defb9a04a2f010067f6c79'
  is: contract
  says: the Uniswap wrapper the purchase swaps through has code
  for:
  - what
- id: slippage
  call: '0xca4ba356474cbe13cceff570cf9fc1bab15f11e4'
  fn: getSlippageTolerance()(uint16)
  is: '1000'
  says: the slippage tolerance is set to 10 percent
  for:
  - what
- id: owner
  call: '0xca4ba356474cbe13cceff570cf9fc1bab15f11e4'
  fn: owner()(address)
  is: '0x18A2FBeb67ebd2f6746Ad4CD495C2790DAffA608'
  says: the owner is 0x18a2…a608
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x18a2fbeb67ebd2f6746ad4cd495c2790daffa608'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner Safe needs two owner signatures
  for:
  - evidence-2
- id: safe-version
  call: '0x18a2fbeb67ebd2f6746ad4cd495c2790daffa608'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe of version 1.3.0
  for:
  - notes
- id: proxyadmin-owner
  call: '0xa2df4ce7d785ecc61953065a383f2163cb382f75'
  fn: owner()(address)
  is: '0x18A2FBeb67ebd2f6746Ad4CD495C2790DAffA608'
  says: the same Safe owns the proxy's admin contract
  for:
  - notes
- id: rotate-ok
  call: '0xca4ba356474cbe13cceff570cf9fc1bab15f11e4'
  data: '0x3aa8c0e70000000000000000000000000000000000000000000000000000000000000001'
  from: '0x18a2fbeb67ebd2f6746ad4cd495c2790daffa608'
  is: 0x
  says: the owner's setPriceSupplier call succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-denied
  call: '0xca4ba356474cbe13cceff570cf9fc1bab15f11e4'
  fn: setPriceSupplier(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000123'
  reverts_with: 'Ownable: caller is not the owner'
  says: a setPriceSupplier call from another account reverts
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xca4ba356474cbe13cceff570cf9fc1bab15f11e4'
  is: '0'
  says: the proxy holds no ETH
  for:
  - notes
- id: noinit
  source: '0x8f9f5cc7c7949886e09846204f9798afbc47ec5e'
  file: contracts/vesting/ESASXVestingV3.sol
  line: 42
  has: _disableInitializers();
  says: the implementation disables its own initializers
  for:
  - notes
- id: nofallback
  source: '0x8f9f5cc7c7949886e09846204f9798afbc47ec5e'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 88
  - 92
  has: _throwError(error);
  says: a failed recovery reverts in recover rather than trying another scheme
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
- who: r-ca4ba356, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: live, ETH purchases need the price supplier''s ECDSA signature, and only the owner
    Safe can replace it; paying in ASX is the buyer''s other route, not the supplier''s act (PQ-17, not PQ-19).
    INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA recover vs stored priceSupplier (BuybackV2.sol:164-169), owner-only setPriceSupplier succeeds for the Safe and reverts for others; path live: supply 4.26e15, no-code supplier"
  claims: "ae0a04a9ad169759bb1cb4f2495b73ee748e1bd639c741e7b3bd4a328ed0407b"
related: []
---

## What happens

Buying discounted esASX with ETH needs a price signed by the stored price supplier, recovered with ECDSA. The path is live: discounted supply remains and the supplier has no code. If its account takes real code, ETH purchases revert until the owner replaces it; paying in ASX needs no signature.

## Evidence

- [_buybackAndBurn](https://etherscan.io/address/0x8f9f5cc7c7949886e09846204f9798afbc47ec5e#code) recovers the price signature with ECDSA and reverts unless it is the stored price supplier.
- [setPriceSupplier](https://etherscan.io/address/0x8f9f5cc7c7949886e09846204f9798afbc47ec5e#code) is owner-only; the owner is a Safe needing two signatures, and another caller's attempt reverts.

## Reviewer notes

### Mechanism

buyEsAsxWithDiscount (ESASXVestingV3 lines 126-155) first caps the amount by availableToBuyWithDiscount. With msg.value zero it takes half the amount in ASX and burns it, with no signature. With ETH it prices the purchase from the ASX oracle and calls _buybackAndBurn (BuybackV2 lines 155-200), which, when the payment is above zero, recovers the EIP-712 signature over the off-chain price with OpenZeppelin ECDSA.recover and reverts with InvalidSignature unless it equals priceSupplier; it then checks the price against the oracle within the slippage tolerance and swaps through the Uniswap wrapper. At the block the supplier 0xe4ec…df34 has no code and has sent no transaction, discounted supply is above zero, the per-second top-up is zero (owner setter setAdditionalDiscountedEsAsxPerSecond, lines 82-84), and releaseWithPenalty adds forfeited esASX to the supply (line 392). setPriceSupplier (lines 64-66) is onlyOwner; the owner is a Safe 1.3.0 with threshold 2, whose call succeeds in simulation while another caller's reverts. The same Safe owns the ProxyAdmin of this proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a supplier with code: _buybackAndBurn compares the ECDSA result with priceSupplier and has no other check (lines 165-169).
- Ruled out: a fixed gas amount: OpenZeppelin tryRecover calls the ecrecover builtin, which forwards all gas (line 152).
- Ruled out: the 2,300-gas exit rule: the supplier holds nothing here and needs no exit; impact is liveness of ETH purchases.
- Ruled out: unused implementation: this proxy points at 0x8f9f…ec5e and has its own owner, supplier and supply; the implementation disables its initializers (line 42).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
