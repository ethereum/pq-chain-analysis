---
id: wallet-6c5e91e9-signed-shortcut-lost
format: 2
title: Wallet owner whose account takes real code loses relayed transactions
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its own account to real code; the owner still moves funds by direct
  calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c5e91e9b4d1799ea48a4de216184bff7ef32676'
  name: Wallet
  code: verified
  code_url: https://etherscan.io/address/0x13d66821f5dc94b242bd91768546b5adb1273b45#code
  proxy_of: '0x13d66821f5dc94b242bd91768546b5adb1273b45'
  copies: 17229
  family: 19940b45c506308c5fb65a18d2d9321b
value:
  usd: 42389
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving the owner account to real code, stop using relayed transactions and wallet signatures; act
  by direct calls.
evidence_level: source
checks:
- id: recv
  source: '0x13d66821f5dc94b242bd91768546b5adb1273b45'
  file: wallet.sol
  line: 827
  has: address from = _hashedData.recover(_signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: rec
  source: '0x13d66821f5dc94b242bd91768546b5adb1273b45'
  file: wallet.sol
  line: 828
  has: require(_isOwner(from), "invalid signature");
  says: the recovered signer must be the owner; there is no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x13d66821f5dc94b242bd91768546b5adb1273b45'
  file: wallet.sol
  line: 608
  has: require(isValidSignature(dataHash, _signature) == _EIP_1654, "sig not valid");
  says: relayed transactions need the owner's signature
  for:
  - what
- id: exec
  source: '0x13d66821f5dc94b242bd91768546b5adb1273b45'
  file: wallet.sol
  line: 784
  has: function executeTransaction(address _destination, uint256 _value, bytes memory _data) public onlyOwnerOrSelf
  says: the owner can call executeTransaction directly
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x13d66821f5dc94b242bd91768546b5adb1273b45'
  file: wallet.sol
  line: 836
  has: function transfer(address payable _to, address _asset, uint256 _amount) public onlyOwnerOrSelf
  says: the owner can transfer ETH and tokens directly
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0x13d66821f5dc94b242bd91768546b5adb1273b45'
  file: wallet.sol
  line: 54
  has: require(_isOwner(msg.sender) || msg.sender == address(this), "only owner||self");
  says: onlyOwnerOrSelf admits the owner calling directly
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x6c5e91e9b4d1799ea48a4de216184bff7ef32676'
  fn: owner()(address)
  is: '0x96e499c28e50322171912a517047cfc348afbcd8'
  says: the owner at the block
  for:
  - what
  - whose
- id: ocode
  code: '0x96e499c28e50322171912a517047cfc348afbcd8'
  is: empty
  says: the owner has no code at the block
  for:
  - what
  - whose
- id: onon
  nonce: '0x96e499c28e50322171912a517047cfc348afbcd8'
  is: 2
  says: the owner has nonce 2
  for:
  - notes
- id: nottr
  call: '0x6c5e91e9b4d1799ea48a4de216184bff7ef32676'
  fn: isTransferable()(bool)
  is: 'false'
  says: ownership is not transferable
  for:
  - notes
- id: trreq
  source: '0x13d66821f5dc94b242bd91768546b5adb1273b45'
  file: ownable.sol
  line: 46
  has: require(_isTransferable, "ownership is not transferable");
  says: transferOwnership requires the transferable flag
  for:
  - notes
- id: rnonce
  call: '0x6c5e91e9b4d1799ea48a4de216184bff7ef32676'
  fn: relayNonce()(uint256)
  is: '0'
  says: no relayed transaction has run at this wallet
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6c5e91e9b4d1799ea48a4de216184bff7ef32676'
  is: '23490000000000000000'
  says: the wallet holds 23.49 ETH
  for:
  - what
- id: noupg
  selector: '0x6c5e91e9b4d1799ea48a4de216184bff7ef32676'
  fn: upgradeTo(address)
  absent: true
  says: the proxy has no upgradeTo function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6c5e91e9, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: TokenCard-style Wallet proxy (impl 0x13d6...3b45; 17,229 copies, each with its own owner; this is
    the richest, 23.49 ETH). Moved rotate-signer (PQ-17, LOW) -> signed-shortcut-lost, INFORMATIONAL PQ-19, liveness:
    relayed transactions and isValidSignature recover only the stored owner 0x96e4...bcd8 (no code) by ECDSA, no
    ERC-1271; ownership is not transferable; the owner does the same acts directly (executeTransaction, transfer,
    bulkTransfer; can raise its own limit). relayNonce 0. Consistent with wallet-6eb8a25e-signed-shortcut-lost.
    Refuter agreed with no objection.'
related: []
---

## What happens

The wallet runs relayed transactions and answers signature checks only if the ECDSA-recovered signer is its owner, an account without code. If the owner's account takes real code, both stop; an EIP-7702 delegation keeps working. The owner still moves the wallet's 23.49 ETH by direct calls.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x13d66821f5dc94b242bd91768546b5adb1273b45#code) requires the ECDSA-recovered signer to be the owner; executeTransaction and transfer take direct owner calls.

## Reviewer notes

### Mechanism

The address is a proxy with no upgrade function (UpgradeabilityProxy: constructor sets the EIP-1967 slot, fallback delegates) running Wallet 0x13d66821f5dc94b242bd91768546b5adb1273b45. isValidSignature(bytes32,bytes) (wallet.sol 826-830) recovers the signer with ECDSA and requires it to equal the stored owner. executeRelayedTransaction (599-618, controller only) and isValidSignature(bytes,bytes) (642-647) go through it. executeTransaction (784-820), transfer (836-856) and bulkTransfer (581) are onlyOwnerOrSelf (54), so the owner calls them directly under the same daily spend limit the relayed path meets (a relayed call re-enters the wallet as self). The owner is an account without code with nonce 2. Ownership cannot move: isTransferable is false and transferOwnership requires it (ownable.sol 46), so no rotation exists; the owner keeps the direct path instead. relayNonce is 0: no relayed transaction has run at this wallet.

### Checks

- Header facts: this address alone, at block 26,438,999; 17,229 addresses run this code.
- Ruled out: the old claim's root issue rotate-signer-before-migrating: the owner can do every act by a direct call and ownership cannot be transferred (isTransferable false), so the outcome is a signed-shortcut notice and the tool files it under signed-shortcut-lost, as the filed card for Wallet 0x6eb8a25e9f13f4a3309473d38a646879b7ed1802 does for the older code.
- Ruled out: an ERC-1271 path for an owner with code: isValidSignature compares the recovered address with the owner directly (line 828).
- Ruled out: funds locked: executeTransaction and transfer need no signature from the owner (lines 784, 836).
- Ruled out: an upgrade path: the proxy's runtime code has no upgradeTo selector and its source defines no upgrade function.
- Ruled out: other copies: 17,229 addresses run this code, each with its own owner; this card states this address's own state only; the dossier lists no other copy address, and this address is the family's richest.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
