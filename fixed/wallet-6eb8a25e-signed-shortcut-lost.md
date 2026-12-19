---
id: wallet-6eb8a25e-signed-shortcut-lost
format: 2
title: TokenCard wallet owner with real code loses relayed transactions
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its own account to real code, and the owner still moves funds by direct
  calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6eb8a25e9f13f4a3309473d38a646879b7ed1802'
  name: Wallet
  code: verified
  code_url: https://etherscan.io/address/0x6eb8a25e9f13f4a3309473d38a646879b7ed1802#code
  copies: 2417
  family: cd492f0891aa52b833f805f7dea6a116
  upgradeable: 'no'
  admin: '0xff557ee391e6be6b56c952e62c6e4e8f7682eb36'
value:
  usd: 8588
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving the owner account to real code, stop using relayed transactions and wallet signatures; move
  funds by direct calls.
evidence_level: source
checks:
- id: rec
  source: '0x6eb8a25e9f13f4a3309473d38a646879b7ed1802'
  file: wallet.sol
  line: 820
  has: require(_isOwner(from), "invalid signature");
  says: the recovered signer must be the owner
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x6eb8a25e9f13f4a3309473d38a646879b7ed1802'
  file: wallet.sol
  line: 606
  has: require(isValidSignature(dataHash, _signature) == _EIP_1654
  says: relayed transactions need the owner's signature
  for:
  - what
- id: exec
  source: '0x6eb8a25e9f13f4a3309473d38a646879b7ed1802'
  file: wallet.sol
  line: 776
  has: function executeTransaction(address _destination, uint256 _value, bytes memory _data) public onlyOwnerOrSelf
  says: the owner can call executeTransaction directly
  for:
  - action
  - evidence-1
  - justification
  - what
- id: send
  source: '0x6eb8a25e9f13f4a3309473d38a646879b7ed1802'
  file: wallet.sol
  line: 806
  has: _destination.call.value(_value)(_data);
  says: executeTransaction forwards all gas
  for:
  - justification
  - what
- id: transfer
  source: '0x6eb8a25e9f13f4a3309473d38a646879b7ed1802'
  file: wallet.sol
  line: 828
  has: public onlyOwnerOrSelf isNotZero(_amount)
  says: the owner can transfer assets directly
  for:
  - action
  - what
- id: owner
  call: '0x6eb8a25e9f13f4a3309473d38a646879b7ed1802'
  fn: owner()(address)
  is: '0xff557ee391e6be6b56c952e62c6e4e8f7682eb36'
  says: the owner at the block
  for:
  - whose
- id: ocode
  code: '0xff557ee391e6be6b56c952e62c6e4e8f7682eb36'
  is: empty
  says: the owner has no code at the block
  for:
  - whose
- id: nottr
  call: '0x6eb8a25e9f13f4a3309473d38a646879b7ed1802'
  fn: isTransferable()(bool)
  is: 'false'
  says: ownership cannot be transferred
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-6eb8a25e, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Verified wallet with one fixed owner (no code, ownership not transferable): relayed transactions
    and the wallet''s signature answers recover the owner''s ECDSA key (no ERC-1271), but every value exit (executeTransaction,
    transfer, bulkTransfer, batchExecuteTransaction, topUpGas) is open to the owner directly; the old claim''s oracle
    key belongs to another contract of the bundle. Moved to signed-shortcut-lost, PQ-19, INFORMATIONAL. Refuter
    agreed.'
related: []
---

## What happens

The wallet accepts relayed transactions and answers signature checks only with its owner's ECDSA signature. If the owner's account takes real code, both stop; an EIP-7702 delegation keeps working. The owner still moves ETH and tokens by direct calls, so nothing locks.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x6eb8a25e9f13f4a3309473d38a646879b7ed1802#code) requires the ECDSA-recovered address to be the owner; executeTransaction lets the owner call directly.

## Reviewer notes

### Mechanism

isValidSignature(bytes32,bytes) (wallet.sol 818-822) recovers the signer with ECDSA and requires it to be the owner. executeRelayedTransaction (597-616, controller only) and isValidSignature(bytes,bytes) (634-639) both go through it. executeTransaction (776-811) and transfer (828-848) are onlyOwnerOrSelf, so the owner calls them directly; executeTransaction forwards all gas with call.value (806). The owner is an account without code at the block; ownership is not transferable (isTransferable false; transferOwnership requires it, ownable.sol 55).

### Checks

- Header facts: this address alone, at block 26,438,999; 2,417 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: isValidSignature compares the recovered address with the owner directly (820).
- Ruled out: funds locked: executeTransaction and transfer need no signature from the owner (776, 828).
- Ruled out: the oracle's fixed CryptoCompare key in oracle.sol: that is a separate contract in the source bundle, not this wallet's check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
