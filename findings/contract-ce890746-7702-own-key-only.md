---
id: contract-ce890746-7702-own-key-only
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
  address: '0xce890746664e17a3220e1f64d1b7f86c1e4be4b2'
  project: uniswap
  code: verified
  code_url: https://etherscan.io/address/0x000000009b1d0af20d8c6d0a44e162d11f9b8f00#code
  copies: 145861
  family: '0xbb1a21a37f4391e14c4817bca5df4ed60b84e372053b367731ccd8ab0fb6daf1'
value:
  usd: 1083814
  whose: users
  basis: held
activity:
  txs_90d: 128
impact: funds-locked
action: Tell Calibur account holders to keep the EIP-7702 delegation, or register another key, before taking real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0xce890746664e17a3220e1f64d1b7f86c1e4be4b2'
  is: delegation
  target: '0x000000009b1d0af20d8c6d0a44e162d11f9b8f00'
  says: the account's code is an EIP-7702 delegation to the verified CaliburEntry logic
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xce890746664e17a3220e1f64d1b7f86c1e4be4b2'
  is: 64
  says: 'the account has sent 64 transactions: an EOA in use'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xce890746664e17a3220e1f64d1b7f86c1e4be4b2'
  is: '600597106226581945469'
  says: the account holds 600.60 ETH
  for:
  - evidence-3
- id: keys
  call: '0xce890746664e17a3220e1f64d1b7f86c1e4be4b2'
  fn: keyCount()(uint256)
  is: '0'
  says: the account has no registered key beside its root key
  for:
  - evidence-2
  - justification
  - what
- id: rootkey
  call: '0xce890746664e17a3220e1f64d1b7f86c1e4be4b2'
  fn: getKey(bytes32)((uint8,bytes))
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is:
  - 2
  - '0x000000000000000000000000ce890746664e17a3220e1f64d1b7f86c1e4be4b2'
  says: the root key is a secp256k1 key equal to the account's own address
  for:
  - what
  - whose
- id: rootsrc
  source: '0x000000009b1d0af20d8c6d0a44e162d11f9b8f00'
  file: src/pkgs/calibur/src/libraries/KeyLib.sol
  lines:
  - 45
  - 47
  has: 'return Key({keyType: KeyType.Secp256k1, publicKey: abi.encode(address(this))});'
  says: the root key is the address the code runs at
  for:
  - evidence-1
  - what
- id: getkey
  source: '0x000000009b1d0af20d8c6d0a44e162d11f9b8f00'
  file: src/pkgs/calibur/src/KeyManagement.sol
  line: 60
  has: if (keyHash.isRootKey()) return KeyLib.toRootKey();
  says: key hash zero always resolves to the root key
  for:
  - evidence-1
  - what
- id: recover
  source: '0x000000009b1d0af20d8c6d0a44e162d11f9b8f00'
  file: src/pkgs/calibur/src/libraries/KeyLib.sol
  lines:
  - 60
  - 61
  has: address result = ECDSA.tryRecoverCalldata(_hash, signature);
  says: a secp256k1 key is checked by ECDSA recovery compared with the key's address
  for:
  - evidence-1
  - what
- id: p256
  source: '0x000000009b1d0af20d8c6d0a44e162d11f9b8f00'
  file: src/pkgs/calibur/src/libraries/KeyLib.sol
  line: 67
  has: isValid = P256.verify(EfficientHashLib.sha2(_hash), r, s, x, y);
  says: a registered P-256 key is checked without ecrecover
  for:
  - action
  - justification
