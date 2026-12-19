---
id: largeoracle-3435359d-rotate-signer-before-migrating
format: 2
title: LargeOracle's current key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the current key's account takes real code; that key can sign its successor with update
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3435359df1d8c126ea1b68bb51e958fdf43f8272'
  name: LargeOracle
  code: verified
  code_url: https://etherscan.io/address/0x1f0f3a80549fbaf6a616399bfd24ad8223a9cf7d#code
  proxy_of: '0x1f0f3a80549fbaf6a616399bfd24ad8223a9cf7d'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcb444a1892721d9aa7a075c92a67051134033ccd'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Have the current key sign a successor with update before that key's account takes real code.
evidence_level: source
checks:
- id: verify
  source: '0x1f0f3a80549fbaf6a616399bfd24ad8223a9cf7d'
  file: LargeOracle.sol
  lines:
  - 1187
  - 1190
  has: return oracleMap[nonce].oracle == ECDSA.recover(digest, signature);
  says: verifyUpdate compares the recovered address with the one key stored for the nonce
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x1f0f3a80549fbaf6a616399bfd24ad8223a9cf7d'
  file: LargeOracle.sol
  line: 594
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover, with all remaining gas
  for:
  - evidence-1
  - what
- id: contract-upd
  source: '0x1f0f3a80549fbaf6a616399bfd24ad8223a9cf7d'
  file: LargeOracle.sol
  lines:
  - 1195
  - 1197
  has: return verifyUpdate(largeNonce, digest, signature);
  says: verifyContractUpdate (upgrade approvals) uses the key of the current nonce
  for:
  - admin
  - upgradeable
  - what
- id: update
  source: '0x1f0f3a80549fbaf6a616399bfd24ad8223a9cf7d'
  file: LargeOracle.sol
  lines:
  - 1113
  - 1119
  has: require(verifyUpdate(largeNonce, digest, signature), "Invalid signature"); executeUpdate(newLargeNonce, newSize,
    newMerkleRoot, newOracle);
  says: update installs the next key when the current key signs it
  for:
  - action
  - justification
- id: execute
  source: '0x1f0f3a80549fbaf6a616399bfd24ad8223a9cf7d'
  file: LargeOracle.sol
  lines:
  - 1204
  - 1209
  has: largeNonce = newLargeNonce;
  says: executeUpdate stores the new key under the next nonce and moves the nonce
  for:
  - action
  - justification
  - what
- id: upd-sim
  call: '0x3435359df1d8c126ea1b68bb51e958fdf43f8272'
  data: '0x94d23fc6000000000000000000000000000000000000000000000000000000000000000311111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000411111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a01fd9343bce99b2865d4f63e8ece20ca5b741772ead1069e28cc878bf52015f4b8b089c65f5f24b8ca8d3a987c2392a4ea7b379c457f85d7b91cab609d39c441c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Invalid signature
  says: from any address, update with a signature that is not the current key's reverts on the signature
  for:
  - action
  - justification
