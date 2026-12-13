---
id: wallet-9439f13a-signed-shortcut-lost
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
  address: '0x9439f13a120bfe1420e010b4d946d6d0dc834846'
  name: Wallet
  code: verified
  code_url: https://etherscan.io/address/0x9439f13a120bfe1420e010b4d946d6d0dc834846#code
  copies: 273
  family: 50f33a31aec8f7ac2c1c74df5917d52d
  upgradeable: 'no'
  admin: '0x9837103896199878cad21a42015ce0513fc2e80e'
value:
  usd: 2185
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
  source: '0x9439f13a120bfe1420e010b4d946d6d0dc834846'
  file: Wallet.sol
  line: 3597
  has: address from = _hashedData.recover(_signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: rec
  source: '0x9439f13a120bfe1420e010b4d946d6d0dc834846'
  file: Wallet.sol
  line: 3598
  has: require(_isOwner(from), "only owner");
  says: the recovered signer must be the owner; there is no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x9439f13a120bfe1420e010b4d946d6d0dc834846'
  file: Wallet.sol
  line: 3454
  has: require(isValidSignature(dataHash, _signature) == _EIP_1654, "sig not valid");
  says: relayed transactions need the owner's signature
  for:
  - what
- id: exec
  source: '0x9439f13a120bfe1420e010b4d946d6d0dc834846'
  file: Wallet.sol
  line: 3554
  has: function executeTransaction(address _destination, uint _value, bytes memory _data) public onlyOwnerOrSelf
  says: the owner can call executeTransaction directly
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x9439f13a120bfe1420e010b4d946d6d0dc834846'
  file: Wallet.sol
  line: 3606
  has: function transfer(address payable _to, address _asset, uint _amount) public onlyOwnerOrSelf
  says: the owner can transfer ETH and tokens directly
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0x9439f13a120bfe1420e010b4d946d6d0dc834846'
  file: Wallet.sol
  line: 2924
  has: require (_isOwner(msg.sender) || msg.sender == address(this), "only owner||self");
  says: onlyOwnerOrSelf admits the owner calling directly
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x9439f13a120bfe1420e010b4d946d6d0dc834846'
  fn: owner()(address)
  is: '0x9837103896199878cad21a42015ce0513fc2e80e'
  says: the owner at the block
  for:
  - what
  - whose
- id: ocode
  code: '0x9837103896199878cad21a42015ce0513fc2e80e'
  is: empty
  says: the owner has no code at the block
  for:
  - what
  - whose
- id: onon
  nonce: '0x9837103896199878cad21a42015ce0513fc2e80e'
  is: 45
  says: the owner has sent 45 transactions
  for:
  - notes
- id: nottr
  call: '0x9439f13a120bfe1420e010b4d946d6d0dc834846'
  fn: isTransferable()(bool)
  is: 'false'
  says: ownership is not transferable
  for:
  - notes
- id: trreq
  source: '0x9439f13a120bfe1420e010b4d946d6d0dc834846'
  file: Wallet.sol
  line: 314
  has: require(_isTransferable, "ownership is not transferable");
  says: transferOwnership requires the transferable flag
  for:
  - notes
- id: rnonce
  call: '0x9439f13a120bfe1420e010b4d946d6d0dc834846'
  fn: relayNonce()(uint256)
  is: '0'
  says: no relayed transaction has run at this wallet
  for:
  - notes
- id: ecr
  source: '0x9439f13a120bfe1420e010b4d946d6d0dc834846'
  file: Wallet.sol
  line: 2854
  has: return ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover, with no fixed gas amount
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9439f13a120bfe1420e010b4d946d6d0dc834846'
  is: '45000801583835053'
  says: the wallet holds 0.045 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9439f13a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: TokenCard Wallet 3.1.0: the owner''s ECDSA signature authorises relayed transactions and isValidSignature,
    while the owner can do the same acts by direct call. Ownership is not transferable, so there is no key to rotate:
    moved to signed-shortcut-lost, PQ-19 INFORMATIONAL, as for the filed wallets 0x6c5e91e9 and 0x6eb8a25e. Refuter
    agreed.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (Wallet.sol:3596-3598) requires the ECDSA-recovered signer to be the owner; executeTransaction and transfer are onlyOwnerOrSelf (line 2924), open to the owner directly"
  claims: "f662e1c6ce1a7456a7117ad3af443e9370a4452fb3eed40fa668986e00d270b4"
related: []
---

## What happens

The wallet runs relayed transactions and answers signature checks only if the ECDSA-recovered signer is its owner, an account without code. If the owner's account takes real code, both stop; an EIP-7702 delegation keeps working. The owner still moves the wallet's 0.045 ETH by direct calls.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x9439f13a120bfe1420e010b4d946d6d0dc834846#code) requires the ECDSA-recovered signer to be the owner; executeTransaction and transfer take direct owner calls.

## Reviewer notes

### Mechanism

TokenCard-style Wallet 3.1.0, deployed directly (not a proxy). isValidSignature(bytes32,bytes) (Wallet.sol 3596-3600) recovers the signer with the ECDSA library (ecrecover, line 2854) and requires it to equal the stored owner. executeRelayedTransaction (3449-3465, controller only) and isValidSignature(bytes,bytes) (3482-3487) go through it. executeTransaction (3554), transfer (3606), bulkTransfer (3431) and batchExecuteTransaction (3513) are onlyOwnerOrSelf (2924), so the owner calls them directly; a relayed call re-enters the wallet as self and reaches nothing more. The owner is an account without code with nonce 45. Ownership cannot move: isTransferable is false and transferOwnership requires it (line 314), so no rotation exists; the owner keeps the direct path instead. relayNonce is 0: no relayed transaction has run at this wallet.

### Checks

- Header facts: this address alone, at block 26,438,999; 273 addresses run this code.
- Ruled out: the old root issue rotate-signer-before-migrating: the owner does every act by a direct call and ownership cannot be transferred (isTransferable false), so this is a signed-shortcut notice, as the filed cards for Wallet 0x6c5e91e9 and 0x6eb8a25e (same TokenCard design) are.
- Ruled out: an ERC-1271 path for an owner with code: isValidSignature compares the recovered address with the owner directly (line 3598).
- Ruled out: funds locked: executeTransaction, transfer and bulkTransfer need no signature from the owner (lines 3554, 3606, 3431).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover (line 2854), which forwards the gas it needs; the dossier lists no replay.
- Ruled out: other copies: 273 addresses run this code, each with its own owner; this card states this address's own state only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
