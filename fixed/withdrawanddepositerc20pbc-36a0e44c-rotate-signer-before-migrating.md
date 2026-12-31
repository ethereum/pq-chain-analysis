---
id: withdrawanddepositerc20pbc-36a0e44c-rotate-signer-before-migrating
format: 2
title: Partisia wMPC bridge oracles must rotate keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until two oracle keys move to real code; the large oracle can install a new oracle set first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36a0e44c73e5a6a7727817377c0127f320a9456e'
  name: WithdrawAndDepositErc20Pbc
  project: partisia-blockchain
  code: verified
  code_url: https://etherscan.io/address/0x085d652629635032732df136c4b593099ada33e8#code
  proxy_of: '0x085d652629635032732df136c4b593099ada33e8'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3435359df1d8c126ea1b68bb51e958fdf43f8272'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace any oracle key through update before that oracle's account takes real code, so that two of three
  can still sign.
evidence_level: source
checks:
- id: recover
  source: '0x085d652629635032732df136c4b593099ada33e8'
  file: WithdrawAndDepositErc20Pbc.sol
  line: 1620
  has: require(oracles[offset] == ECDSA.recover(digest, signature),
  says: withdraw recovers each signature with ECDSA and requires it to equal the stored oracle key
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x085d652629635032732df136c4b593099ada33e8'
  file: WithdrawAndDepositErc20Pbc.sol
  line: 1629
  has: require(sigs >= (oracles.length / 2) + 1, "Not enough signatures");
  says: withdraw needs signatures from a majority of the oracles
  for:
  - evidence-1
  - justification
  - what
- id: cap
  source: '0x085d652629635032732df136c4b593099ada33e8'
  file: WithdrawAndDepositErc20Pbc.sol
  line: 1599
  has: require(withdrawSum + amount <= withdrawMaximum, "Unable to withdraw amount");
  says: withdrawals in an epoch are capped by withdrawMaximum
  for:
  - what
- id: wsum
  call: '0x36a0e44c73e5a6a7727817377c0127f320a9456e'
  fn: withdrawSum()(uint256)
  is: '1925010313'
  says: withdrawn so far in this oracle epoch
  for:
  - what
- id: wmax
  call: '0x36a0e44c73e5a6a7727817377c0127f320a9456e'
  fn: withdrawMaximum()(uint256)
  is: '5000000000'
  says: the epoch's withdrawal cap, not reached
  for:
  - what
- id: size
  call: '0x36a0e44c73e5a6a7727817377c0127f320a9456e'
  fn: getOracleSize()(uint256)
  is: '3'
  says: three oracle keys at the block
  for:
  - action
  - justification
  - what
- id: lastwd
  tx: '0x59199bada0646817f5d72afc752303384714918ef480613f5f9624e853e77322'
  to: '0x36a0e44c73e5a6a7727817377c0127f320a9456e'
  ok: true
  says: a withdraw call to this address succeeded at block 26,192,078
  for:
  - evidence-3
  - what
- id: verifyupd
  source: '0x085d652629635032732df136c4b593099ada33e8'
  file: WithdrawAndDepositErc20Pbc.sol
  line: 1558
  has: require(largeOracle.verifyUpdate(newLargeOracleNonce, digest, signature),
  says: update requires the large oracle to verify a signature over the new oracle keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setoracles
  source: '0x085d652629635032732df136c4b593099ada33e8'
  file: WithdrawAndDepositErc20Pbc.sol
  line: 1570
  has: oracles = newOracles;
  says: update installs the new oracle set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: past
  source: '0x085d652629635032732df136c4b593099ada33e8'
  file: WithdrawAndDepositErc20Pbc.sol
  line: 1648
  has: function withdrawFromPastEpoch(uint64 nonce,
  says: a past epoch's withdrawal is paid by Merkle proof against the stored root
  for:
  - what
- id: lo
  call: '0x36a0e44c73e5a6a7727817377c0127f320a9456e'
  fn: largeOracle()(address)
  is: '0x3435359Df1D8C126ea1b68BB51E958fdf43F8272'
  says: the large oracle contract set at the block
  for:
  - admin
  - upgradeable
  - what
- id: upg
  source: '0x085d652629635032732df136c4b593099ada33e8'
  file: WithdrawAndDepositErc20Pbc.sol
  line: 1437
  has: require(_largeOracle().verifyContractUpdate(message, signature), "Invalid signature");
  says: upgradeTo changes the implementation on a signature the large oracle verifies
  for:
  - admin
  - upgradeable
- id: impl
  storage: '0x36a0e44c73e5a6a7727817377c0127f320a9456e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000085d652629635032732df136c4b593099ada33e8'
  says: the EIP-1967 implementation slot names WithdrawAndDepositErc20Pbc
  for:
  - upgradeable
- id: no1271
  selector: '0x085d652629635032732df136c4b593099ada33e8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the implementation
  for:
  - notes
- id: no1271old
  selector: '0x085d652629635032732df136c4b593099ada33e8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the implementation
  for:
  - notes
- id: o1
  code: '0x54297ba9f0683ba71aab14ffe0e9f9014a86bd32'
  is: empty
  says: oracle key 1 has no code
  for:
  - notes
- id: o2
  code: '0x59f0ecee41420b58cb2ca88a4cc92a62e241e38c'
  is: empty
  says: oracle key 2 has no code
  for:
  - notes
- id: o3
  code: '0xc5977bc26961e87fd65cbd13bf185835d12cc33d'
  is: empty
  says: oracle key 3 has no code
  for:
  - notes
- id: team
  source: '0x085d652629635032732df136c4b593099ada33e8'
  file: WithdrawAndDepositErc20Pbc.sol
  line: 1367
  has: Copyright (C) 2022 Partisia Blockchain Foundation
  says: the verified source names Partisia Blockchain Foundation as its author
  for:
  - project
- id: k0
  call: '0x36a0e44c73e5a6a7727817377c0127f320a9456e'
  fn: oracles(uint256)(address)
  args:
  - '0'
  is: '0x54297Ba9f0683bA71aaB14fFe0e9F9014A86bD32'
  says: stored oracle key 0
  for:
  - notes
- id: k1
  call: '0x36a0e44c73e5a6a7727817377c0127f320a9456e'
  fn: oracles(uint256)(address)
  args:
  - '1'
  is: '0x59f0eceE41420B58cB2CA88A4CC92a62E241e38C'
  says: stored oracle key 1
  for:
  - notes
- id: k2
  call: '0x36a0e44c73e5a6a7727817377c0127f320a9456e'
  fn: oracles(uint256)(address)
  args:
  - '2'
  is: '0xC5977bC26961E87fD65CBD13Bf185835D12CC33D'
  says: stored oracle key 2
  for:
  - notes
- id: sym
  call: '0x36a0e44c73e5a6a7727817377c0127f320a9456e'
  fn: symbol()(string)
  is: wMPC
  says: the token's symbol is wMPC
  for:
  - what
- id: large-nonce
  call: "0x3435359df1d8c126ea1b68bb51e958fdf43f8272"
  fn: "largeNonce()(uint64)"
  is: 37
  says: "the large oracle is at its 37th key"
  for: [notes]
- id: large-key
  call: "0x3435359df1d8c126ea1b68bb51e958fdf43f8272"
  data: "0xd4eec37f0000000000000000000000000000000000000000000000000000000000000025"
  is: "0x0000000000000000000000000000000000000000000000000000000000000025ea07c6162e278d7ceb342b15212dc4f38bd8612bc28bab30e3881e90244d9b9e000000000000000000000000cb444a1892721d9aa7a075c92a67051134033ccd"
  says: "its current key, 0xcb444a18, signs a new oracle set"
  for: [notes]
- id: small-key-0
  call: "0x36a0e44c73e5a6a7727817377c0127f320a9456e"
  fn: "oracles(uint256)(address)"
  args: [0]
  is: "0x54297ba9f0683ba71aab14ffe0e9f9014a86bd32"
  says: "a key of this contract; it is not the large oracle’s"
  for: [notes]
- id: small-key-1
  call: "0x36a0e44c73e5a6a7727817377c0127f320a9456e"
  fn: "oracles(uint256)(address)"
  args: [1]
  is: "0x59f0ecee41420b58cb2ca88a4cc92a62e241e38c"
  says: "a key of this contract; it is not the large oracle’s"
  for: [notes]
- id: small-key-2
  call: "0x36a0e44c73e5a6a7727817377c0127f320a9456e"
  fn: "oracles(uint256)(address)"
  args: [2]
  is: "0xc5977bc26961e87fd65cbd13bf185835d12cc33d"
  says: "a key of this contract; it is not the large oracle’s"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-36a0e44c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Partisia wMPC bridge proxy: withdrawals need ECDSA signatures from 2 of 3 stored oracle keys, no
    ERC-1271; update() installs new oracle keys on the large oracle''s signature, so the issue is rotate-signer-before-migrating,
    not signer-upgrade-only. INFORMATIONAL PQ-17; live. Refuter agreed; after verification two unchecked nonce figures
    were dropped and a symbol check added.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (WithdrawAndDepositErc20Pbc.sol:1599-1629) needs 2 of 3 stored ECDSA oracle keys, no ERC-1271; update (:1558,1570) rotates keys; live: cap 1.93e9 of 5e9, withdraw tx 2026-10-14"
  claims: "c3340b66896453bee018f8edc487ee27002a7674ded71d2f41980db88c08a023"
related: []
---

## What happens

Partisia's wMPC token mints withdrawals when 2 of its 3 oracle keys sign with ECDSA; withdrawals are open, under the epoch cap. An oracle key whose account takes real code stops counting; an EIP-7702 delegation keeps working. The large oracle can install new keys; past epochs pay by Merkle proof.

## Evidence

- [withdraw](https://etherscan.io/address/0x085d652629635032732df136c4b593099ada33e8#code) recovers each signature with ECDSA and requires a stored oracle key and a majority of the oracles.
- [update](https://etherscan.io/address/0x085d652629635032732df136c4b593099ada33e8#code) replaces the oracle set when the large oracle accepts a signature over the new keys.
- A [withdrawal](https://etherscan.io/tx/0x59199bada0646817f5d72afc752303384714918ef480613f5f9624e853e77322) signed by the oracles succeeded on 2026-10-14.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to WithdrawAndDepositErc20Pbc, the wMPC token, which mints on withdrawal and burns on deposit. withdraw (lines 1594-1640) requires withdrawSum + amount <= withdrawMaximum (line 1599), then for each 65-byte signature oracles[offset] == ECDSA.recover(digest, signature) (line 1620), and oracles.length/2 + 1 signatures (line 1629); it mints to the destination. With 3 oracles, 2 must sign. Under EIP-8151 ecrecover returns nothing for an account with real code. update (lines 1538-1574) needs a largeOracleNonce no lower than the stored one and a signature the large oracle contract (0x3435...8272) verifies for that nonce (line 1558); it stores the old epoch's Merkle root (line 1561), installs the new keys (line 1570) and resets withdrawSum (line 1573). withdrawFromPastEpoch (line 1648) mints, for anyone with a Merkle proof, a withdrawal of a past epoch without signatures. upgradeTo (line 1435) changes the implementation on a signature the large oracle verifies (line 1437).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only: the oracle set is not replaceable only by an upgrade; update (line 1570) installs a new set on the large oracle's signature.
- Ruled out: an ERC-1271 path for oracles with real code: withdraw compares the recovered address directly (line 1620), and neither isValidSignature selector is in the implementation.
- Ruled out: a closed path: withdrawSum is 1,925,010,313 of withdrawMaximum 5,000,000,000 raw units, and a withdrawal succeeded at block 26,192,078.
- Ruled out: oracle keys already with code: the three stored oracle addresses have no code at the block.
- Ruled out: a rated issue for held withdrawal signatures: a pending withdrawal can still be paid by Merkle proof after the next update, and one migrated oracle leaves two of three.
- Ruled out: the large oracle contract 0x3435359df1d8c126ea1b68bb51e958fdf43f8272 verifies update and upgrade signatures with its own key; it is its own contract and not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
- 2026-12-28: re-read: the large oracle installs the keys; the rating waits on whose keys sign for it.
- 2026-12-31: the large oracle’s current key is none of this contract’s keys, so another key replaces a migrated one: back to fixed/ (#6053 step 2, #6858; skylenet’s reading on #6782, re-run here).