- id: uop
  source: '0x000000009b1d0af20d8c6d0a44e162d11f9b8f00'
  file: src/pkgs/calibur/src/Calibur.sol
  lines:
  - 118
  - 119
  has: bool isValid = key.verify(userOpHash, signature);
  says: a user operation's signature is checked against the key it names, the root key or a registered one
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0x000000009b1d0af20d8c6d0a44e162d11f9b8f00'
  file: src/pkgs/calibur/src/Calibur.sol
  lines:
  - 146
  - 147
  has: if (KeyLib.toRootKey().verify(digest, wrappedSignature)) {
  says: a raw ERC-1271 signature is checked against the root key
  for:
  - evidence-1
  - what
- id: signed
  source: '0x000000009b1d0af20d8c6d0a44e162d11f9b8f00'
  file: src/pkgs/calibur/src/Calibur.sol
  lines:
  - 219
  - 221
  has: bool isValid = key.verify(digest, signature);
  says: a signed batch runs only when the signature verifies for the key it names, the root key or a registered
    one
  for:
  - action
  - evidence-1
  - what
- id: direct
  source: '0x000000009b1d0af20d8c6d0a44e162d11f9b8f00'
  file: src/pkgs/calibur/src/Calibur.sol
  lines:
  - 67
  - 68
  has: if (!_isOwnerOrValidKey(keyHash)) revert Unauthorized();
  says: a direct batch runs only for the account itself or a registered unexpired key
  for:
  - evidence-2
  - what
- id: tokeyhash
  source: '0x000000009b1d0af20d8c6d0a44e162d11f9b8f00'
  file: src/pkgs/calibur/src/libraries/KeyLib.sol
  line: 52
  has: if (caller == address(this)) return ROOT_KEY_HASH;
  says: a call from the account itself counts as the root key
  for:
  - evidence-2
  - what
- id: register
  source: '0x000000009b1d0af20d8c6d0a44e162d11f9b8f00'
  file: src/pkgs/calibur/src/KeyManagement.sol
  line: 21
  has: function register(Key memory key) external onlyThis {
  says: the account can register another key through its own call or batch
  for:
  - action
  - justification
- id: contact
  source: '0x000000009b1d0af20d8c6d0a44e162d11f9b8f00'
  file: src/pkgs/calibur/src/Calibur.sol
  line: 38
  has: /// @custom:security-contact security@uniswap.org
  says: the verified Calibur source names Uniswap as its security contact
  for:
  - action
  - what
- id: entry
  source: '0x000000009b1d0af20d8c6d0a44e162d11f9b8f00'
  file: src/pkgs/calibur/src/CaliburEntry.sol
  lines:
  - 42
  - 44
  has: contract CaliburEntry is Calibur layout at
  says: the logic the account delegates to is CaliburEntry, under the Uniswap.Calibur.1.0.0 storage namespace
  for:
  - what
- id: nalw
  call: '0xce890746664e17a3220e1f64d1b7f86c1e4be4b2'
  fn: nativeAllowance(address)(uint256)
  args:
  - '0x00000000e20E49e6dCeE6e8283A0C090578F0fb9'
  is: '0'
  says: ERC20ETH has no native allowance at this account
  for:
  - notes
- id: pull
  call: '0xce890746664e17a3220e1f64d1b7f86c1e4be4b2'
  fn: transferFromNative(address,address,uint256)(bool)
  args:
  - '0xce890746664e17a3220e1f64d1b7f86c1e4be4b2'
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
- who: r-ce890746, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Live EOA (nonce 64, 600.60 ETH) delegated by EIP-7702 to Uniswap''s verified CaliburEntry build
    0x0000...8f00, with no registered key at the block (keyCount 0), so only the root key (the account itself, checked
    by ECDSA) signs; this build gives ERC20ETH no native allowance, and multicall keeps the caller, so no exit without
    that key. Re-rated LOW -> INFORMATIONAL PQ-20 migration notice, impact funds-locked. Header left unnamed: the
    account itself has no verified name (the logic''s name is in the text and link). Action: keep the delegation
    or register another key first. Refuter agreed with no objection; reader read the sheet.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (159,930 to 145,861) and family changed: the accounts on the delegate at the card's block by XATU's code changes, 300 at random read on the node."
  claims: "8a960a526fc8b46e408c4fb311fc1c8bdd0e6973f27fe2cfbdd1f01e2c4afbea"
related: []
---

## What happens

This account runs Uniswap's Calibur logic through an EIP-7702 delegation, which keeps working. It has no registered key, so its signed calls and ERC-1271 replies count only if they recover to the account itself. As real code it could not sign, and EIP-3607 blocks it from sending: funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0x000000009b1d0af20d8c6d0a44e162d11f9b8f00#code) checks the root key with ECDSA against the account's own address; registered keys can stand beside it.
- Its [direct execute](https://etherscan.io/address/0x000000009b1d0af20d8c6d0a44e162d11f9b8f00#code) runs only for the account itself or a registered key, and this account has none.
- The [account](https://etherscan.io/address/0xce890746664e17a3220e1f64d1b7f86c1e4be4b2) delegates to this logic and holds 600.60 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 64) whose code is the EIP-7702 indicator to CaliburEntry 0x0000...8f00 (verified, storage namespace Uniswap.Calibur.1.0.0, not upgradeable). Calibur has a root key, the account itself (keyHash 0), and registered keys (P-256, WebAuthn, secp256k1) stored per account, added only by register (onlyThis). At the block keyCount() is 0 and getKey(0) is the account's address. Every signed path ends in KeyLib.verify; for secp256k1, ECDSA recovery compared with the key's address (KeyLib 60-61). validateUserOp (118-119), isValidSignature (raw signature against the root key at 146-147, wrapped through getKey) and execute(SignedBatchedCall) (219-221) check the root key or getKey(keyHash); executeUserOp runs only for the EntryPoint after validateUserOp. execute(BatchedCall) accepts msg.sender only when it is the account or a registered unexpired key (67-68, KeyLib 52). Under EIP-8151 the delegated account still recovers. If the account took this logic as real code, every recovery to its address would return nothing, no other key exists, and EIP-3607 stops it sending transactions, so its 600.60 ETH could not move. ERC-7914 transferFromNative pays only spenders the account approved by its own call; a plain caller reverts with AllowanceExceeded, and ERC20ETH has no allowance here.

### Checks

- Header facts: this address alone, at block 26,438,999; 145,861 accounts delegate to this code.
- Ruled out: a stored key or ERC-1271 path: the code supports registered keys, but keyCount() is 0 and getKey(0) is the account itself.
- Ruled out: a direct path: execute(BatchedCall) needs the account or a registered key as caller; real code cannot send transactions.
- Ruled out: ERC-7914: nativeAllowance for ERC20ETH is 0 at this account and a plain caller of transferFromNative reverts (AllowanceExceeded).
- Ruled out: breaks-by-itself: the family replays (other accounts) succeed under EIP-8151 alone; 0x2fda...faf5 reverts under eip8151_self_real_code but is another account's transaction whose calls were not read: not cited.
- Ruled out: related row rotate-signer-before-migrating on this address concerns registered keys, of which it has none; decided on its own.
- Ruled out: unused-implementation: a live account (nonce 64, 600.60 ETH), not the logic; the other accounts are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 159,930 -> 145,861, every account on the delegate at block 26,438,999 (#3670).
- 2026-12-30: at block 26,739,200 the account holds 0.59 ETH: it sent 600 ETH to another account. The finding is unchanged (#6541).
