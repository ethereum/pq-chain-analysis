---
id: shortorder-76dc101c-own-signature-only-exit
format: 2
title: ShortOrder coupon exit stops if the admin account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The coupon leaves only by the admin's own ECDSA signature; if that account takes real code, the exit
  stops.
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  name: ShortOrder
  code: verified
  code_url: https://etherscan.io/address/0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
value:
  usd: 1
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Withdraw the coupon with nonActivationShortWithdrawal before the admin account takes real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: admin-slot
  storage: '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  slot: '0x0'
  is: '0x00000000000000000000000026a5ee1f601c47c820cf102ce0d16092d062379e'
  says: storage slot 0 holds the admin address, 0x26a5ee1f
  for:
  - admin
  - evidence-1
  - what
  - whose
- id: admin-code
  code: '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  is: empty
  says: the admin account holds no code at the block
  for:
  - notes
- id: coupon
  storage: '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  slot: '0x7b120e679e77c05b5dbd03e1a44dbc79a3e447e54e7b8b5a16a58350b4907b18'
  is: '0x000000000000000000000000000000000000000000000000000110d9316ec000'
  says: the order record keyed by the admin and the order hash holds a 0.0003 ETH coupon
  for:
  - evidence-1
  - what
  - whose
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  is: '300000000000000'
  says: the contract holds 0.0003 ETH at the block
  for:
  - evidence-1
  - what
- id: deposit-tx
  tx: '0xacc39791e34a391cfbc2cd9e14c00c381c1ff9d24e1603465d61b782a3209969'
  to: '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  ok: true
  says: the 2018 deposit transaction called the contract and succeeded
  for:
  - evidence-1
  - what
- id: deposit-sig
  call: '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  fn: returnAddress(bytes32,uint8,bytes32[2])(address)
  args:
  - '0xdedeb7432f1baed7bbd4741c31e6c66b5f86aa95a7acf0f21b5a2f5ea17b6063'
  - 27
  - - '0x9c14168ce09fe351da654e30144ded934434b7eea365d02f3479b2be489763dc'
    - '0x7fd7b69b505609f97aebc308115b4eb4fa8e6c1009bd74f846eb94e4dcdce48c'
  is: '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  says: the signature carried by the 2018 deposit transaction recovers to the admin
  for:
  - evidence-1
  - what
- id: deposit-coupon
  source: '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  file: ShortOrder.sol
  lines:
  - 123
  - 129
  has: orderRecord[msg.sender][orderHash].coupon = safeAdd(orderRecord[msg.sender][orderHash].coupon,msg.value);
  says: depositCoupon credits the coupon to the caller, who must be the signer
  for:
  - evidence-1
  - what
- id: coupon-log
  logs: '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  topic: '0x1ce6717d1698df77a2b1bc1fc506c0a33c97999d59ac460a55685740ae76bc45'
  from: 4870561
  to: 4870561
  count: 1
  has: 26a5ee1f601c47c820cf102ce0d16092d062379e
  says: the deposit emitted CouponDeposit with the admin as tokenUser[1]
  for:
  - evidence-1
  - evidence-2
  - what
- id: short-sig
  source: '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  file: ShortOrder.sol
  line: 256
  has: ',orderHash),v,rs[0],rs[1]) == msg.sender &&'
  says: nonActivationShortWithdrawal requires the recovered signer to be the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: short-pay
  source: '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  file: ShortOrder.sol
  line: 260
  has: msg.sender.transfer(orderRecord[msg.sender][orderHash].coupon);
  says: nonActivationShortWithdrawal pays the caller's own coupon
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: short-admin-call
  call: '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  data: '0x759f87120000000000000000000000002e071d2966aa7d8decb1005885ba1977d6038a6500000000000000000000000026a5ee1f601c47c820cf102ce0d16092d062379e000000000000000000000000000000000000000000000000002386f26fc10000000000000000000000000000000000000000000000000000000aa87bee538000000000000000000000000000000000000000000000000000000aa87bee53800000000000000000000000000000000000000000000000000000000000004a51c800000000000000000000000000000000000000000000000000000000004a522c00000000000000000000000000000000000000000000000000000000004a5290000000000000000000000000000000000000000000000000000110d9316ec00000000000000000000000000000000000000000000000000000005e4463332a4f000000000000000000000000000000000000000000000000000000000000001b9c14168ce09fe351da654e30144ded934434b7eea365d02f3479b2be489763dc7fd7b69b505609f97aebc308115b4eb4fa8e6c1009bd74f846eb94e4dcdce48c'
  from: '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  is: 0x
  says: nonActivationShortWithdrawal with the 2018 order's arguments succeeds from the admin
  for:
  - action
  - evidence-2
  - what
