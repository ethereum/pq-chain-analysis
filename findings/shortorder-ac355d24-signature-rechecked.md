---
id: shortorder-ac355d24-signature-rechecked
format: 2
title: Long holder deposits lock if an order creator takes real code
status: confirmed
severity: CRITICAL
justification: Exit rechecks the creator's signature; if it takes real code, deposits lock and the code cannot change.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  name: ShortOrder
  code: verified
  code_url: https://etherscan.io/address/0xac355d24591c01ad44f8da36ec7629d275a2c6e1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Warn creators to keep their accounts free of real code while orders are open, and long holders to exit first.
evidence_level: source
checks:
- id: placelong-sig
  source: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  file: ShortOrder.sol
  lines:
  - 167
  - 168
  has: ecrecover(keccak256("\x19Ethereum Signed Message:\n32",orderHash),v,rs[0],rs[1]) == tokenUser[1]
  says: placeLong recovers the order signature with ecrecover and requires it to equal tokenUser[1]
  for:
  - action
  - evidence-1
  - what
- id: placelong-deposit
  source: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  file: ShortOrder.sol
  lines:
  - 173
  - 174
  has: orderRecord[tokenUser[1]][orderHash].longBalance[msg.sender] = safeAdd(orderRecord[tokenUser[1]][orderHash].longBalance[msg.sender],msg.value);
  says: placeLong credits the ETH sent to the caller's long balance and to the order's balance
  for:
  - evidence-2
  - what
  - whose
- id: exercise-sig
  source: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  file: ShortOrder.sol
  lines:
  - 210
  - 211
  has: ecrecover(keccak256("\x19Ethereum Signed Message:\n32",orderHash),v,rs[0],rs[1]) == tokenUser[1]
  says: exerciseLong recovers the order signature with ecrecover and requires it to equal tokenUser[1]
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exercise-pay
  source: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  file: ShortOrder.sol
  lines:
  - 228
  - 232
  has: msg.sender.transfer(safeAdd(couponAmount,orderRecord[tokenUser[1]][orderHash].longBalance[msg.sender]));
  says: exerciseLong transfers the caller its long balance plus its coupon share
  for:
  - evidence-2
  - what
  - whose
- id: withdraw-sig
  source: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  file: ShortOrder.sol
  lines:
  - 298
  - 299
  has: ecrecover(keccak256("\x19Ethereum Signed Message:\n32",orderHash),v,rs[0],rs[1]) == tokenUser[1]
  says: nonActivationWithdrawal recovers the order signature with ecrecover and requires tokenUser[1]
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-pay
  source: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  file: ShortOrder.sol
  lines:
  - 304
  - 306
  has: msg.sender.transfer(orderRecord[tokenUser[1]][orderHash].longBalance[msg.sender]);
  says: nonActivationWithdrawal transfers the caller its long balance
  for:
  - evidence-2
  - what
  - whose
- id: change-admin
  source: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  file: ShortOrder.sol
  lines:
  - 101
  - 103
  has: function changeAdmin(address _admin) external onlyAdmin
  says: changeAdmin is onlyAdmin and replaces the stored admin address
  for:
  - action
  - evidence-3
  - justification
- id: only-admin
  source: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  file: ShortOrder.sol
  lines:
  - 92
  - 95
  has: require(msg.sender == admin);
  says: onlyAdmin requires the caller to be the stored admin
  for:
  - notes
- id: admin-src
  source: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  file: ShortOrder.sol
  line: 70
  has: address admin;
  says: the contract's first state variable is address admin
  for:
  - admin
- id: admin-ctor
  source: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  file: ShortOrder.sol
  lines:
  - 97
  - 99
  has: admin = msg.sender;
  says: the constructor sets admin to the deployer
  for:
  - admin
- id: admin-slot
  storage: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  slot: '0x0'
  is: '0x00000000000000000000000026a5ee1f601c47c820cf102ce0d16092d062379e'
  says: storage slot 0 holds 0x26a5ee1f601c47c820cf102ce0d16092d062379e as admin
  for:
  - admin
  - justification
- id: admin-ok
  call: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  from: '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  data: '0x8f28397000000000000000000000000026a5ee1f601c47c820cf102ce0d16092d062379e'
  is: 0x
  says: the stored admin can call changeAdmin without reverting
  for:
  - admin
- id: admin-revert
  call: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  fn: changeAdmin(address)
  args:
  - '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: any other caller is rejected by changeAdmin
  for:
  - admin
- id: claim-admin
  source: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  file: ShortOrder.sol
  line: 237
  has: function claimDonations(address[2] tokenUser,uint[8] minMaxDMWCPNonce,uint8 v,bytes32[2] rs) external onlyAdmin
  says: claimDonations can be called only by the admin
  for:
  - evidence-3
- id: claim-sig
  source: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  file: ShortOrder.sol
  lines:
  - 250
  - 251
  has: ecrecover(keccak256("\x19Ethereum Signed Message:\n32",orderHash),v,rs[0],rs[1]) == tokenUser[1]
  says: claimDonations also requires the creator's order signature
  for:
  - evidence-3
- id: no-upgrade
  selector: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
  for:
  - action
  - evidence-3
  - justification
- id: no-upgrade2
  selector: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the runtime code has no upgradeToAndCall function
  for:
  - evidence-3
  - justification
- id: no-proxy
  storage: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty, so the contract is not a proxy
  for:
  - notes
- id: erc1271
  bytecode: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - notes
- id: selfsig-short
  source: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  file: ShortOrder.sol
  lines:
  - 275
  - 276
  has: ecrecover(keccak256("\x19Ethereum Signed Message:\n32",orderHash),v,rs[0],rs[1]) == msg.sender
  says: nonActivationShortWithdrawal compares the recovery with the caller
  for:
  - notes
