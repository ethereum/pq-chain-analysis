---
id: ecdsasigner-6a6f069e-ecdsa-validator
format: 2
title: Session signer lets a quantum attacker approve wallet operations
status: candidate
severity: MEDIUM
justification: One ECDSA key per permission approves operations; wallets can replace the permission, so owners migrate.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff"
  name: "ECDSASigner"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Ship a post-quantum signer module so wallets can reinstall permissions with it and remove this signer.
evidence_level: source
checks:
- id: stored
  source: '0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff'
  file: src/ECDSASigner.sol
  line: 20
  has: address owner = signer[id][msg.sender];
  says: the key is the one the calling wallet stored for the permission
  for:
  - evidence-1
  - what
  - whose
- id: recover
  source: '0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff'
  file: src/ECDSASigner.sol
  line: 22
  has: if (owner == ECDSA.recover(userOpHash, sig)) {
  says: the operation's signature is recovered with ECDSA and compared with the stored key
  for:
  - evidence-1
  - justification
  - what
- id: recover1271
  source: '0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff'
  file: src/ECDSASigner.sol
  line: 40
  has: if (owner == ECDSA.recover(hash, sig)) {
  says: message signatures are also checked only by ECDSA recovery
  for:
  - evidence-2
  - what
- id: install
  source: '0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff'
  file: src/ECDSASigner.sol
  lines:
  - 51
  - 55
  has: signer[id][msg.sender] = address(bytes20(_data[0:20]));
  says: installing the permission writes the calling wallet's key
  for:
  - action
  - evidence-3
  - justification
  - what
- id: uninstall
  source: '0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff'
  file: src/ECDSASigner.sol
  lines:
  - 57
  - 61
  has: delete signer[id][msg.sender];
  says: uninstalling deletes the calling wallet's key
  for:
  - action
  - evidence-3
  - justification
- id: key
  call: '0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff'
  fn: signer(bytes32,address)(address)
  args:
  - '0x07ce348400000000000000000000000000000000000000000000000000000000'
  - '0x687bcec7e7e9dc353b3723172b2df71a7b420101'
  is: '0xa53835d3eb7a8a6666c4771c29bc4db546137b56'
  says: a wallet in use stores this key for a permission
  for:
  - evidence-3
- id: keycode
  code: '0xa53835d3eb7a8a6666c4771c29bc4db546137b56'
  is: empty
  says: the stored key's account has no code
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff'
  is: '0'
  says: the module holds no ETH; the money is in the accounts that use it
  for:
  - whose
sources:
- who: "skylenet:T-01a27bce-c74f-7105-abdb-3ce3fc27bff5"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This signer module approves operations and ERC-1271 signatures for wallets that install it: each wallet stores one ECDSA key per permission, and a signature passes only when ECDSA recovers that key. A quantum attacker who recovers the key signs for the permission; the wallet can replace it.

## Evidence

- [checkUserOpSignature](https://etherscan.io/address/0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff#code) recovers the signature with ECDSA and compares it with the key the wallet stored.
- [checkSignature](https://etherscan.io/address/0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff#code) checks ERC-1271 requests the same way.
- Wallet [0x687b…0101](https://etherscan.io/address/0x687bcec7e7e9dc353b3723172b2df71a7b420101) stores key [0xa538…7b56](https://etherscan.io/address/0xa53835d3eb7a8a6666c4771c29bc4db546137b56), an account with no code.

## Reviewer notes

### Mechanism

checkUserOpSignature (lines 14-31) reads signer[id][msg.sender], the key the calling wallet stored for permission id, and accepts only when ECDSA.recover on the raw hash (line 22) or its eth-signed form matches it. checkSignature (lines 33-49) does the same for ERC-1271 requests (line 40). _signerOninstall (lines 51-55) writes the key when the entry is empty; _signerOnUninstall (lines 57-61) deletes it; both key the entry by msg.sender, so each wallet replaces its own key. Wallet 0x687bcec7...0101 stores key 0xa538...7b56 for permission id 0x07ce3484.

### Checks

- Header facts: this address alone, at block 26,600,000.
- Survey: ModuleInstalled and ModuleUninstalled logs from block 19,000,000 to 26,600,000 leave 25,552 accounts with this module installed net at the block; 66 of them also have a passkey validator installed.
- Ruled out: an ERC-1271 or code-size path for a key with code: both checks use only ECDSA.recover (lines 14-49).
- Ruled out: proxy or copies: the address is not a proxy and no other address runs this code.
- Team: the verified source names no team, so project stays empty.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-15: filed for issue #2963.
