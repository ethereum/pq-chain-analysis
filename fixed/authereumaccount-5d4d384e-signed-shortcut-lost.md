---
id: authereumaccount-5d4d384e-signed-shortcut-lost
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
  address: '0x5d4d384e239afaf120d18a115acc902f7a44d2f9'
  name: AuthereumAccount
  code: verified
  code_url: https://etherscan.io/address/0xd8cab604bdd8cbb7c3eb0c26f7dc3abffb005a92#code
  proxy_of: '0xd8cab604bdd8cbb7c3eb0c26f7dc3abffb005a92'
  copies: 50
  family: 18ca6e9706ee44cae475cc7abd25d65d
  upgradeable: 'yes'
value:
  usd: 1102
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call the wallet directly from the auth key, or add an auth key without real code, before moving the auth
  key to real code.
evidence_level: source
checks:
- id: authmeta
  source: '0xd8cab604bdd8cbb7c3eb0c26f7dc3abffb005a92'
  file: AuthereumAccount.sol
  lines:
  - 1086
  - 1087
  has: address transactionDataSigner = _txDataMessageHash.recover(_transactionDataSignature);
  says: a relayed transaction's signer is recovered with ECDSA and must be an auth key
  for:
  - evidence-1
  - justification
  - what
- id: guard
  source: '0xd8cab604bdd8cbb7c3eb0c26f7dc3abffb005a92'
  file: AuthereumAccount.sol
  line: 1071
  has: require(authKeys[_authKey] == true || msg.sender == address(this), "Auth key is invalid");
  says: the check passes for an auth key, recovered or calling directly
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0xd8cab604bdd8cbb7c3eb0c26f7dc3abffb005a92'
  file: AuthereumAccount.sol
  lines:
  - 1019
  - 1023
  has: if(authKeys[authKeyAddress]) {
  says: the wallet's signature check recovers an auth key with ECDSA
  for:
  - what
- id: direct
  source: '0xd8cab604bdd8cbb7c3eb0c26f7dc3abffb005a92'
  file: AuthereumAccount.sol
  lines:
  - 904
  - 914
  has: onlyValidAuthKeyOrSelf
  says: an auth key can run a call directly through executeTransaction, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: addkey
  source: '0xd8cab604bdd8cbb7c3eb0c26f7dc3abffb005a92'
  file: AuthereumAccount.sol
  line: 919
  has: function addAuthKey(address _authKey) public onlyValidAuthKeyOrSelf {
  says: an auth key can add another auth key
  for:
  - action
- id: nonce-inc
  source: '0xd8cab604bdd8cbb7c3eb0c26f7dc3abffb005a92'
  file: AuthereumAccount.sol
  line: 1146
  has: nonce++;
  says: every executed call, relayed or direct, increments the wallet's nonce
  for:
  - what
- id: nonce
  call: '0x5d4d384e239afaf120d18a115acc902f7a44d2f9'
  fn: nonce()(uint256)
  is: '0'
  says: the wallet has never executed a call by the block
  for:
  - what
- id: numkeys
  call: '0x5d4d384e239afaf120d18a115acc902f7a44d2f9'
  fn: numAuthKeys()(uint256)
  is: '1'
  says: the wallet has one auth key
  for:
  - what
- id: addedlog
  logs: '0x5d4d384e239afaf120d18a115acc902f7a44d2f9'
  topic: '0x9e46251f3febb4bf40cf64591f0efc1d6ac8a9f0b8900b2adaeb832277570588'
  from: 8861701
  to: 8861701
  has: 10f385f3b587c5fdf2fb2448355331e5c6f63521
  says: the wallet added 0x10f385f3... as its auth key when it was created
  for:
  - notes
- id: key
  call: '0x5d4d384e239afaf120d18a115acc902f7a44d2f9'
  fn: authKeys(address)(bool)
  args:
  - '0x10f385f3b587c5fdf2fb2448355331e5c6f63521'
  is: 'true'
  says: 0x10f385f3... is an auth key at the block
  for:
  - whose
- id: keycode
  code: '0x10f385f3b587c5fdf2fb2448355331e5c6f63521'
  is: empty
  says: that auth key has no code at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5d4d384e239afaf120d18a115acc902f7a44d2f9'
  is: '610692678000000000'
  says: the wallet holds 0.61 ETH, its user's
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
- who: r-5d4d384e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved by its author to signed-shortcut-lost (PQ-19, INFORMATIONAL), as on the filed Authereum card
    authereumaccount-a7ad82f4: relayed transactions and signature checks compare the recovered signer with the stored
    auth key, which can still run the same calls directly through executeTransaction (lines 904-914). The wallet
    holds 0.61 ETH; its one auth key has no code and no ETH. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: relayed calls recover an auth key by ECDSA (AuthereumAccount.sol:1086-1087) while executeTransaction (904-914) lets that key call directly; key, nonce and balance confirmed on node"
  claims: "8fdcb8d4b679a1a59b239c57da5e6be273c3ce1179a385490a371238020e56df"
related: []
---

## What happens

This Authereum wallet runs relayed transactions and signature checks when its auth key signs with ECDSA. An auth key with real code stops counting there; a delegation keeps working, and the key can still call the wallet directly. It has one auth key, has never run a transaction, and holds 0.61 ETH.

## Evidence

- [Relayed transactions](https://etherscan.io/address/0xd8cab604bdd8cbb7c3eb0c26f7dc3abffb005a92#code) require the recovered signer to be an auth key; a direct call by an auth key needs no signature.

## Reviewer notes

### Mechanism

executeMultipleAuthKeyMetaTx and executeMultipleLoginKeyMetaTx hash each relayed call; _validateAuthKeyMetaTxSigs (lines 1086-1087) recovers the signer with ECDSA and requires authKeys[signer] through _validateAuthKey (line 1071). Login-key calls recover a login key and an auth key's ECDSA signature over it. isValidSignature answers by the same recovery (isValidAuthKeySignature, lines 1019-1023). executeTransaction (lines 904-914) runs the same call for msg.sender when it is an auth key or the wallet itself (onlyValidAuthKeyOrSelf, line 1071), with no signature; addAuthKey and swapAuthKeys (lines 919, 955) let an auth key change the set. At the block numAuthKeys is 1; the key added at creation (block 8,861,701) is 0x10f385f3..., still an auth key, an account with no code and nonce 0. The wallet's nonce, which every executed call increments (line 1146), is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 50 addresses run this code.
- Ruled out: rotate-signer as the root issue: the auth key keeps the same act by calling executeTransaction directly (lines 904-914), so the signed path is a shortcut.
- Ruled out: an ERC-1271 path for an auth key with code: the wallet only recovers (lines 1086-1087, 1019-1023).
- Ruled out: a failure with nobody migrating: the recovery is Solidity's ecrecover with all gas, no fixed amount; the dossier lists no replay and no recovery by this address.
- Ruled out: the other 49 addresses running this code are separate wallets with their own keys and holdings, not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
