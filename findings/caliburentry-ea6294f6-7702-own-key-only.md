---
id: caliburentry-ea6294f6-7702-own-key-only
format: 2
title: Account's funds lock if it takes Uniswap's Calibur logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; it can keep the delegation or register
  another key first.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea6294f6d4b231141f04562887a0d06f8df3bd49'
  name: CaliburEntry
  project: uniswap
  code: verified
  code_url: https://etherscan.io/address/0x000000005c84f8fd50b21cac312528a64437030e#code
  copies: 47256
  family: '0xbcfbc39b8d77080ae920b2cc359a1be7d07bbb0a8e8b5d3dd1aa47b61b9c7254'
value:
  usd: 983054
  whose: users
  basis: held
activity:
  txs_90d: 452
impact: funds-locked
action: Tell Calibur account holders to keep the EIP-7702 delegation, or register another key, before taking real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0xea6294f6d4b231141f04562887a0d06f8df3bd49'
  is: delegation
  target: '0x000000005c84f8fd50b21cac312528a64437030e'
  says: the account's code is an EIP-7702 delegation to the verified CaliburEntry logic
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0xea6294f6d4b231141f04562887a0d06f8df3bd49'
  is: 165
  says: 'the account has sent 165 transactions: an EOA in use'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xea6294f6d4b231141f04562887a0d06f8df3bd49'
  is: '544761070201342158038'
  says: the account holds 544.76 ETH
  for:
  - evidence-3
- id: keys
  call: '0xea6294f6d4b231141f04562887a0d06f8df3bd49'
  fn: keyCount()(uint256)
  is: '0'
  says: the account has no registered key beside its root key
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: rootkey
  call: '0xea6294f6d4b231141f04562887a0d06f8df3bd49'
  fn: getKey(bytes32)((uint8,bytes))
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is:
  - 2
  - '0x000000000000000000000000ea6294f6d4b231141f04562887a0d06f8df3bd49'
  says: the root key is a secp256k1 key equal to the account's own address
  for:
  - what
  - whose
- id: rootsrc
  source: '0x000000005c84f8fd50b21cac312528a64437030e'
  file: src/libraries/KeyLib.sol
  lines:
  - 57
  - 58
  has: 'return Key({keyType: KeyType.Secp256k1, publicKey: abi.encode(address(this))});'
  says: the root key is the address the code runs at
  for:
  - evidence-1
  - what
- id: getkey
  source: '0x000000005c84f8fd50b21cac312528a64437030e'
  file: src/KeyManagement.sol
  line: 74
  has: if (keyHash.isRootKey()) return KeyLib.toRootKey();
  says: key hash zero always resolves to the root key
  for:
  - evidence-1
  - what
- id: recover
  source: '0x000000005c84f8fd50b21cac312528a64437030e'
  file: src/libraries/KeyLib.sol
  lines:
  - 71
  - 73
  has: 'address result = ECDSA.tryRecoverCalldata(_hash, signature); isValid = result == address(0) ? false : result
    == abi.decode(key.publicKey, (address));'
  says: a secp256k1 key is checked by ECDSA recovery compared with the key's address
  for:
  - evidence-1
  - what
- id: p256
  source: '0x000000005c84f8fd50b21cac312528a64437030e'
  file: src/libraries/KeyLib.sol
  lines:
  - 74
  - 81
  has: isValid = P256.verify(EfficientHashLib.sha2(_hash), r, s, x, y);
  says: a registered P-256 key is checked without ecrecover
  for:
  - action
  - justification
- id: uop
  source: '0x000000005c84f8fd50b21cac312528a64437030e'
  file: src/Calibur.sol
  lines:
  - 117
  - 120
  has: validationData = KeyLib.toRootKey().verify(userOpHash, userOp.signature)
  says: a raw user-operation signature is checked against the root key
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0x000000005c84f8fd50b21cac312528a64437030e'
  file: src/Calibur.sol
  lines:
  - 159
  - 163
  has: rootKey.verify(digest, wrappedSignature)
  says: a raw ERC-1271 signature is checked against the root key
  for:
  - evidence-1
  - what
- id: signed
  source: '0x000000005c84f8fd50b21cac312528a64437030e'
  file: src/Calibur.sol
  lines:
  - 255
  - 257
  has: Key memory key = getKey(signedBatchedCall.keyHash); bool isValid = key.verify(digest, signature); if (!isValid)
    revert ICalibur.InvalidSignature();
  says: a signed batch runs only when the signature verifies for the key it names, the root key or a registered
    one
  for:
  - action
  - evidence-1
  - what
- id: direct
  source: '0x000000005c84f8fd50b21cac312528a64437030e'
  file: src/Calibur.sol
  lines:
  - 64
  - 66
  has: bytes32 keyHash = msg.sender.toKeyHash(); if (!_isOwnerOrValidKey(keyHash)) revert Unauthorized();
  says: a direct batch runs only for the account itself or a registered unexpired key
  for:
  - evidence-2
  - what
- id: tokeyhash
  source: '0x000000005c84f8fd50b21cac312528a64437030e'
  file: src/libraries/KeyLib.sol
  line: 64
  has: if (caller == address(this)) return ROOT_KEY_HASH;
  says: a call from the account itself counts as the root key
  for:
  - evidence-2
  - what