- id: short-stranger-call
  call: '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  data: '0x759f87120000000000000000000000002e071d2966aa7d8decb1005885ba1977d6038a6500000000000000000000000026a5ee1f601c47c820cf102ce0d16092d062379e000000000000000000000000000000000000000000000000002386f26fc10000000000000000000000000000000000000000000000000000000aa87bee538000000000000000000000000000000000000000000000000000000aa87bee53800000000000000000000000000000000000000000000000000000000000004a51c800000000000000000000000000000000000000000000000000000000004a522c00000000000000000000000000000000000000000000000000000000004a5290000000000000000000000000000000000000000000000000000110d9316ec00000000000000000000000000000000000000000000000000000005e4463332a4f000000000000000000000000000000000000000000000000000000000000001b9c14168ce09fe351da654e30144ded934434b7eea365d02f3479b2be489763dc7fd7b69b505609f97aebc308115b4eb4fa8e6c1009bd74f846eb94e4dcdce48c'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: the same call from another account reverts
  for:
  - what
- id: claim-only
  source: '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  file: ShortOrder.sol
  line: 216
  has: function claimDonations(address[2] tokenUser,uint[8] tokenMinMaxDMWCNonce,uint8 v,bytes32[2] rs) external
    onlyAdmin {
  says: claimDonations can be called only by the admin
  for:
  - evidence-2
  - what
- id: claim-sig
  source: '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  file: ShortOrder.sol
  lines:
  - 229
  - 231
  has: ',orderHash),v,rs[0],rs[1]) == tokenUser[1] && block.number > tokenMinMaxDMWCNonce[5]'
  says: claimDonations requires the recovered signer to be tokenUser[1] after the order's last window
  for:
  - evidence-2
  - justification
  - what
- id: claim-pay
  source: '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  file: ShortOrder.sol
  line: 233
  has: admin.transfer(safeAdd(orderRecord[tokenUser[1]][orderHash].coupon,orderRecord[tokenUser[1]][orderHash].balance));
  says: claimDonations sends the coupon and balance to the admin
  for:
  - evidence-2
  - what
  - whose
- id: claim-admin-call
  call: '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  data: '0x029a258a0000000000000000000000002e071d2966aa7d8decb1005885ba1977d6038a6500000000000000000000000026a5ee1f601c47c820cf102ce0d16092d062379e000000000000000000000000000000000000000000000000002386f26fc10000000000000000000000000000000000000000000000000000000aa87bee538000000000000000000000000000000000000000000000000000000aa87bee53800000000000000000000000000000000000000000000000000000000000004a51c800000000000000000000000000000000000000000000000000000000004a522c00000000000000000000000000000000000000000000000000000000004a5290000000000000000000000000000000000000000000000000000110d9316ec00000000000000000000000000000000000000000000000000000005e4463332a4f000000000000000000000000000000000000000000000000000000000000001b9c14168ce09fe351da654e30144ded934434b7eea365d02f3479b2be489763dc7fd7b69b505609f97aebc308115b4eb4fa8e6c1009bd74f846eb94e4dcdce48c'
  from: '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  is: 0x
  says: claimDonations with the 2018 order's arguments succeeds from the admin
  for:
  - evidence-2
  - what
- id: claim-stranger-call
  call: '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  data: '0x029a258a0000000000000000000000002e071d2966aa7d8decb1005885ba1977d6038a6500000000000000000000000026a5ee1f601c47c820cf102ce0d16092d062379e000000000000000000000000000000000000000000000000002386f26fc10000000000000000000000000000000000000000000000000000000aa87bee538000000000000000000000000000000000000000000000000000000aa87bee53800000000000000000000000000000000000000000000000000000000000004a51c800000000000000000000000000000000000000000000000000000000004a522c00000000000000000000000000000000000000000000000000000000004a5290000000000000000000000000000000000000000000000000000110d9316ec00000000000000000000000000000000000000000000000000000005e4463332a4f000000000000000000000000000000000000000000000000000000000000001b9c14168ce09fe351da654e30144ded934434b7eea365d02f3479b2be489763dc7fd7b69b505609f97aebc308115b4eb4fa8e6c1009bd74f846eb94e4dcdce48c'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: claimDonations from another account reverts
  for:
  - what
- id: place-dead
  source: '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  file: ShortOrder.sol
  lines:
  - 146
  - 154
  has: orderRecord[msg.sender][orderHash].balance > tokenMinMaxDMWCNonce[1]
  says: placeLong checks a caller balance above the minimum before the only write that raises balance
  for:
  - what
- id: exercise-dead
  source: '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  file: ShortOrder.sol
  lines:
  - 189
  - 195
  has: orderRecord[msg.sender][orderHash].balance > tokenMinMaxDMWCNonce[1]
  says: exerciseLong requires the same balance check, so it cannot pay out either
  for:
  - what
- id: withdraw-window
  source: '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  file: ShortOrder.sol
  lines:
  - 279
  - 286
  has: block.number <= tokenMinMaxDMWCNonce[5]
  says: nonActivationWithdrawal needs the order's window and the signer's signature
  for:
  - what
- id: withdraw-old-reverts
  call: '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  data: '0xe7ebc3480000000000000000000000002e071d2966aa7d8decb1005885ba1977d6038a6500000000000000000000000026a5ee1f601c47c820cf102ce0d16092d062379e000000000000000000000000000000000000000000000000002386f26fc10000000000000000000000000000000000000000000000000000000aa87bee538000000000000000000000000000000000000000000000000000000aa87bee53800000000000000000000000000000000000000000000000000000000000004a51c800000000000000000000000000000000000000000000000000000000004a522c00000000000000000000000000000000000000000000000000000000004a5290000000000000000000000000000000000000000000000000000110d9316ec00000000000000000000000000000000000000000000000000000005e4463332a4f000000000000000000000000000000000000000000000000000000000000001b9c14168ce09fe351da654e30144ded934434b7eea365d02f3479b2be489763dc7fd7b69b505609f97aebc308115b4eb4fa8e6c1009bd74f846eb94e4dcdce48c'
  from: '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  reverts: true
  says: nonActivationWithdrawal with the 2018 order's arguments reverts at the block
  for:
  - what
- id: buy-source
  source: '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  file: ShortOrder.sol
  lines:
  - 165
  - 170
  has: msg.value == amountNonceExpiry[0]
  says: buyLong forwards exactly the caller's msg.value to sellerShort[0]
  for:
  - what
- id: change-admin
  source: '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  file: ShortOrder.sol
  lines:
  - 79
  - 81
  has: function changeAdmin(address _admin) external onlyAdmin
  says: changeAdmin only changes the admin address; it moves no funds
  for:
  - notes
- id: no-1271
  bytecode: '0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d'
  has: 1626ba7e
  absent: true
  says: the runtime bytecode has no ERC-1271 selector
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address for an account with real code and still recovers a delegation
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-76dc101c, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: funds-locked violates the owner''s 2,300-gas ruling (#3455, AGENTS.md Severity): the
    coupon''s only ETH exit is a 2,300-gas transfer sent by the holder itself (nonActivationShortWithdrawal requires
    ecrecover == msg.sender; claimDonations is onlyAdmin), and the card names no receive code, so impact should
    be liveness; the ''stays locked'' wording in title, justification and what-3 should say the signed exit stops
    (the admin''s own wallet runs first, can vouch and takes the stipend), not that t (the card was edited after
    this answer)'
- who: reader-171, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved: ShortOrder (verified source, no proxy or upgrade) is not PQ-15: placeLong and exerciseLong
    cannot run (both require a balance above the minimum before the only write that raises it) and no long funds
    exist. Its only value is the admin''s 0.0003 ETH coupon deposited in 2018, which leaves only by the admin''s
    own ECDSA signature in nonActivationShortWithdrawal (caller''s own coupon) or claimDonations (admin-only, recovers
    tokenUser[1]); no direct or ERC-1271 path. PQ-16 own-signature-only-exit, migration notice, INFORMATIONAL, liveness.
    Corrected per refuter: impact liveness (the 2,300-gas transfer is sent by the holder itself, whose wallet runs
    first and can vouch; no receive code), title, justification and What happens now say the exit stops instead
    of the coupon staying locked. Fix: withdraw the coupon with nonActivationShortWithdrawal before the admin account
    takes real code. Confirmed (source).'
- who: "reader-171"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The coupon is held for the admin and both exits (nonActivationShortWithdrawal, claimDonations) require ecrecover to equal the admin, with no ERC-1271 path and no other function reaching the coupon; the admin is the sender and loser, so the amended vouch covers it."
  claims: "4faf6ff4cfdfd50cab0fcdb56d9545304b56c3d5a83e40f1108cd24a1eb14de5"
related: []
---

## What happens

It holds 0.0003 ETH, a coupon its admin deposited in 2018. The coupon leaves only by the admin's own ECDSA signature: nonActivationShortWithdrawal or claimDonations. If the admin account takes real code, neither path recovers and the exit stops; an EIP-7702 delegation keeps working.

## Evidence

- [The 2018 deposit](https://etherscan.io/tx/0xacc39791e34a391cfbc2cd9e14c00c381c1ff9d24e1603465d61b782a3209969) called the contract with the admin's signature; the coupon recorded under the admin and the contract's ETH balance are 0.0003 ETH.
- [ShortOrder](https://etherscan.io/address/0x76dc101cf28c5268f9562a281e9b720b7b7d6e2d#code) pays the caller's own coupon in nonActivationShortWithdrawal when ecrecover returns the caller; claimDonations is admin-only and recovers tokenUser[1], the admin.

## Reviewer notes

### Mechanism

ShortOrder's only value is a 0.0003 ETH coupon in orderRecord[admin][orderHash]; the admin is 0x26a5ee1f (slot 0), and deposit transaction 0xacc39791 carried the admin's signature. depositCoupon requires ecrecover to equal msg.sender (line 124) and credits the coupon to orderRecord[msg.sender][orderHash] (line 129). nonActivationShortWithdrawal (lines 241-263) requires ecrecover to equal msg.sender (line 256), the deposit expiry passed and the balance below the minimum (lines 257-258), then transfers the caller's coupon (line 260). claimDonations (lines 216-239) is onlyAdmin (line 216), requires ecrecover to equal tokenUser[1] (line 230) past the order's last window (line 231), and sends coupon and balance to the admin (line 233). For the 2018 order tokenUser[1] is the admin, so both paths need the admin's ECDSA signature. Under EIP-8151 an account with real code recovers to nothing (a 7702 delegation still recovers), so both fail and neither exit pays the coupon. placeLong, tokenFulfillmentDeposit and exerciseLong can never pass: each requires orderRecord[msg.sender][orderHash].balance > nonce[1] (lines 100, 150, 193), and the only write that raises balance is placeLong line 154, after that check, so it stays 0. nonActivationWithdrawal (lines 265-289) requires block <= nonce[5], passed here, and pays longBalance[msg.sender], never funded. buyLong (lines 158-174) sends exactly the caller's msg.value to sellerShort[0] and checks sellerShort[1]'s signature in the same call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The re-checked-signature shape of the old row: placeLong (lines 146-154) and exerciseLong (lines 189-195) require orderRecord[msg.sender][orderHash].balance > nonce[1] while balance is only raised after that require (line 154), so neither can run; nonActivationWithdrawal (lines 279-286) reverts because its block <= nonce[5] window has passed and would pay longBalance, never funded.
- Ruled out: A direct call that does the same without the signature: no; both exits of the coupon check ecrecover (lines 256 and 230).
- Ruled out: An ERC-1271 path: the runtime bytecode has no isValidSignature selector.
- Ruled out: A new admin freeing the coupon: changeAdmin (lines 79-81) only changes who may call claimDonations, which still requires ecrecover to equal tokenUser[1], the order's admin.
- Ruled out: buyLong draining the held ETH: it requires msg.value == amountNonceExpiry[0] and sends that same amount to sellerShort[0] (lines 165-170).
- Ruled out: Covered by the amended EIP-8151: the admin sends the transaction and is the one who loses, so the admin's own account can vouch for the signature in the same transaction; the card belongs in fixed/.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