- id: exc-rec
  source: '0x1f0f3a80549fbaf6a616399bfd24ad8223a9cf7d'
  file: LargeOracle.sol
  lines:
  - 1140
  - 1141
  has: address signer = ECDSA.recover(digest, signature); require(keyToAddress(signerPbcKey) == signer, "Incorrect
    key provided");
  says: updateExceptional recovers each member's vote with ECDSA
  for:
  - what
- id: exc-member
  source: '0x1f0f3a80549fbaf6a616399bfd24ad8223a9cf7d'
  file: LargeOracle.sol
  lines:
  - 1148
  - 1149
  has: require(verifyMerkleProof(proof, currentOracle.merkleRoot, signerPbcKey), "Signer not part of oracle");
  says: a voter must be in the current committee's Merkle tree
  for:
  - what
- id: exc-thr
  source: '0x1f0f3a80549fbaf6a616399bfd24ad8223a9cf7d'
  file: LargeOracle.sol
  lines:
  - 1155
  - 1157
  has: if (signatureCounters[digest] > 2 * (currentOracle.size / 3)) { executeUpdate(newLargeNonce, newSize, newMerkleRoot,
    newOracle);
  says: the new key is installed once more than 2 x (size / 3) members voted for it
  for:
  - what
- id: exc-comment
  source: '0x1f0f3a80549fbaf6a616399bfd24ad8223a9cf7d'
  file: LargeOracle.sol
  line: 1123
  has: in case the threshold key is broken
  says: the source calls the stored key a threshold key
  for:
  - notes
- id: nonce
  call: '0x3435359df1d8c126ea1b68bb51e958fdf43f8272'
  fn: largeNonce()(uint64)
  is: 37
  says: the current nonce is 37
  for:
  - action
  - admin
  - evidence-1
  - evidence-3
- id: nonce-24875
  call: '0x3435359df1d8c126ea1b68bb51e958fdf43f8272'
  fn: largeNonce()(uint64)
  is: 37
  at: 24875000
  says: it was 37 at block 24,875,000
  for:
  - evidence-3
- id: nonce-245
  call: '0x3435359df1d8c126ea1b68bb51e958fdf43f8272'
  fn: largeNonce()(uint64)
  is: 30
  at: 24500000
  says: it was 30 at block 24,500,000
  for:
  - evidence-3
- id: key
  call: '0x3435359df1d8c126ea1b68bb51e958fdf43f8272'
  data: '0xd4eec37f0000000000000000000000000000000000000000000000000000000000000025'
  is: '0x0000000000000000000000000000000000000000000000000000000000000025ea07c6162e278d7ceb342b15212dc4f38bd8612bc28bab30e3881e90244d9b9e000000000000000000000000cb444a1892721d9aa7a075c92a67051134033ccd'
  says: 'the record for nonce 37: committee size 37, a member root, key 0xcb444a1892721d9aa7a075c92a67051134033ccd'
  for:
  - admin
  - evidence-1
  - justification
  - what
- id: key36
  call: '0x3435359df1d8c126ea1b68bb51e958fdf43f8272'
  data: '0xd4eec37f0000000000000000000000000000000000000000000000000000000000000024'
  is: '0x00000000000000000000000000000000000000000000000000000000000000297a1cff550c87fb172aba4f8e90d737943b9fe888960330c6c77d0be648c050ab000000000000000000000000a98f3dbd740e2b4e2c9fc627640fea8d6ae6315e'
  says: nonce 36 held another key, 0xa98f3dbd740e2b4e2c9fc627640fea8d6ae6315e
  for:
  - evidence-3
- id: key38
  call: '0x3435359df1d8c126ea1b68bb51e958fdf43f8272'
  data: '0xd4eec37f0000000000000000000000000000000000000000000000000000000000000026'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: no key is stored for nonce 38
  for:
  - action
- id: key-code
  code: '0xcb444a1892721d9aa7a075c92a67051134033ccd'
  is: empty
  says: the current key has no code
  for:
  - evidence-3
  - justification
- id: key-nonce
  nonce: '0xcb444a1892721d9aa7a075c92a67051134033ccd'
  is: 0
  says: the current key has nonce 0
  for:
  - evidence-3
- id: impl-slot
  storage: '0x3435359df1d8c126ea1b68bb51e958fdf43f8272'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001f0f3a80549fbaf6a616399bfd24ad8223a9cf7d'
  says: it is an EIP-1967 proxy of 0x1f0f3a80549fbaf6a616399bfd24ad8223a9cf7d
  for:
  - upgradeable
- id: up-src
  source: '0x1f0f3a80549fbaf6a616399bfd24ad8223a9cf7d'
  file: LargeOracle.sol
  lines:
  - 1048
  - 1051
  has: require(_largeOracle().verifyContractUpdate(message, signature), "Invalid signature");
  says: upgradeTo changes the implementation when the approval check passes
  for:
  - admin
  - upgradeable
  - what
- id: up-self
  source: '0x1f0f3a80549fbaf6a616399bfd24ad8223a9cf7d'
  file: LargeOracle.sol
  lines:
  - 1223
  - 1225
  has: return LargeOracleInterface(address(this));
  says: its own upgrades are approved by itself, so by its current key
  for:
  - admin
  - upgradeable
  - what
- id: f393-lo
  call: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  fn: largeOracle()(address)
  is: '0x3435359df1d8c126ea1b68bb51e958fdf43f8272'
  says: vault 0xf393d008077c97f2632fa04a910969ac58f88e3c names it as large oracle
  for:
  - evidence-2
  - what
  - whose
- id: f393-lonce
  call: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  fn: largeOracleNonce()(uint64)
  is: 37
  says: that vault's stored large-oracle nonce is 37
  for:
  - notes
- id: f393-upd
  call: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  data: '0x2333ad8b00000000000000000000000000000000000000000000000000000000000000250000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000040111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000041a01fd9343bce99b2865d4f63e8ece20ca5b741772ead1069e28cc878bf52015f4b8b089c65f5f24b8ca8d3a987c2392a4ea7b379c457f85d7b91cab609d39c441c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Could not verify signature
  says: that vault's oracle update with nonce 37 from any address fails only on the large oracle's signature
  for:
  - what
- id: f393-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  is: '133968799360333901662'
  says: that vault holds 133.968799360333901662 ETH
  for:
  - evidence-2
  - whose
- id: v74-lo
  call: '0x74c0a1946d10faf9048e9ac59d1401bbbfc54ca4'
  fn: largeOracle()(address)
  is: '0x3435359df1d8c126ea1b68bb51e958fdf43f8272'
  says: vault 0x74c0a1946d10faf9048e9ac59d1401bbbfc54ca4 names it as large oracle
  for:
  - evidence-2
  - what
  - whose
- id: v74-upd
  source: '0xaa350d6f83e90275bffd528cb18310880ae170d9'
  file: WithdrawAndDepositErc20.sol
  lines:
  - 1346
  - 1347
  has: require(largeOracle.verifyUpdate(newLargeOracleNonce, digest, signature), "Could not verify signature");
  says: the vault's oracle update asks the large oracle's verifyUpdate
  for:
  - what
- id: v74-up
  source: '0xaa350d6f83e90275bffd528cb18310880ae170d9'
  file: WithdrawAndDepositErc20.sol
  lines:
  - 1228
  - 1231
  has: require(_largeOracle().verifyContractUpdate(message, signature), "Invalid signature");
  says: the vault's upgrades ask the large oracle's verifyContractUpdate
  for:
  - what
- id: v74-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x74c0a1946d10faf9048e9ac59d1401bbbfc54ca4'
  is: '10665399551'
  says: that vault holds 10,665.399551 USDT
  for:
  - evidence-2
  - whose
- id: v74-dep
  source: '0xaa350d6f83e90275bffd528cb18310880ae170d9'
  file: WithdrawAndDepositErc20.sol
  lines:
  - 1527
  - 1529
  has: token.safeTransferFrom(msg.sender, address(this), amount);
  says: the vaults hold depositors' tokens
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3435359d, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: LargeOracle (EIP-1967 proxy, upgrades approved by its own key). It keeps
    one ECDSA key per nonce (nonce 37: 0xcb44...3ccd, no code) that approves oracle-set updates and upgrades of
    vaults 0xf393 and 0x74c0 and its own upgrades; the current key signs its successor via update (anyone submits),
    or 25 of 37 committee members vote via updateExceptional. INFORMATIONAL PQ-17, liveness; a stuck key locks nothing
    (vault withdrawals use small oracles and past-epoch proofs). Holds nothing; guards the vaults'' depositors.
    Refuter agreed with no objection; the reader then trimmed one mechanism sentence and its check (vault nonce
    detail) and resubmitted ACCEPTED.'
related: []
---

## What happens

LargeOracle approves oracle-set updates and upgrades of two bridge vaults, and its own upgrades, with the one ECDSA key it stores per nonce. If the current key's account takes real code, that key can no longer approve; 25 of the 37 committee members can then vote in a new key.

## Evidence

- [verifyUpdate](https://etherscan.io/address/0x1f0f3a80549fbaf6a616399bfd24ad8223a9cf7d#code) accepts only the key it stores per nonce: 0xcb444a1892721d9aa7a075c92a67051134033ccd for 37.
- [Two vaults](https://etherscan.io/address/0xf393d008077c97f2632fa04a910969ac58f88e3c) holding 133.97 ETH and 10,665.40 USDT name it as their large oracle.
- The [current key](https://etherscan.io/address/0xcb444a1892721d9aa7a075c92a67051134033ccd) has no code and nonce 0; the stored nonce went from 30 to 37 between blocks 24,500,000 and 24,875,000.

## Reviewer notes

### Mechanism

verifyUpdate(nonce, digest, signature) returns whether OpenZeppelin ECDSA.recover (plain ecrecover) gives the key stored in oracleMap[nonce]; verifyContractUpdate does the same for the current largeNonce (37, key 0xcb444a18...3ccd, no code, nonce 0). Vaults 0xf393d008...8e3c and 0x74c0a194...4ca4 install new oracle sets only with verifyUpdate and upgrade only with verifyContractUpdate; LargeOracle's own upgradeTo asks itself. The key is replaced by update(size, root, key, signature), which anyone may submit with the current key's signature over the next nonce, or by updateExceptional, where committee members prove membership against the stored root and each vote with their own ECDSA key; more than 2 x (37 / 3) = 24 votes install the new key. If the current key's account takes real code, update and all approvals that need it fail; the vaults keep paying withdrawals already signed by their own oracles. Rotations happen in practice: nonce 30 at block 24,500,000, 37 at block 24,875,000; nonce 36 held another key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A direct call: update, updateExceptional, verifyUpdate and upgradeTo have no caller path; only a signature from the stored key, or committee votes, counts, so this is not a signed shortcut.
- Ruled out: Upgrade only: update replaces the key without an upgrade, so the root issue is rotate-signer-before-migrating.
- Ruled out: ERC-1271: verifyUpdate compares the address ecrecover returns, with no call to the key's account.
- Ruled out: The fallback vote is ECDSA too: a committee member whose account takes real code cannot vote in updateExceptional.
- Ruled out: Consistent with the filed card contract-f393d008-rotate-signer-before-migrating, which names this contract and the key for nonce 37.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