- id: register
  source: '0x000000005c84f8fd50b21cac312528a64437030e'
  file: src/KeyManagement.sol
  line: 23
  has: function register(Key memory key) external onlyThis {
  says: the account can register another key through its own call or batch
  for:
  - action
  - justification
- id: contact
  source: '0x000000005c84f8fd50b21cac312528a64437030e'
  file: src/Calibur.sol
  line: 38
  has: /// @custom:security-contact security@uniswap.org
  says: the verified Calibur source names Uniswap as its security contact
  for:
  - action
  - what
- id: entry
  source: '0x000000005c84f8fd50b21cac312528a64437030e'
  file: src/CaliburEntry.sol
  lines:
  - 42
  - 44
  has: contract CaliburEntry layout at
  says: the logic the account delegates to is CaliburEntry, under the Uniswap.Calibur storage namespace
  for:
  - name
  - what
- id: nalw
  call: '0xea6294f6d4b231141f04562887a0d06f8df3bd49'
  fn: nativeAllowance(address)(uint256)
  args:
  - '0x00000000e20E49e6dCeE6e8283A0C090578F0fb9'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: ERC20ETH keeps its default unlimited native allowance at this account
  for:
  - notes
- id: pull
  call: '0xea6294f6d4b231141f04562887a0d06f8df3bd49'
  fn: transferFromNative(address,address,uint256)(bool)
  args:
  - '0xea6294f6d4b231141f04562887a0d06f8df3bd49'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xc45cb513'
  says: a plain address cannot pull the account's ETH (AllowanceExceeded)
  for:
  - notes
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ea6294f6, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Live EOA (nonce 165, 544.76 ETH) delegated by EIP-7702 to Uniswap''s verified Calibur (CaliburEntry
    0x0000...030e). Calibur''s root key is the account itself, checked by ECDSA against address(this); registered
    keys (secp256k1, P-256, WebAuthn) can stand beside it, but this account has none at the block (keyCount 0, no
    hooks, no expiry). Direct execute runs only for the account or a registered key; user operations go through
    EntryPoint v0.8 with the root signature; ERC-1271 falls back to the same root-key check, so the ERC-7914 ERC20ETH/Permit2
    pull is no exit either. Re-rated LOW -> INFORMATIONAL PQ-20 migration notice, impact funds-locked. Action: keep
    the delegation or register another key first (a register call from the account succeeds at the block). The sibling
    rotate-signer row on this address is removed: no registered key exists, and a later secp256k1 key could call
    execute directly. Refuter agreed with no objection; reader read the sheet, no correction.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (47,265 to 47,256) and family changed: the accounts on the delegate at the card's block by XATU's code changes, 300 at random read on the node."
  claims: "50936a25e6a4b04b67119a0a5852a791e45bb3489915da97f7d03a7857610a01"
related: []
---

## What happens

This account runs Uniswap's Calibur logic through an EIP-7702 delegation, which keeps working. It has no registered key, so its signed calls and ERC-1271 replies count only if they recover to the account itself. As real code it could not sign, and EIP-3607 blocks it from sending: funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0x000000005c84f8fd50b21cac312528a64437030e#code) checks the root key with ECDSA against the account's own address; registered keys can stand beside it.
- Its [direct execute](https://etherscan.io/address/0x000000005c84f8fd50b21cac312528a64437030e#code) runs only for the account itself or a registered key, and this account has none.
- The [account](https://etherscan.io/address/0xea6294f6d4b231141f04562887a0d06f8df3bd49) delegates to this logic and holds 544.76 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 165) whose code is the EIP-7702 indicator to CaliburEntry 0x0000...030e (verified, not upgradeable). Calibur has a root key, the account itself (keyHash 0), and registered keys (P-256, WebAuthn, secp256k1) stored per account, added only by register (onlyThis). At the block keyCount() is 0 and getKey(0) is the account's address. Every signed path ends in KeyLib.verify; for secp256k1, ECDSA recovery compared with the key's address (72-73). validateUserOp, isValidSignature and execute(SignedBatchedCall) check the root key or getKey(keyHash) (117-130, 159-180, 255-257); executeUserOp runs only after validateUserOp. execute(BatchedCall) accepts msg.sender only when it is the account or a registered unexpired key (64-66). Under EIP-8151 the delegated account still recovers. With this logic as real code, the root key could not sign, EIP-3607 stops the account sending, and no registered key could act.

### Checks

- Header facts: this address alone, at block 26,438,999; 47,256 accounts delegate to this code.
- Ruled out: a stored key or ERC-1271 path: the code supports registered keys, but keyCount() is 0 and getKey(0) is the account itself.
- Ruled out: a direct path: execute(BatchedCall) needs the account or a registered key as caller; real code cannot send transactions.
- Ruled out: ERC-7914: ERC20ETH keeps its default unlimited native allowance here; it pulls ETH for spenders approved on ERC20ETH, not for the holder (its source not read). A plain caller of transferFromNative reverts.
- Ruled out: breaks-by-itself: the family replays (other accounts) succeed under EIP-8151 alone; 0x4335...c02b reverts under eip8151_self_real_code but is another account's transaction whose calls were not read: not cited.
- Ruled out: related row rotate-signer-before-migrating on this address concerns registered keys, of which it has none; decided on its own.
- Ruled out: unused-implementation: a live account (nonce 165, 544.76 ETH), not the logic; the other accounts are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 47,265 -> 47,256, every account on the delegate at block 26,438,999 (#3670).
