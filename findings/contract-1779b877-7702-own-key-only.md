---
id: contract-1779b877-7702-own-key-only
format: 2
title: Calibur account locks if it takes real code with only its own key
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the holder moves the account to real code, and it can register a non-ECDSA key first.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1779b8777b7c411428ccdfadc1ceae18f3ab4187'
  code: verified
  code_url: https://etherscan.io/address/0x3cbad1e3b9049ecdb9588fb48dd61d80faf41bd5#code
  copies: 3
  family: '0x5f02e4a2f3bde824e70c591a6ccc53a0f7ef917a68dda255bbcb496de556cddb'
value:
  usd: 165
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Register a P256 or WebAuthn key, or keep the EIP-7702 delegation, before moving this account to real code.
evidence_level: source
checks:
- id: deleg
  code: '0x1779b8777b7c411428ccdfadc1ceae18f3ab4187'
  is: delegation
  target: '0x3cbad1e3b9049ecdb9588fb48dd61d80faf41bd5'
  says: the account is an EOA delegating to Calibur through EIP-7702
  for:
  - what
  - whose
- id: nonce
  nonce: '0x1779b8777b7c411428ccdfadc1ceae18f3ab4187'
  is: 46
  says: the account has sent 46 transactions with its own key
  for:
  - whose
- id: keycount
  call: '0x1779b8777b7c411428ccdfadc1ceae18f3ab4187'
  fn: keyCount()(uint256)
  is: '0'
  says: the account has registered no key beside its root key
  for:
  - action
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1779b8777b7c411428ccdfadc1ceae18f3ab4187'
  is: '37206189382181710'
  says: the account holds about 0.037 ETH
  for:
  - what
- id: rootkey
  source: '0x3cbad1e3b9049ecdb9588fb48dd61d80faf41bd5'
  file: src/pkgs/calibur/src/libraries/KeyLib.sol
  line: 46
  has: 'return Key({keyType: KeyType.Secp256k1, publicKey: abi.encode(address(this))});'
  says: the root key is a secp256k1 key whose address is the account itself
  for:
  - evidence-1
  - what
- id: verify
  source: '0x3cbad1e3b9049ecdb9588fb48dd61d80faf41bd5'
  file: src/pkgs/calibur/src/libraries/KeyLib.sol
  lines:
  - 60
  - 61
  has: 'isValid = result == address(0) ? false : result == abi.decode(key.publicKey, (address));'
  says: a secp256k1 signature counts only when the recovered address equals the key's address
  for:
  - evidence-1
  - what
- id: p256
  source: '0x3cbad1e3b9049ecdb9588fb48dd61d80faf41bd5'
  file: src/pkgs/calibur/src/libraries/KeyLib.sol
  lines:
  - 62
  - 73
  has: isValid = P256.verify(EfficientHashLib.sha2(_hash), r, s, x, y);
  says: P256 and WebAuthn keys are verified without ecrecover
  for:
  - action
  - evidence-2
  - justification
- id: sigpath
  source: '0x3cbad1e3b9049ecdb9588fb48dd61d80faf41bd5'
  file: src/pkgs/calibur/src/Calibur.sol
  lines:
  - 219
  - 221
  has: bool isValid = key.verify(digest, signature);
  says: a signed batch runs only if the named key's signature verifies
  for:
  - what
- id: userop
  source: '0x3cbad1e3b9049ecdb9588fb48dd61d80faf41bd5'
  file: src/pkgs/calibur/src/Calibur.sol
  lines:
  - 118
  - 119
  has: bool isValid = key.verify(userOpHash, signature);
  says: an ERC-4337 operation is valid only if the named key's signature verifies
  for:
  - what
- id: register
  source: '0x3cbad1e3b9049ecdb9588fb48dd61d80faf41bd5'
  file: src/pkgs/calibur/src/KeyManagement.sol
  lines:
  - 21
  - 26
  has: function register(Key memory key) external onlyThis {
  says: register stores a new key for the account
  for:
  - action
  - evidence-2
  - justification
- id: onlythis
  source: '0x3cbad1e3b9049ecdb9588fb48dd61d80faf41bd5'
  file: src/pkgs/calibur/src/BaseAuthorization.sol
  line: 12
  has: if (msg.sender != address(this)) revert Unauthorized();
  says: only the account itself can call register
  for:
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1779b877, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Account with an EIP-7702 delegation to Calibur (verified, 0x3cbad1e3...): the account''s own
    key counts when ecrecover returns the account''s address; registered keys (P256, WebAuthn or secp256k1) can
    also sign, but keyCount() is 0 at the block, so only the own key signs; register is callable only by the account
    itself. As real code with no other key its own signatures would recover nothing and its ETH and tokens would
    lock; as a delegation all keeps working. PQ-20, INFORMATIONAL (was LOW), funds-locked; fix: keep the delegation
    or register another key (a P256 or WebAuthn key needs no ecrecover) first. Refuter agreed, no objection; it
    noted register also takes secp256k1 keys, which changes nothing claimed. No correction.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Calibur's root key is address(this), and verify requires the recovered address to equal it (KeyLib.sol:46, 60-61); keyCount is 0, and register is onlyThis"
  claims: "5632be8704a368a67577334c12d2b8c9844d7cee9682c4abc0809748c6f28c50"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 3, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "891c0cc7d9608f623818d2bd55e16ab84d6cbfc08c524c4c12e047cf61c28fcb"
related: []
---

## What happens

This account delegates to the Calibur wallet code and has registered no other key, so it signs only with its own ECDSA key. If the account takes real code, those signatures stop counting and its ETH and tokens are locked; the EIP-7702 delegation keeps working.

## Evidence

- [Calibur](https://etherscan.io/address/0x3cbad1e3b9049ecdb9588fb48dd61d80faf41bd5#code) accepts an ECDSA signature only when the recovered address is the key, and its root key is the account itself.
- The account has no registered key; [register](https://etherscan.io/address/0x3cbad1e3b9049ecdb9588fb48dd61d80faf41bd5#code), callable only by the account, adds a P256 or WebAuthn key.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to Calibur. Signed batches (execute with a SignedBatchedCall) and ERC-4337 operations (validateUserOp) load the key named by keyHash and call KeyLib.verify. Key hash zero is the root key, a secp256k1 key whose address is address(this); verify recovers the signer with ECDSA (gas() forwarded to the precompile) and requires it to equal that address. With real code at the account, EIP-8151 returns nothing for its recovery, so the root key no longer signs. Registered P256 and WebAuthn keys are verified without ecrecover and keep working, but register, update and revoke are onlyThis, so they must be added while the root key still works. keyCount() is 0 at the block: no other key exists.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 accounts delegate to this code.
- Ruled out: a stored-key notice: keyCount() is 0 at the block, so no registered key stands beside the root key; the account's own key is the only signer today.
- Ruled out: a direct path: execute(BatchedCall) by msg.sender accepts the account itself or a registered key; with no registered key only the account can call it, which needs the same key.
- Ruled out: a fixed gas amount: the recovery forwards all gas (staticcall(gas(), 1, ...)) in the ECDSA library.
- Ruled out: breaking by itself: the dossier's only family replay (tx 0x5c21f0d9..., another account) succeeds under EIP-8151; this address had no calls in the dossier's 90-day read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 124 -> 3, every account on the delegate at block 26,438,999 (#3670).
