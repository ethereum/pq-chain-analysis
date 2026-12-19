---
id: withdrawqueue-7cfb6bfa-signed-shortcut-lost
format: 2
title: A user whose account takes real code loses the signed order and cancel routes
status: confirmed
severity: INFORMATIONAL
justification: Only the signed route is lost, and only by an account moving to real code; the direct call does the
  same act.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  name: WithdrawQueue
  project: tenbin-labs
  code: verified
  code_url: https://etherscan.io/address/0x7cfb6bfa885f87af3376b88e1342e3889c173028#code
  copies: 17
  family: 8392f32af34bfad2d5a691e7c04dfda2
  upgradeable: 'no'
  admin: '0x0000000000417626ef34d62c4dc189b021603f2f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell depositors and receipt owners to place or cancel orders by calling the queue themselves before their
  account takes real code.
evidence_level: source
checks:
- id: rec-submit
  source: '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  file: src/base/Roles/WithdrawQueue.sol
  line: 592
  has: depositor = ECDSA.recover(hash, params.signatureParams.eip2612Signature);
  says: submitOrder recovers the depositor from the order hash with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp-submit
  source: '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  file: src/base/Roles/WithdrawQueue.sol
  lines:
  - 596
  - 598
  has: if (depositor != params.intendedDepositor) {
  says: the recovered address must be the depositor named in the call
  for:
  - evidence-1
  - what
- id: direct-submit
  source: '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  file: src/base/Roles/WithdrawQueue.sol
  lines:
  - 599
  - 602
  has: depositor = msg.sender;
  says: without a signature the depositor is the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec-cancel
  source: '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  file: src/base/Roles/WithdrawQueue.sol
  line: 332
  has: address signer = ECDSA.recover(hash, cancelSignature);
  says: cancelOrderWithSignature recovers the order owner with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cmp-cancel
  source: '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  file: src/base/Roles/WithdrawQueue.sol
  line: 333
  has: if (signer != ownerOf(orderIndex)) revert OnlyOrderOwnerCanCancel(signer, ownerOf(orderIndex));
  says: the recovered address must own the order receipt
  for:
  - evidence-2
  - what
- id: direct-cancel
  source: '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  file: src/base/Roles/WithdrawQueue.sol
  lines:
  - 312
  - 315
  has: function cancelOrder(uint256 orderIndex) external requiresAuth {
  says: cancelOrder requires the caller to own the order receipt
  for:
  - action
  - evidence-2
  - justification
  - what
- id: same-act
  source: '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  file: src/base/Roles/WithdrawQueue.sol
  line: 627
  has: orderAtQueueIndex[orderIndex].orderType = OrderType.REFUND;
  says: both cancel paths mark the order for refund
  for:
  - evidence-2
  - what
- id: ecdsa-throw
  source: '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 89
  - 93
  has: _throwError(error, errorArg);
  says: ECDSA.recover reverts when the recovery gives no address
  for:
  - what
- id: ecdsa-zero
  source: '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 166
  - 167
  has: revert ECDSAInvalidSignature();
  says: a zero recovery reverts with ECDSAInvalidSignature
  for:
  - what
- id: cap-submit
  call: '0x0b440af1dff563e79ebfddfe3f113175ceb2b0e0'
  fn: canCall(address,address,bytes4)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  - '0x13bd894c'
  is: true
  says: any caller is authorised for submitOrder
  for:
  - action
  - what
- id: cap-cancel
  call: '0x0b440af1dff563e79ebfddfe3f113175ceb2b0e0'
  fn: canCall(address,address,bytes4)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  - '0x514fcac7'
  is: true
  says: any caller is authorised for cancelOrder
  for:
  - action
  - evidence-2
  - what
- id: cap-cancel-sig
  call: '0x0b440af1dff563e79ebfddfe3f113175ceb2b0e0'
  fn: canCall(address,address,bytes4)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  - '0x5fbc4735'
  is: true
  says: any caller may relay a cancel signature
  for:
  - notes
- id: deposit-cap
  call: '0x0b440af1dff563e79ebfddfe3f113175ceb2b0e0'
  fn: canCall(address,address,bytes4)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0xE286d11f41511492564e6E6A44310005ab4a028e'
  - '0x0efe6a8b'
  is: false
  says: a plain address is not authorised to deposit at the teller
  for:
  - notes
- id: wrong-key
  call: '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  data: '0x13bd894c000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000004c4b40000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000011111111111111111111111111111111111111110000000000000000000000002222222222222222222222222222222222222222000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041860ea3bb1c446dc1b7ce0253a79263192def0f9ded9b2940de94e1e8b3d89f75592eec4e340dd417ae6f3e1fa6bc733cf83029c34cca9fcce6b809e7d8a47f6e1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xb29e778f00000000000000000000000011111111111111111111111111111111111111110000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: a valid signature from another key is recovered and refused for the named depositor
  for:
  - evidence-1
- id: wrong-caller
  call: '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  data: '0x13bd894c000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000004c4b40000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000022222222222222222222222222222222222222220000000000000000000000002222222222222222222222222222222222222222000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x5f539c3d00000000000000000000000022222222222222222222222222222222222222220000000000000000000000001111111111111111111111111111111111111111'
  says: the unsigned branch takes the caller as the depositor
  for:
  - evidence-1
- id: direct-ok
  call: '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  data: '0x13bd894c000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000004c4b40000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000011111111111111111111111111111111111111110000000000000000000000002222222222222222222222222222222222222222000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x6b702ee721745ff011c90b997daa85dd434ef5bd':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000000989680'
        '0xfc40ea33816453f766ebc0872d4b5152b468882abe7b6b35528069db4d6e41c4': '0x0000000000000000000000000000000000000000000000000000000000989680'
        '0x65dc8cf204f411c2eb772f4371dec79f670f2b44fd23a931c37342d973717ed6': '0x0000000000000000000000000000000000000000000000000000000000989680'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with the vault's share balance stubbed, the direct call creates order 1
  for:
  - notes
- id: latest
  call: '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  fn: latestOrder()(uint256)
  is: 0
  says: no order has ever been created here
  for:
  - evidence-3
  - what
- id: supply
  call: '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  fn: totalSupply()(uint256)
  is: 0
  says: no order receipt exists
  for:
  - evidence-3
  - what
- id: offer
  call: '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  fn: offerAsset()(address)
  is: '0x6b702ee721745ff011c90b997daa85dd434ef5bd'
  says: the offer asset is the Tenbin vault
  for:
  - notes
- id: vault-supply
  call: '0x6b702ee721745ff011c90b997daa85dd434ef5bd'
  fn: totalSupply()(uint256)
  is: 0
  says: the vault has issued no shares
  for:
  - evidence-3
  - what
- id: min
  call: '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  fn: minimumOrderSize()(uint256)
  is: 5000000
  says: the minimum order is 5,000,000 shares
  for:
  - notes
- id: paused
  call: '0xe286d11f41511492564e6e6a44310005ab4a028e'
  fn: isPaused()(bool)
  is: false
  says: the teller is not paused
  for:
  - notes
- id: asset
  call: '0xe286d11f41511492564e6e6a44310005ab4a028e'
  fn: isWithdrawSupported(address)(bool)
  args:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  is: true
  says: USDC withdrawals are supported, so the asset guard can pass
  for:
  - notes
- id: no-1271
  selector: '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no final ERC-1271 selector in the runtime code
  for:
  - notes
- id: no-1271-legacy
  selector: '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 selector in the runtime code
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the change: ecrecover returns nothing for an account with real code'
  for:
  - justification
  - what
- id: dep
  source: '0xe286d11f41511492564e6e6a44310005ab4a028e'
  file: src/base/Roles/TellerWithMultiAssetSupport.sol
  lines:
  - 258
  - 271
  has: function deposit(
  says: the teller mints shares on deposit, and deposit needs authorisation
  for:
  - what
- id: name
  call: '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  fn: name()(string)
  is: Tenbin Labs USDG Treasury Withdraw Queue
  says: the contract's own name names Tenbin Labs
  for:
  - project
- id: auth
  source: '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  file: lib/solmate/src/auth/Auth.sol
  lines:
  - 30
  - 36
  has: auth.canCall(user, address(this), functionSig)) || user == owner
  says: a caller passes requiresAuth if its authority allows it or it is the owner
  for:
  - notes
- id: teller
  call: '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  fn: tellerWithMultiAssetSupport()(address)
  is: '0xe286d11f41511492564e6e6a44310005ab4a028e'
  says: the queue's teller is set at the block
  for:
  - what
- id: vault-teller
  call: '0xe286d11f41511492564e6e6a44310005ab4a028e'
  fn: vault()(address)
  is: '0x6b702ee721745ff011c90b997daa85dd434ef5bd'
  says: the teller's vault is the queue's offer asset
  for:
  - what
- id: fee
  call: '0x7cfb6bfa885f87af3376b88e1342e3889c173028'
  fn: feeModule()(address)
  is: '0x27f757af23d04c87121a2c1227cc40c50df4edbc'
  says: the fee module is set at the block
  for:
  - notes
- id: teller-owner
  call: '0xe286d11f41511492564e6e6a44310005ab4a028e'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000417626ef34d62c4dc189b021603f2f'
  says: the teller that mints shares is owned by the Safe 0x0000...3f2f
  for:
  - evidence-3
  - what
- id: vault-owner
  call: '0x6b702ee721745ff011c90b997daa85dd434ef5bd'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000417626ef34d62c4dc189b021603f2f'
  says: the vault is owned by the same Safe
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7cfb6bfa-2, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verified source: submitOrder and cancelOrderWithSignature are ECDSA paths that sit beside the same
    act by direct call (submitOrder unsigned, cancelOrder), so an account that takes real code loses only the signed
    route. Both routes are dormant at the block (latestOrder 0, queue totalSupply 0, vault totalSupply 0), and the
    only reopener, the teller''s deposit, is owned by the Safe 0x0000...3f2f. The first refuter objected that the
    card named no reopener; the text now names the deposit and its owner Safe, and a fresh refuter agreed with no
    objection. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source shows submitOrder and cancelOrderWithSignature as ECDSA paths beside the same acts by direct call, both dormant at the block (no order, no shares), with the teller deposit and its owner Safe named as the reopener."
  claims: "1732f423ae16f2adfcb50fbfb53f2afec4e3d638ac204aff1b1914dd58d43afa"
related: []
---

## What happens

An order comes from the depositor's signature, relayed by anyone, or its call. Cancelling is the same: the owner signs or calls. Real code at that account loses only the signed way. Both routes are dormant: no order and no shares exist; the teller's deposit mints shares, under its owner Safe.

## Evidence

- [submitOrder](https://etherscan.io/address/0x7cfb6bfa885f87af3376b88e1342e3889c173028#code) recovers the depositor's signature and refuses any other address; without a signature it takes the caller as the depositor.
- [cancelOrderWithSignature](https://etherscan.io/address/0x7cfb6bfa885f87af3376b88e1342e3889c173028#code) recovers the order owner's signature; [cancelOrder](https://etherscan.io/address/0x7cfb6bfa885f87af3376b88e1342e3889c173028#code) does the same for that owner by a plain call.
- [The queue](https://etherscan.io/address/0x7cfb6bfa885f87af3376b88e1342e3889c173028#code) has no order and its vault has issued no shares, so both signed routes are dormant; the Safe 0x0000...3f2f owns the teller that mints them.

## Reviewer notes

### Mechanism

_verifyDepositor (WithdrawQueue.sol lines 571-602) hashes the order with the depositor's nonce, recovers the depositor with ECDSA when submitWithSignature is set, and reverts InvalidEip2612Signature unless the result is the intended depositor; the unsigned branch sets depositor to msg.sender and requires it to equal the intended depositor. submitOrder, cancelOrder and cancelOrderWithSignature are public capabilities on the RolesAuthority at 0x0b44..., so any caller passes requiresAuth. cancelOrderWithSignature (lines 322-335) recovers the receipt owner from the cancel hash and requires it to equal ownerOf(orderIndex); cancelOrder (lines 312-315) requires msg.sender to be that owner; both call _markOrderForRefund. Under EIP-8151 ecrecover returns nothing for an account with real code and OZ ECDSA.recover reverts; an EIP-7702 delegation is not real code and keeps signing. At the block latestOrder and totalSupply are 0 and the vault's totalSupply is 0, so no order exists and no shares can be offered; the vault's shares are minted by its teller's deposit, which a plain address cannot call: only the teller's owner or an address its authority allows. The queue is wired to that vault: its teller is set, the teller's vault is the queue's offer asset, and its fee module is set.

### Checks

- Header facts: this address alone, at block 26,438,999; 17 addresses run this code.
- Ruled out: an ERC-1271 path for an account with real code: neither isValidSignature selector is in the runtime code, and both routes call OZ ECDSA.recover, which reverts when the recovery gives nothing.
- Ruled out: a fixed gas amount: the recovery is a plain precompile call that forwards all gas, and the dossier lists no replay of this code, so nothing fails with nobody migrating.
- Ruled out: a stored signer or key set: the recovered address is compared with the depositor named in the call or with the order's receipt owner, never with a stored key, so there is no key to rotate.
- Ruled out: a different act on the direct side: cancelOrder and the unsigned submitOrder are the same acts for the same party, so the direct call is what remains, which is this pattern.
- Ruled out: the code not being in use here: no address runs this code by proxy, the queue has its own owner and authority, its teller and fee module are set, the teller's vault is the queue's offer asset, and 16 other addresses run the same code with their own state.
- Ruled out: a teller pause or an unsupported asset: isPaused() is false and USDC withdrawals are supported at the block.
- Ruled out: a dependence on the EIP-2612 permit: a depositor can use a plain ERC-20 approve (approvalMethod EIP20_APPROVE), and a failed permit falls back to an existing allowance (lines 605-620).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
