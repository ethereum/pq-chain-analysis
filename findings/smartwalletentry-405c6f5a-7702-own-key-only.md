---
id: smartwalletentry-405c6f5a-7702-own-key-only
format: 2
title: Account's funds lock if it takes its SmartWalletEntry logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; it can keep the delegation or add an owner
  first.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x405c6f5acd29dc6b72f3cce8e4f6a76fa3d53c7a'
  name: SmartWalletEntry
  code: verified
  code_url: https://etherscan.io/address/0xe40ccb2d94975c51bff0c004efdfd9b3a5796fa4#code
  copies: 9169
  family: '0x5cbad49890dec4ae069d37e3f2820e1bd49cd1010776050552f14be57605c0e7'
value:
  usd: 117206
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
action: Tell SmartWalletEntry account holders to keep the EIP-7702 delegation, or add another owner such as a passkey,
  before taking real code.
evidence_level: source
checks:
- id: deleg
  code: '0x405c6f5acd29dc6b72f3cce8e4f6a76fa3d53c7a'
  is: delegation
  target: '0xe40ccb2d94975c51bff0c004efdfd9b3a5796fa4'
  says: the account's code is an EIP-7702 delegation to the verified SmartWalletEntry logic
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0x405c6f5acd29dc6b72f3cce8e4f6a76fa3d53c7a'
  is: 3
  says: 'the account has a nonce of 3: it is an EOA in use'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x405c6f5acd29dc6b72f3cce8e4f6a76fa3d53c7a'
  is: '64949829262265480253'
  says: the account holds 64.95 ETH
  for:
  - evidence-3
- id: owners
  call: '0x405c6f5acd29dc6b72f3cce8e4f6a76fa3d53c7a'
  fn: ownerCount()(uint256)
  is: '0'
  says: the account has no registered owner
  for:
  - evidence-3
  - what
- id: keys
  call: '0x405c6f5acd29dc6b72f3cce8e4f6a76fa3d53c7a'
  fn: getOwnerKeys()(bytes32[])
  is: []
  says: the owner key list is empty
  for:
  - evidence-3
  - what
- id: selfkey
  call: '0x405c6f5acd29dc6b72f3cce8e4f6a76fa3d53c7a'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x306f59c6d60cfb32c7a3f2cd12952e7e1834d23bd93ede18b870d1af38779c70'
  is: '0x0000000000000000000000000000000000000001'
  says: the hash of the account's own address maps to the built-in ECDSA validator
  for:
  - evidence-1
  - what
- id: name
  source: '0xe40ccb2d94975c51bff0c004efdfd9b3a5796fa4'
  file: src/SmartWalletEntry.sol
  line: 9
  has: contract SmartWalletEntry is SmartWallet
  says: the verified logic is SmartWalletEntry
  for:
  - action
  - name
  - what