- id: selfsig-deposit
  source: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  file: ShortOrder.sol
  lines:
  - 145
  - 146
  has: ecrecover(keccak256("\x19Ethereum Signed Message:\n32",orderHash),v,rs[0],rs[1]) == msg.sender
  says: depositCoupon compares the recovery with the caller
  for:
  - notes
- id: selfsig-fulfill
  source: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  file: ShortOrder.sol
  lines:
  - 118
  - 119
  has: ecrecover(keccak256("\x19Ethereum Signed Message:\n32",orderHash),v,rs[0],rs[1]) == msg.sender
  says: tokenFulfillmentDeposit compares the recovery with the caller
  for:
  - notes
- id: admin-code
  code: '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  is: empty
  says: the admin account has no code at the block
  for:
  - notes
- id: admin-nonce
  nonce: '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  is: 54
  says: the admin account has nonce 54 at the block
  for:
  - notes
- id: buy-long
  source: '0xac355d24591c01ad44f8da36ec7629d275a2c6e1'
  file: ShortOrder.sol
  lines:
  - 178
  - 195
  has: sellerShort[0].transfer(amountNonceExpiryDM[0]);
  says: buyLong pays the seller from the buyer and moves the long balance to the buyer
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ac355d24, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-170, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: HIGH
  note: 'kept: ShortOrder 0xac355d24: placeLong credits long ETH on the creator''s signed order; exerciseLong and
    nonActivationWithdrawal recheck the creator''s ECDSA signature, so real code locks the deposits. No upgrade;
    changeAdmin only replaces the admin and claimDonations also needs the creator''s signature; HIGH funds-locked.
    Refuter agreed.'
- who: "reader-170"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show ShortOrder rechecks the creator's signature at exerciseLong and nonActivationWithdrawal; real code locks long deposits and no update path exists, HIGH fits."
  claims: "65d592b54a46f0b3f6cc771528cca7d492a0ef8980508348722cdf69345c63bf"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "ae6a2d79548789c774d0042881b3846e3977435adddbbff8523410ad35cc3641"
related: []
---

## What happens

Long holders deposit ETH in placeLong on an order the creator signed; exerciseLong or nonActivationWithdrawal pays only if that signature recovers to the creator. If the creator's account takes real code, recovery returns nothing, the exits revert and the deposit locks; only its own code can vouch.

## Evidence

- [Verified source](https://etherscan.io/address/0xac355d24591c01ad44f8da36ec7629d275a2c6e1#code): placeLong, exerciseLong and nonActivationWithdrawal recover the order signature with ecrecover and require tokenUser[1].
- [placeLong](https://etherscan.io/address/0xac355d24591c01ad44f8da36ec7629d275a2c6e1#code) credits long holders' ETH to longBalance[msg.sender]; exerciseLong or nonActivationWithdrawal pays it back.
- [The code](https://etherscan.io/address/0xac355d24591c01ad44f8da36ec7629d275a2c6e1#code) has no upgrade function; changeAdmin only replaces the admin and claimDonations also needs the creator's signature.

## Reviewer notes

### Mechanism

ShortOrder keeps per-order state under orderRecord[tokenUser[1]][orderHash], where orderHash is keccak256 of tokenUser[0], tokenUser[1] and minMaxDMWCPNonce[0..7]. In placeLong (lines 154-176) a long holder sends ETH; the contract requires ecrecover(keccak256("\x19Ethereum Signed Message:\n32", orderHash), v, rs[0], rs[1]) == tokenUser[1] and credits msg.value to longBalance[msg.sender] and balance. Later exerciseLong (lines 197-235) and nonActivationWithdrawal (lines 285-308) recompute the same orderHash and require the same ecrecover result == tokenUser[1] before msg.sender.transfer(longBalance[msg.sender] plus coupon). Under EIP-8151 ecrecover returns no address once tokenUser[1] has real code, so both exits revert and the deposited ETH stays in the contract. changeAdmin (lines 101-103) is the only admin-only function besides claimDonations (lines 237-260), which also requires ecrecover == tokenUser[1]; there is no upgrade and no ERC-1271 path.

Rated CRITICAL (R3, the owner, 2026-12-25): nothing gets the funds out and no update path exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 path: every signed function calls ecrecover directly and the runtime code has no ERC-1271 selector (erc1271).
- Ruled out: buyLong (lines 178-195) lets a holder sell its long position for ETH paid by the buyer, but the position stays in the contract and still needs the creator's signature to exercise.
- Ruled out: other signed functions compare the recovery with msg.sender in the same call: tokenFulfillmentDeposit (line 119), depositCoupon (line 146) and nonActivationShortWithdrawal (line 276); they are self-signature paths, separate from this issue.
- Ruled out: no fixed gas amount on the way to ecrecover: each function calls the precompile directly with all remaining gas, so this is not a fixed-gas issue.
- Ruled out: this address is not a proxy (EIP-1967 implementation slot is zero), has no upgradeTo or upgradeToAndCall selector, and has no copies; the card is about this address alone.
- Ruled out: the dossier has no replay or trace of this address; the finding rests on the verified source and the state read at the block.
- Ruled out: the admin slot 0 holds 0x26a5ee1f601c47c820cf102ce0d16092d062379e, an account with no code and nonce 54 at the block (admin-slot, admin-code, admin-nonce); changeAdmin is gated by onlyAdmin and no admin function changes code or releases long balances without the creator's signature.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: re-rated HIGH to CRITICAL (R3, the owner, 2026-12-25): nothing gets the funds out and no update path exists.

