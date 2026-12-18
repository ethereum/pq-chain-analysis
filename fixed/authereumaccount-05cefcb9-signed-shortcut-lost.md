---
id: authereumaccount-05cefcb9-signed-shortcut-lost
format: 2
title: Smart wallet's relayed transactions stop for an auth key with real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relayed path is lost; an auth key can still call the wallet directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05cefcb9471605380c1750874ec652e3f0609856'
  name: AuthereumAccount
  code: verified
  code_url: https://etherscan.io/address/0x237edcdd43349227ef511581cc834962ecf23076#code
  proxy_of: '0x237edcdd43349227ef511581cc834962ecf23076'
  copies: 243
  family: 5cd5f31ed55cae59a0b6ea68fe01d063
  upgradeable: 'yes'
value:
  usd: 3511
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Plan to call executeMultipleMetaTransactions directly before moving the auth key's account to real code.
evidence_level: source
checks:
- id: akmeta
  source: '0x237edcdd43349227ef511581cc834962ecf23076'
  file: AuthereumAccount.sol
  lines:
  - 1598
  - 1599
  has: 'require(_isValidAuthKey(_authKey), "AKMTA: Auth key is invalid");'
  says: a relayed batch's signer is recovered with ECDSA and must be an auth key
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x237edcdd43349227ef511581cc834962ecf23076'
  file: AuthereumAccount.sol
  line: 1261
  has: function executeMultipleMetaTransactions(bytes[] memory _transactions) public onlyAuthKeySenderOrSelf
  says: an auth key runs batches by calling the wallet directly
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: erc1271
  source: '0x237edcdd43349227ef511581cc834962ecf23076'
  file: AuthereumAccount.sol
  has: 'bytes4 magicValue = _isValidAuthKey(authKeyAddress) ? VALID_SIG : INVALID_SIG;'
  says: the wallet's own signatures rest on an auth key's ECDSA signature
  line: 1168
  for:
  - what
- id: numkeys
  call: '0x05cefcb9471605380c1750874ec652e3f0609856'
  fn: numAuthKeys()(uint256)
  is: '1'
  says: the wallet has one auth key
  for:
  - what
- id: nonce
  call: '0x05cefcb9471605380c1750874ec652e3f0609856'
  fn: nonce()(uint256)
  is: '2'
  says: two relayed batches ran in all
  for:
  - what
- id: nonceold
  call: '0x05cefcb9471605380c1750874ec652e3f0609856'
  fn: nonce()(uint256)
  is: '2'
  at: 20000000
  says: the nonce was already 2 at block 20,000,000
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x05cefcb9471605380c1750874ec652e3f0609856'
  is: '1945671825833267974'
  says: the wallet holds its owner's 1.95 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-05cefcb9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An Authereum smart wallet proxy: relayed batches and the wallet''s own ERC-1271 answer need an auth
    key''s ECDSA signature (recovered with all gas), while an auth key calling directly passes the onlyAuthKey gate
    (AuthereumAccount.sol 1006-1007), so an auth key with real code keeps the direct path. That is a signed shortcut
    lost, not a key to rotate first: moved to signed-shortcut-lost (PQ-19), INFORMATIONAL, from the old LOW. Dormant:
    the relayed nonce is 2 at the block and at block 20,000,000. The single auth key is 0xab2716dd (AuthKeyAdded
    at block 10,832,717 on Blockscout; set and with no code at the block, per the refuter''s checks). The refuter
    agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Relayed batch signer is ECDSA-recovered and must be an auth key (AuthereumAccount.sol:1598-1599), no 1271 on that path; executeMultipleMetaTransactions (1261) stays open to an auth key as msg.sender"
  claims: "d276e17819d7dbac0acb6a44e9d5467565ab20bffe194f695030078791413f60"
related: []
---

## What happens

This wallet runs relayed batches that one of its auth keys signs with ECDSA; an auth key can also call it directly. An auth key with real code loses that path and the wallet's signatures, not the direct call; EIP-7702 delegation still works. Its relayed nonce is unchanged since block 20,000,000.

## Evidence

- [The wallet code](https://etherscan.io/address/0x237edcdd43349227ef511581cc834962ecf23076#code) recovers a relayed batch's signer and requires an auth key; executeMultipleMetaTransactions takes the auth key as caller.

## Reviewer notes

### Mechanism

executeMultipleAuthKeyMetaTransactions (line 1536) calls _validateAuthKeyMetaTransactionSigs, which recovers the signer with ECDSA and requires an auth key (lines 1598-1599); the login-key path (line 1409) and isValidSignature (lines 1133-1168) also rest on an auth key's ECDSA signature. executeMultipleMetaTransactions (line 1261) is onlyAuthKeySenderOrSelf, checked on msg.sender (lines 1006-1008), so an auth key with real code still runs batches directly; addAuthKey/removeAuthKey (lines 1037-1052) let it add or rotate keys. At the block: one auth key, nonce 2, the same as at block 20,000,000; the proxy holds about 1.95 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 243 addresses run this code.
- Ruled out: a rotate-before-migrating notice (the row's old issue): an auth key with real code keeps acting by direct call, so only the signed shortcut is lost.
- Ruled out: a gas finding: recovery uses the ecrecover builtin with all gas (line 304).
- Ruled out: an unused implementation: this address is an initialized proxy (lastInitializedVersion 2) holding ETH; the other 242 copies are rows of their own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
