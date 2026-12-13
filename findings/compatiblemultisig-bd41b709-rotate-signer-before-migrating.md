---
id: compatiblemultisig-bd41b709-rotate-signer-before-migrating
format: 2
title: Wallet's contract signatures stop if all its owners move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if all three owners move to real code; any two owners can replace an owner key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02'
  name: CompatibleMultiSig
  code: verified
  code_url: https://etherscan.io/address/0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02#code
  copies: 3
  family: 1e55d3cc6e0865fe9631875c1e7d6e53
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Keep one owner key without real code, or replace one with replaceOwner, before every owner moves its account
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02'
  file: CompatibleMultiSig.sol
  line: 1485
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: isValidSignature recovers the signer of the hash with ECDSA
  for:
  - evidence-1
  - what
- id: isowner
  source: '0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02'
  file: CompatibleMultiSig.sol
  line: 1491
  has: if (!isOwner[signer]) {
  says: the recovered address must be a stored owner, else the check fails
  for:
  - evidence-1
  - justification
  - what
- id: approved
  source: '0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02'
  file: CompatibleMultiSig.sol
  line: 1471
  has: if (!approvedHash[hash]) {
  says: the hash must have been approved by the wallet first
  for:
  - evidence-1
  - what
- id: approve
  source: '0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02'
  file: CompatibleMultiSig.sol
  lines:
  - 1498
  - 1500
  has: onlyWallet
  says: approveHash can only be called by the wallet itself, through a multisig transaction
  for:
  - what
- id: onlywallet
  source: '0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02'
  file: CompatibleMultiSig.sol
  lines:
  - 1047
  - 1048
  has: require(msg.sender == address(this));
  says: onlyWallet functions run only when the wallet calls itself
  for:
  - action
  - evidence-2
  - justification
- id: replace
  source: '0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02'
  file: CompatibleMultiSig.sol
  lines:
  - 1161
  - 1173
  has: isOwner[newOwner] = true;
  says: replaceOwner, callable by the wallet itself, swaps an owner for a new one
  for:
  - action
  - evidence-2
  - justification
  - what
- id: confirm
  source: '0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02'
  file: CompatibleMultiSig.sol
  lines:
  - 1204
  - 1206
  has: ownerExists(msg.sender)
  says: an owner confirms a wallet transaction by calling it; the caller is checked, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execute
  source: '0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02'
  file: CompatibleMultiSig.sol
  lines:
  - 1235
  - 1238
  has: if (external_call(txn.destination, txn.value, txn.data))
  says: a transaction with enough confirmations is executed, so the wallet can call its own onlyWallet functions
  for:
  - evidence-2
- id: precompile
  source: '0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02'
  file: CompatibleMultiSig.sol
  line: 709
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover with all gas forwarded
  for:
  - notes
- id: owners
  call: '0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02'
  fn: getOwners()(address[])
  is:
  - '0xaed159dbd34f054d923beb57c936e1e62831542b'
  - '0xa9a98a59c0e2693e889aed4790a250ade65eab28'
  - '0x019e507097fa56ec2e32a30805053f1fa295025e'
  says: the wallet has three owners at the block, the keys whose signatures count
  for:
  - justification
  - what
- id: required
  call: '0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02'
  fn: required()(uint256)
  is: 2
  says: two owner confirmations execute a wallet transaction such as replaceOwner
  for:
  - evidence-2
  - justification
  - what
- id: f-owner-code-aed159db
  code: '0xaed159dbd34f054d923beb57c936e1e62831542b'
  is: empty
  says: the first owner is a plain account with no code at the block
  for:
  - what
- id: f-owner-code-a9a98a59
  code: '0xa9a98a59c0e2693e889aed4790a250ade65eab28'
  is: empty
  says: the second owner is a plain account with no code at the block
  for:
  - what
- id: f-owner-code-019e5070
  code: '0x019e507097fa56ec2e32a30805053f1fa295025e'
  is: empty
  says: the third owner is a plain account with no code at the block
  for:
  - what
- id: usetx
  tx: '0xba1226822abaf4b3c15f1d492c779129c7d468e02f5a84c4b8362795c04735ab'
  to: '0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02'
  ok: true
  says: a transaction to the wallet succeeded at block 26,304,552, so the wallet is in use
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bd41b709, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A multisig wallet whose ERC-1271 answer needs an approved hash plus one ECDSA signature from
    an owner; owners replace each other with replaceOwner by calling the wallet, with no signature. Three owners
    with no code, two required. Re-rated from LOW to INFORMATIONAL (PQ-17), a migration notice. Whether any hash
    was ever approved needs logs. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature needs an approved hash and an owner's ECDSA signature (approved, ecdsa, isowner); replaceOwner by owner calls (replace, confirm); owners read"
  claims: "bcf7e8f4ee9bf8d194e45265b5df30c76814289e1b28c06a77e47f953171e107"
related: []
---

## What happens

This multisig wallet answers ERC-1271 checks with a hash its owners approved on chain plus one owner's ECDSA signature. Its three owners are plain accounts at the block; two confirm a change of owner. An owner whose account takes real code can no longer sign here; if all do, signatures stop.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02#code) needs a hash the wallet approved and one ECDSA signature that recovers to an owner.
- [replaceOwner](https://etherscan.io/address/0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02#code) swaps an owner once two owners confirm by calling the wallet; the caller is checked, not a signature.

## Reviewer notes

### Mechanism

isValidSignature (CompatibleMultiSig.sol, lines 1460-1496) returns the ERC-1271 magic value only when the signature is 65 bytes, approvedHash[hash] is true, and ECDSA.recover (OpenZeppelin 4.9.3, a plain ecrecover at line 709 with all gas forwarded) returns an address with isOwner set. One owner's signature is enough; there is no ERC-1271 or code-size branch for an owner with code. approveHash and revokeHash are onlyWallet (msg.sender == address(this)), so only a multisig transaction sets a hash. Under EIP-8151 an owner with real code no longer recovers, ECDSA.recover then reverts with 'invalid signature', and isValidSignature reverts for that signature. Owner management (addOwner, removeOwner, replaceOwner, changeRequirement) is onlyWallet and runs through submitTransaction/confirmTransaction, which check msg.sender with ownerExists and execute once isConfirmed reaches required; no signature is recovered there, so the owners can still replace a key after migrating. At block 26,438,999 getOwners returns three owners, each a plain account with no code, and required is 2: the owner side of the path is live, and any two owners can replace a key. Whether any approved hash stands needs logs.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a fixed gas amount to the precompile: ECDSA.recover uses Solidity's ecrecover, which forwards all gas (line 709).
- Ruled out: the signed-shortcut pattern: the wallet's ERC-1271 signature has no direct substitute inside this contract; owners keep their on-chain confirmations, but isValidSignature needs a recovered owner.
- Ruled out: a recovery in the wallet's own transactions: the three latest traced calls (selector 0xc01a8c84, confirmTransaction(uint256)) recovered nothing; isValidSignature is a view called by other contracts.

### Questions

- Has this wallet ever approved a hash? ApproveHash(bytes32) logs from this address up to block 26,438,999 would show whether its ERC-1271 path is used at all, and RevokeHash whether any approval stands.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