- id: builtin
  source: '0xe40ccb2d94975c51bff0c004efdfd9b3a5796fa4'
  file: src/OwnerManager.sol
  lines:
  - 177
  - 178
  has: if (keyHash == keccak256(abi.encodePacked(address(this)))) { return Static.ECDSA_VALIDATOR_ADDRESS;
  says: the account's own key is a built-in owner checked by ECDSA
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: ecdsa
  source: '0xe40ccb2d94975c51bff0c004efdfd9b3a5796fa4'
  file: src/libraries/ECDSAValidatorLib.sol
  line: 47
  has: return keccak256(abi.encodePacked(recoveredSigner)) == keyHash;
  says: the ECDSA validator compares the recovered address's hash with the owner's key hash
  for:
  - evidence-1
  - justification
  - what
- id: own1271
  source: '0xe40ccb2d94975c51bff0c004efdfd9b3a5796fa4'
  file: src/SmartWallet.sol
  lines:
  - 322
  - 327
  has: recovered == address(this)
  says: a 65-byte ERC-1271 signature counts only if it recovers to the account itself
  for:
  - evidence-1
  - what
- id: onlyowner
  source: '0xe40ccb2d94975c51bff0c004efdfd9b3a5796fa4'
  file: src/SmartWallet.sol
  lines:
  - 57
  - 62
  has: bytes32 keyHash = keccak256(abi.encodePacked(msg.sender));
  says: execute's gate takes the caller's address as the owner key
  for:
  - evidence-2
  - what
- id: plain
  call: '0x405c6f5acd29dc6b72f3cce8e4f6a76fa3d53c7a'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1234567890123456789012345678901234567890'
  reverts: true
  says: execute from a plain address reverts (InvalidCaller)
  for:
  - evidence-2
  - what
- id: addowner
  source: '0xe40ccb2d94975c51bff0c004efdfd9b3a5796fa4'
  file: src/OwnerManager.sol
  lines:
  - 29
  - 33
  has: function addOwner(
  says: the account itself can add an owner with its own validator
  for:
  - action
  - evidence-1
  - justification
- id: passkey
  source: '0xe40ccb2d94975c51bff0c004efdfd9b3a5796fa4'
  file: src/ValidationManager.sol
  line: 46
  has: if (validator == Static.PASSKEY_VALIDATOR_ADDRESS) {
  says: a passkey owner is checked by the built-in P-256 validator, not by ecrecover
  for:
  - action
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: factory
  call: '0xe40ccb2d94975c51bff0c004efdfd9b3a5796fa4'
  fn: getImmutableFactory()(address)
  reverts: true
  says: read on the logic's own code, the factory lookup reverts, so initialize (onlyFactory) cannot run there
  for:
  - notes
- id: owntx
  tx: '0x61d2fe668ed2a87650bf44a95c57a6b2245a298ecdc737b38d3da594c3ddc8ad'
  to: '0x405c6f5acd29dc6b72f3cce8e4f6a76fa3d53c7a'
  ok: true
  says: the account sent itself an execute batch, its own key acting directly
  for:
  - notes
- id: approvelogs
  logs: '0x405c6f5acd29dc6b72f3cce8e4f6a76fa3d53c7a'
  topic: '0xae3081362f5cff863fa05de78990074e36cb6c42b0500ce13d20d8e913dc188d'
  from: 25650856
  to: 26438999
  count: 0
  says: no ApproveToken from this account since it delegated (block 25,650,856)
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-405c6f5a-own, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account (nonce 3, 64.95 ETH) delegated to verified SmartWalletEntry 0xe40c...6fa4 since
    block 25,650,856 (its first transaction, a type-4 delegation). Its own address maps to the built-in ECDSA validator
    and isValidSignature accepts only a recovery to itself; ownerCount() is 0. Re-rated LOW -> INFORMATIONAL PQ-20
    notice, impact funds-locked: if the account took the logic as real code, no signed path recovers it and EIP-3607
    stops it sending; transferFromNative needs an allowance and none exists. Fix: keep the delegation or add an
    owner such as a passkey (P-256 verifier at 0x100) first; addOwner works today from the account. Reader correction:
    answered the author''s question on in-wallet allowances by scanning ApproveToken logs (topic 0xae30...188d)
    from the delegation block to 26,438,999 in 10,000-block windows: none; added that logs check (count 0) to the
    account bullet and removed the question, so the card is confirmed. Refuter agreed with no objection.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 9,169, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "7ce298fbd281259801777b73304d70d6bdf6fc7efb44e7fd2ed307d433d3081c"
related: []
---

## What happens

This account runs SmartWalletEntry logic through an EIP-7702 delegation, which keeps working. It has no registered owner, so its signatures count only if they recover to the account itself. As real code its key stops counting and EIP-3607 blocks sending: funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0xe40ccb2d94975c51bff0c004efdfd9b3a5796fa4#code) accepts the account's own key only if ECDSA recovers its address; added owners can stand beside it.
- Its [execute](https://etherscan.io/address/0xe40ccb2d94975c51bff0c004efdfd9b3a5796fa4#code) runs only for a caller that is the account or a registered owner; a plain address is refused.
- The [account](https://etherscan.io/address/0x405c6f5acd29dc6b72f3cce8e4f6a76fa3d53c7a) delegates to this logic, has no registered owner, holds 64.95 ETH and has granted no in-wallet allowance since it delegated.

## Reviewer notes

### Mechanism

EOA (nonce 3) whose code is the EIP-7702 indicator to SmartWalletEntry 0xe40c...6fa4 (verified). Owners are key hashes mapped to a validator: built-in ECDSA (1), built-in passkey (2) or an external contract. getVerifiedValidator (OwnerManager 177-178) always gives the hash of address(this) the ECDSA validator: the own key is a built-in owner. ECDSAValidatorLib (43-47) compares the recovered address's hash with the key hash; validateUserOp, executeWithRelayer and isValidSignature use it, and a 65-byte ERC-1271 signature must recover to address(this) (SmartWallet 322-327). execute (onlyOwner, 57-66) needs the account or a registered owner as caller. ownerCount() is 0: only the own key signs. As a delegation it keeps recovering under EIP-8151; as real code no owner could sign and EIP-3607 stops sending. addOwner (onlySelf, 29-35) can add a passkey first. transferFromNative lets a spender with an in-wallet allowance pull ETH unsigned (see questions).

### Checks

- Header facts: this address alone, at block 26,438,999; 9,169 accounts delegate to this code.
- Ruled out: a stored owner or ERC-1271 route beside the own key: supported by the code, but ownerCount() is 0 and getOwnerKeys() empty.
- Ruled out: a direct path: execute needs the account or a registered owner as caller (a plain address reverts); real code cannot send.
- Ruled out: initialize as real code: getImmutableFactory reverts on the logic's own code, so onlyFactory does not open.
- Ruled out: breaks-by-itself: ECDSA.tryRecover forwards all gas; the family replays are other accounts' transactions (0xc2f1...ec83 fails only with the logic as real code): not cited.
- Ruled out: related row rotate-signer-before-migrating here: it concerns registered owners, of which there are none; decided on its own.
- Ruled out: unused-implementation: a live account (nonce 3, 64.95 ETH, own execute batch 0x61d2...c8ad); the other 9,171 accounts are their own rows.
- Ruled out: reader: the open question on its ApproveToken logs is answered by the reader's scan from its delegation block 25,650,856 (the earliest block its code is this delegation) to 26,438,999: none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 9,172 -> 9,169, every account on the delegate at block 26,438,999 (#3670); 1 left out, in another delegate's list.
