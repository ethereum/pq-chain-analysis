---
id: authereumaccount-10e55548-signed-shortcut-lost
format: 2
title: Smart wallet's relayed transactions stop for an auth key with real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relayed path is lost; the auth key can still call the wallet directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10e55548db8cdd32ad9a90c14271a88cd0b52e96'
  name: AuthereumAccount
  code: verified
  code_url: https://etherscan.io/address/0xe45a5176bc0f2c1198e2451c4e4501d4ed9b65a6#code
  proxy_of: '0xe45a5176bc0f2c1198e2451c4e4501d4ed9b65a6'
  copies: 912
  family: e7f0144c25dcf11394c628cd56a75b68
  upgradeable: 'yes'
value:
  usd: 3481
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Plan to call executeMultipleTransactions directly before moving the auth key's account to real code.
evidence_level: source
checks:
- id: akmeta
  source: '0xe45a5176bc0f2c1198e2451c4e4501d4ed9b65a6'
  file: AuthereumAccount.sol
  lines:
  - 2564
  - 2565
  has: 'require(_isValidAuthKey(_authKey), "AKMTA: Auth key is invalid");'
  says: a relayed batch's signer is recovered with ECDSA and must be an auth key
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xe45a5176bc0f2c1198e2451c4e4501d4ed9b65a6'
  file: AuthereumAccount.sol
  line: 2163
  has: function executeMultipleTransactions(bytes[] memory _transactions) public onlyAuthKey
  says: an auth key runs batches by calling the wallet directly
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: erc1271
  source: '0xe45a5176bc0f2c1198e2451c4e4501d4ed9b65a6'
  file: AuthereumAccount.sol
  lines:
  - 2046
  - 2050
  has: return _isValidAuthKey(authKeyAddress);
  says: the wallet's own signatures are an auth key's ECDSA signature
  for:
  - what
- id: numkeys
  call: '0x10e55548db8cdd32ad9a90c14271a88cd0b52e96'
  fn: numAuthKeys()(uint256)
  is: '1'
  says: the wallet has one auth key
  for:
  - what
- id: nonce
  call: '0x10e55548db8cdd32ad9a90c14271a88cd0b52e96'
  fn: nonce()(uint256)
  is: '0'
  says: no relayed batch has ever run
  for:
  - what
- id: nonceold
  call: '0x10e55548db8cdd32ad9a90c14271a88cd0b52e96'
  fn: nonce()(uint256)
  is: '0'
  at: 20000000
  says: the relayed nonce was already 0 at block 20,000,000
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x10e55548db8cdd32ad9a90c14271a88cd0b52e96'
  is: '1928736932500000000'
  says: the wallet holds its owner's 1.93 ETH
  for:
  - whose
- id: created
  logs: '0x10e55548db8cdd32ad9a90c14271a88cd0b52e96'
  topic: '0xb020719d16d3c4de45a91f9c329aa61d5bad3f44f760840c8d5d82d4cd3bcc33'
  from: 11951187
  to: 11951187
  count: 1
  has: 8921afe92320727e0d063cb38d50c4934025ad55
  says: the auth key 0x8921afe9... was added at the wallet's creation
  for:
  - notes
- id: authkey
  call: '0x10e55548db8cdd32ad9a90c14271a88cd0b52e96'
  fn: authKeys(address)(bool)
  args:
  - '0x8921afe92320727e0d063cb38d50c4934025ad55'
  is: 'true'
  says: that key is still the wallet's auth key
  for:
  - notes
- id: authkey-eoa
  code: '0x8921afe92320727e0d063cb38d50c4934025ad55'
  is: empty
  says: the auth key's account has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-10e55548, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An Authereum smart wallet (one of 912 copies; this address only): relayed batches, login-key batches
    and the wallet''s own ERC-1271 answer need an auth key''s ECDSA signature (AuthereumAccount.sol 2564-2565, 2475-2488,
    2046-2050), while executeMultipleTransactions (line 2163) is onlyAuthKey on msg.sender, so an auth key with
    real code still runs batches directly. That is a signed shortcut lost beside a direct call, not a key to rotate
    first: moved to signed-shortcut-lost (PQ-19), INFORMATIONAL, from the old LOW. The relayed path has never run
    (nonce 0 at the block and at block 20,000,000). The author left open which address is the auth key; the reader
    answered it from the refuter''s checks: 0x8921afe9..., added at the wallet''s creation (block 11,951,187), still
    an auth key and with no code; the question is removed. The refuter agreed.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMultipleAuthKeyMetaTransactions recovers the signer by ECDSA and requires an auth key (AuthereumAccount.sol:2564); executeMultipleTransactions is onlyAuthKey on msg.sender (2163)"
  claims: "85cb58890f4fc6661205dd5110d5dbb6f092bc2b57cbf0fe9810609149365b06"
related: []
---

## What happens

This wallet runs relayed batches that one of its auth keys signs with ECDSA; an auth key can also call it directly. An auth key with real code loses that path and the wallet's signatures, not the direct call; an EIP-7702 delegation keeps working. Its relayed path has never been used.

## Evidence

- [The wallet code](https://etherscan.io/address/0xe45a5176bc0f2c1198e2451c4e4501d4ed9b65a6#code) recovers a relayed batch's signer and requires an auth key; executeMultipleTransactions takes the auth key as caller.

## Reviewer notes

### Mechanism

executeMultipleAuthKeyMetaTransactions hashes the batch with the wallet's nonce and calls _validateAuthKeyMetaTransactionSigs, which recovers the signer with ECDSA and requires authKeys[signer] (lines 2564-2565); the login-key path (lines 2475-2488) also needs an auth key's ECDSA attestation, and so does the wallet's own ERC-1271 isValidSignature (lines 2046-2050). executeMultipleTransactions (line 2163) is onlyAuthKey on msg.sender, so an auth key with real code still runs batches by a direct call; addAuthKey and removeAuthKey (lines 1890-1905) let it add another key. At the block the wallet has one auth key, 0x8921afe9..., added at its creation (block 11,951,187) and with no code, and its meta-transaction nonce is 0, also at blocks 20,000,000 and 26,000,000.

### Checks

- Header facts: this address alone, at block 26,438,999; 912 addresses run this code.
- Ruled out: a rotate-before-migrating notice: an auth key with real code can still act by a direct call (onlyAuthKey, line 1846), so nothing is lost but the signed shortcut.
- Ruled out: a gas finding: recovery uses the ecrecover builtin with all gas (line 414); no fixed amount.
- Ruled out: an unused implementation: this address is an initialized proxy (lastInitializedVersion 3) holding about 1.93 ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
