---
id: saleshub-0e292759-signed-shortcut-lost
format: 2
title: Depositors whose accounts take real code lose SalesHub's signed deposit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a depositor moves to real code that lacks ERC-1271; that depositor can still call
  deposit directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e292759f3b8189ccf3eb33c0ab0aee8da8f142a'
  name: SalesHub
  code: verified
  code_url: https://etherscan.io/address/0x40ea66c12c8c25ba23af964c50463f8b01ea2144#code
  proxy_of: '0x40ea66c12c8c25ba23af964c50463f8b01ea2144'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 2
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell cross-chain depositors to give their account's new real code ERC-1271, or to deposit directly, before
  migrating.
evidence_level: source
checks:
- id: comment
  source: '0x40ea66c12c8c25ba23af964c50463f8b01ea2144'
  file: src/SalesHub.sol
  line: 388
  has: // Cross-chain deposits via Composer with automatic refund on failure
  says: the source says depositWithSignature serves cross-chain deposits through a Composer
  for:
  - action
  - what
- id: sig
  source: '0x40ea66c12c8c25ba23af964c50463f8b01ea2144'
  file: src/SalesHub.sol
  line: 415
  has: if (!SignatureChecker.isValidSignatureNow(user, digest, signature)) {
  says: depositWithSignature reverts unless the named user signed the deposit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-credit
  source: '0x40ea66c12c8c25ba23af964c50463f8b01ea2144'
  file: src/SalesHub.sol
  line: 445
  has: deposits[saleHash][user] = currentUserDeposit + amount;
  says: the signed deposit is credited to the user
  for:
  - what
  - whose
- id: sig-pull
  source: '0x40ea66c12c8c25ba23af964c50463f8b01ea2144'
  file: src/SalesHub.sol
  lines:
  - 449
  - 451
  has: msg.sender,
  says: the signed deposit pulls the payment token from the caller
  for:
  - what
- id: direct-credit
  source: '0x40ea66c12c8c25ba23af964c50463f8b01ea2144'
  file: src/SalesHub.sol
  line: 375
  has: deposits[saleHash][msg.sender] = currentUserDeposit + amount;
  says: deposit credits the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: direct-pull
  source: '0x40ea66c12c8c25ba23af964c50463f8b01ea2144'
  file: src/SalesHub.sol
  lines:
  - 379
  - 381
  has: msg.sender,
  says: deposit pulls the payment token from the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: lib
  source: '0x40ea66c12c8c25ba23af964c50463f8b01ea2144'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 25
  - 28
  has: isValidERC1271SignatureNow(signer, hash, signature)
  says: the library tries ECDSA first and asks the signer through ERC-1271 only when that does not match
  for:
  - action
  - evidence-1
  - justification
  - what
- id: lib-version
  source: '0x40ea66c12c8c25ba23af964c50463f8b01ea2144'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  line: 2
  has: last updated v4.9.0
  says: the library is OpenZeppelin 4.9.0
  for:
  - evidence-1
  - what
- id: window
  source: '0x40ea66c12c8c25ba23af964c50463f8b01ea2144'
  file: src/SalesHub.sol
  line: 403
  has: if (currentTime >= sale.endTime) revert SaleEnded();
  says: signed deposits revert after the sale's end time
  for:
  - what
- id: endtime
  source: '0x40ea66c12c8c25ba23af964c50463f8b01ea2144'
  file: src/SalesHub.sol
  lines:
  - 804
  - 808
  has: tgeTimestamp < newEndTime
  says: a sale's end can only move to a time after now and not after its NFT's TGE
  for:
  - what
- id: create-role
  source: '0x40ea66c12c8c25ba23af964c50463f8b01ea2144'
  file: src/SalesHub.sol
  line: 247
  has: external onlyRole(OPERATOR_ROLE) returns (bytes32 saleHash) {
  says: createSale needs OPERATOR_ROLE
  for:
  - what
- id: count
  call: '0x0e292759f3b8189ccf3eb33c0ab0aee8da8f142a'
  fn: nextSaleId()(uint64)
  is: 1
  says: one sale has been created
  for:
  - what
- id: sale-state
  call: '0x0e292759f3b8189ccf3eb33c0ab0aee8da8f142a'
  fn: sales(bytes32)(address,uint40,uint40,address,uint16,uint16,uint32,uint8,uint8,address,uint8,bool,bool,bool,uint120,uint120,uint120,bytes32,bytes32,bytes32)
  args:
  - '0x657e38957c859368c49b580f010dae70cc0321c304be27db42a51bba31cb1827'
  is:
  - '0x3849e45c510b1f0f208ec71e840c650b1d655cd8'
  - 1780984800
  - 1786255200
  - '0x3849e45c510b1f0f208ec71e840c650b1d655cd8'
  - 0
  - 0
  - 3
  - 0
  - 1
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 2
  - false
  - true
  - false
  - 1987928
  - 10000000000000
  - 0
  - '0x8057fad5a5fa7f18160b7a689d49f15ac6aa4340b0057459a068cde796cc350d'
  - '0xa6e92fdc97928d04f379fd96c03e3c7abc67784f14e7857553a048ef6fd004c7'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: sale 0 is ACTIVE (state 1) with end time 1786255200 (2026-08-09)
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's time is 1794969479 (2026-11-18), after sale 0's end
  for:
  - what
- id: tge
  call: '0xb344f09de39f7c3a3a98240597c4e321496fc02b'
  fn: tgeTimestamp()(uint40)
  is: 1788899349
  says: sale 0's NFT has its TGE at 1788899349, before the block, so its end cannot be extended
  for:
  - what
- id: nft
  call: '0x32d75725827a0cba9124a417143f2b17e89f897a'
  fn: saleToNFT(bytes32)(address)
  args:
  - '0x657e38957c859368c49b580f010dae70cc0321c304be27db42a51bba31cb1827'
  is: '0xB344F09dE39F7C3a3a98240597C4e321496fC02B'
  says: the NFT contract of sale 0
  for:
  - what
- id: role-admin
  call: '0x0e292759f3b8189ccf3eb33c0ab0aee8da8f142a'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers OPERATOR_ROLE
  for:
  - what
- id: admin
  call: '0x0e292759f3b8189ccf3eb33c0ab0aee8da8f142a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xcee7690822d4fb43572c5ec99632b0c1725530a7'
  is: true
  says: the treasury Safe holds DEFAULT_ADMIN_ROLE
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0e292759f3b8189ccf3eb33c0ab0aee8da8f142a'
  is: 1986928
  says: the contract holds 1.99 USDC of depositors' payments
  for:
  - whose
- id: safe
  call: '0xcee7690822d4fb43572c5ec99632b0c1725530a7'
  fn: getThreshold()(uint256)
  is: 4
  says: the admin is a Safe that needs 4 owner signatures
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0e292759, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. SalesHub 0x0e292759''s depositWithSignature checks the depositor''s
    signature with OpenZeppelin 4.9 SignatureChecker, ECDSA first and ERC-1271 after, while deposit does the same
    act for the caller with no signature: a depositor whose account takes real code loses only the signed shortcut,
    PQ-19, INFORMATIONAL. The only sale ended and cannot be extended past its passed TGE; the admin Safe (4 signatures)
    can open new sales. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: depositWithSignature (SalesHub.sol:415) uses OZ 4.9 SignatureChecker, ECDSA before ERC-1271; deposit (334-386) is the direct twin; sale 0 state, end, TGE and Safe role re-read on node"
  claims: "4cf596ba2503f07137e6ff50e5a04a0b78b8a1b1c50e3390e367ef358d3553d4"
related: []
---

## What happens

SalesHub credits a deposit to a user who signed it while the caller pays (cross-chain); the user can also deposit directly. A user whose account takes real code counts only if it answers ERC-1271; an EIP-7702 delegation still works. Its one sale ended in August 2026; the admin Safe can open more.

## Evidence

- [depositWithSignature](https://etherscan.io/address/0x40ea66c12c8c25ba23af964c50463f8b01ea2144#code) checks the user's signature with OpenZeppelin 4.9 SignatureChecker: ECDSA first, then ERC-1271.
- [deposit](https://etherscan.io/address/0x40ea66c12c8c25ba23af964c50463f8b01ea2144#code) does the same act with no signature, crediting and charging the caller.

## Reviewer notes

### Mechanism

depositWithSignature (SalesHub.sol 389-456) takes user and signature, bumps nonces[user], hashes an EIP-712 DepositWithSignature(saleHash,user,amount,nonce) and requires SignatureChecker.isValidSignatureNow(user, digest, signature) (line 415). The library (OpenZeppelin 4.9.0, lines 24-29) tries ECDSA.tryRecover first and, when that does not match, calls isValidSignature on the user with the full signature. It then checks the whitelist leaf for user, credits deposits[saleHash][user] (445) and pulls the payment token from msg.sender (449-453); the comment at 388 says this is for cross-chain deposits via a Composer. deposit (334-386) does the same with msg.sender as the user and the payer. Under EIP-8151 a user whose account has real code recovers nothing, so the signed path counts only if that code answers ERC-1271. At block 26,438,999 nextSaleId is 1; sale 0 is ACTIVE (state 1) with endTime 1786255200, before the block time 1794969479, so both deposit paths revert SaleEnded (403). updateEndTime cannot extend it: the new end must be after now and not after the NFT's tgeTimestamp 1788899349 (804-808). New sales need OPERATOR_ROLE (247), whose role admin is DEFAULT_ADMIN_ROLE, held by the 4-of-13 treasury Safe, which can grant it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: breaks by itself: the recovery passes all gas through the library; no fixed gas amount and no replay in the dossier.
- Ruled out: rechecked later: the signature is checked in the same call that uses it, before anything is credited.
- Ruled out: path closed for good: sale 0 cannot be reopened (tgeTimestamp before the block), but the admin Safe can grant OPERATOR_ROLE and new sales can be created with the validator's signature, so the path is dormant, not closed.
- Ruled out: ERC-1271 first: OpenZeppelin 4.9 tries ECDSA first, so a depositor whose new code does not answer ERC-1271 loses the signed path.
- Ruled out: the validator's signature on createSale and finalizeSale is a separate card on this contract (rotate the validator key).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
