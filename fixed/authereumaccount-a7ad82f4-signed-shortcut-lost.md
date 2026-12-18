---
id: authereumaccount-a7ad82f4-signed-shortcut-lost
format: 2
title: Authereum wallet loses signed transactions from auth keys with real code
status: confirmed
severity: INFORMATIONAL
justification: An auth key with real code loses only its signed path; it can still call the wallet directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7ad82f4d1209ea99858d3ebbd1f8127ad675242'
  name: AuthereumAccount
  code: verified
  code_url: https://etherscan.io/address/0x20af9e54a3670ef6a601bca1f1ec22b1f93cbe23#code
  proxy_of: '0x20af9e54a3670ef6a601bca1f1ec22b1f93cbe23'
  copies: 3853
  family: edf9adda7806890423812ae22fc297b1
  upgradeable: 'yes'
value:
  usd: 1805
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call the wallet directly from the auth key, or add an EOA auth key, before moving an auth key to real code.
evidence_level: source
checks:
- id: authmeta
  source: '0x20af9e54a3670ef6a601bca1f1ec22b1f93cbe23'
  file: AuthereumAccount.sol
  lines:
  - 1456
  - 1457
  has: 'require(_isValidAuthKey(_authKey), "AKMTA: Auth key is invalid");'
  says: a relayed transaction's signer is recovered with ECDSA and must be an auth key
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x20af9e54a3670ef6a601bca1f1ec22b1f93cbe23'
  file: AuthereumAccount.sol
  lines:
  - 1039
  - 1044
  has: 'bytes4 magicValue = _isValidAuthKey(authKeyAddress) ? VALID_SIG : INVALID_SIG;'
  says: the wallet's signature check recovers an auth key with ECDSA
  for:
  - what
- id: direct
  source: '0x20af9e54a3670ef6a601bca1f1ec22b1f93cbe23'
  file: AuthereumAccount.sol
  line: 1130
  has: function executeMultipleMetaTransactions(bytes[] memory _transactions) public onlyAuthKeySenderOrSelf
  says: an auth key can run the same transactions by calling directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: addkey
  source: '0x20af9e54a3670ef6a601bca1f1ec22b1f93cbe23'
  file: AuthereumAccount.sol
  lines:
  - 917
  - 919
  has: function addAuthKey(address _authKey) external onlyAuthKeySenderOrSelf
  says: an auth key can add another auth key
  for:
  - action
- id: key
  call: '0xa7ad82f4d1209ea99858d3ebbd1f8127ad675242'
  fn: authKeys(address)(bool)
  args:
  - '0x3229d63729306f2b0b915b6f7c81a1e123552ea4'
  is: 'true'
  says: the key recovered in the wallet's transactions is an auth key at the block
  for:
  - notes
- id: keycode
  code: '0x3229d63729306f2b0b915b6f7c81a1e123552ea4'
  is: empty
  says: that auth key has no code at the block
  for:
  - notes
- id: nonce
  call: '0xa7ad82f4d1209ea99858d3ebbd1f8127ad675242'
  fn: nonce()(uint256)
  is: '3'
  says: the wallet has run three signed transactions by the block
  for:
  - what
- id: nonce-old
  call: '0xa7ad82f4d1209ea99858d3ebbd1f8127ad675242'
  fn: nonce()(uint256)
  is: '3'
  at: 11500000
  says: it had already run all three by block 11,500,000 (December 2020)
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa7ad82f4d1209ea99858d3ebbd1f8127ad675242'
  is: '1000000000000000000'
  says: the wallet holds 1 ETH, its user's
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a7ad82f4, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An Authereum wallet (upgradeable proxy): relayed meta-transactions and its signature checks need
    an auth key''s ECDSA signature, while an auth key can still call the wallet directly (executeMultipleMetaTransactions,
    onlyAuthKeySenderOrSelf) with no signature. An auth key that takes real code loses only the signed route, so
    the row moves from rotate-signer-before-migrating to signed-shortcut-lost (PQ-19), INFORMATIONAL (old LOW).
    The card states the wallet''s last signed transaction dates from 2020 (nonce 3 at blocks 11,500,000 and the
    block) and that it holds 1 ETH. The refuter agreed and noted login-key transactions fall under the same relayed
    wording. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Relayed batches need an ECDSA-recovered auth key (AuthereumAccount.sol:1456-1457); an auth key runs the same batch directly via executeMultipleMetaTransactions (line 1130)"
  claims: "dce95c7ed6beb279d0e3034e78c3583d9ae7eb7092c5cd21e4d8c394bf342593"
related: []
---

## What happens

This Authereum wallet runs relayed transactions and signature checks when an auth key signs with ECDSA. An auth key with real code stops counting there; a delegation keeps working, and the key still calls the wallet directly. Its last signed transaction dates from 2020; it holds 1 ETH.

## Evidence

- [Relayed transactions](https://etherscan.io/address/0x20af9e54a3670ef6a601bca1f1ec22b1f93cbe23#code) require the recovered signer to be an auth key; a direct call by an auth key needs no signature.

## Reviewer notes

### Mechanism

executeMultipleAuthKeyMetaTransactions hashes the batch and _validateAuthKeyMetaTransactionSigs (lines 1456-1457) recovers the signer with ECDSA and requires authKeys[signer]. Login-key transactions (lines 1366-1381) recover a login key and an auth key's attestation of it. isValidAuthKeySignature (lines 1039-1044) answers ERC-1271 by the same recovery. executeMultipleMetaTransactions (line 1130) runs the same batch for msg.sender when it is an auth key (modifier lines 893-894), with no signature. addAuthKey/removeAuthKey (lines 917-929) let an auth key or the wallet change the set. At the block 0x3229d637... is an auth key (an EOA, nonce 0), numAuthKeys is 2, and the wallet's nonce is 3, as at block 11,500,000.

### Checks

- Header facts: this address alone, at block 26,438,999; 3,853 addresses run this code.
- Ruled out: rotate-signer as the root issue: an auth key keeps the same act by a direct call to executeMultipleMetaTransactions (line 1130), so the signed path is a shortcut.
- Ruled out: an ERC-1271 path for an auth key with code: the wallet only recovers (lines 1456-1457).
- Ruled out: a failure with nobody migrating: the recovery uses Solidity's ecrecover with all gas, no fixed amount; no replay is listed.
- Ruled out: the other 3,852 addresses running this code are separate wallets, not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
