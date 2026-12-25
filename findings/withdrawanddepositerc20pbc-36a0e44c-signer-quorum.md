---
id: withdrawanddepositerc20pbc-36a0e44c-signer-quorum
format: 2
title: "Partisia's wMPC token mints on two oracles' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Two forged oracle keys mint wMPC up to the epoch's cap; the large oracle can upgrade the contract."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x36a0e44c73e5a6a7727817377c0127f320a9456e"
  name: "WithdrawAndDepositErc20Pbc"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x36a0e44c73e5a6a7727817377c0127f320a9456e#code
  proxy_of: "0x085d652629635032732df136c4b593099ada33e8"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3435359df1d8c126ea1b68bb51e958fdf43f8272"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the token to check post-quantum oracle signatures."
evidence_level: source
checks:
- id: "recover"
  source: "0x085d652629635032732df136c4b593099ada33e8"
  file: "WithdrawAndDepositErc20Pbc.sol"
  line: 1620
  has: "require(oracles[offset] == ECDSA.recover(digest, signature),"
  says: "withdraw recovers each signature with ECDSA and requires it to equal the stored oracle key"
  for:
  - evidence-1
  - what
- id: "quorum"
  source: "0x085d652629635032732df136c4b593099ada33e8"
  file: "WithdrawAndDepositErc20Pbc.sol"
  line: 1629
  has: "require(sigs >= (oracles.length / 2) + 1, \"Not enough signatures\");"
  says: "withdraw needs signatures from a majority of the oracles"
  for:
  - evidence-1
  - what
- id: "verifyupd"
  source: "0x085d652629635032732df136c4b593099ada33e8"
  file: "WithdrawAndDepositErc20Pbc.sol"
  line: 1558
  has: "require(largeOracle.verifyUpdate(newLargeOracleNonce, digest, signature),"
  says: "update requires the large oracle to verify a signature over the new oracle keys"
  for:
  - evidence-2
- id: "setoracles"
  source: "0x085d652629635032732df136c4b593099ada33e8"
  file: "WithdrawAndDepositErc20Pbc.sol"
  line: 1570
  has: "oracles = newOracles;"
  says: "update installs the new oracle set"
  for:
  - evidence-2
- id: "lastwd"
  tx: "0x59199bada0646817f5d72afc752303384714918ef480613f5f9624e853e77322"
  to: "0x36a0e44c73e5a6a7727817377c0127f320a9456e"
  ok: true
  says: "a withdraw call to this address succeeded at block 26,192,078"
  for:
  - evidence-3
- id: "cap"
  source: "0x085d652629635032732df136c4b593099ada33e8"
  file: "WithdrawAndDepositErc20Pbc.sol"
  line: 1599
  has: "require(withdrawSum + amount <= withdrawMaximum, \"Unable to withdraw amount\");"
  says: "withdrawals in an epoch are capped by withdrawMaximum"
  for:
  - what
- id: "size"
  call: "0x36a0e44c73e5a6a7727817377c0127f320a9456e"
  fn: "getOracleSize()(uint256)"
  is: "3"
  says: "three oracle keys at the block"
  for:
  - what
- id: "lo"
  call: "0x36a0e44c73e5a6a7727817377c0127f320a9456e"
  fn: "largeOracle()(address)"
  is: "0x3435359Df1D8C126ea1b68BB51E958fdf43F8272"
  says: "the large oracle contract set at the block"
  for:
  - justification
  - action
  - admin
- id: "upg"
  source: "0x085d652629635032732df136c4b593099ada33e8"
  file: "WithdrawAndDepositErc20Pbc.sol"
  line: 1437
  has: "require(_largeOracle().verifyContractUpdate(message, signature), \"Invalid signature\");"
  says: "upgradeTo changes the implementation on a signature the large oracle verifies"
  for:
  - justification
  - action
  - upgradeable
- id: "team"
  source: "0x085d652629635032732df136c4b593099ada33e8"
  file: "WithdrawAndDepositErc20Pbc.sol"
  line: 1367
  has: "Copyright (C) 2022 Partisia Blockchain Foundation"
  says: "the verified source names Partisia Blockchain Foundation as its author"
  for:
  - notes
- id: "wsum"
  call: "0x36a0e44c73e5a6a7727817377c0127f320a9456e"
  fn: "withdrawSum()(uint256)"
  is: "1925010313"
  says: "withdrawn so far in this oracle epoch"
  for:
  - notes
  - what
- id: "wmax"
  call: "0x36a0e44c73e5a6a7727817377c0127f320a9456e"
  fn: "withdrawMaximum()(uint256)"
  is: "5000000000"
  says: "the epoch's withdrawal cap, not reached"
  for:
  - notes
  - what
- id: "impl"
  storage: "0x36a0e44c73e5a6a7727817377c0127f320a9456e"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000085d652629635032732df136c4b593099ada33e8"
  says: "the EIP-1967 implementation slot names WithdrawAndDepositErc20Pbc"
  for:
  - notes
  - what
- id: "o1"
  code: "0x54297ba9f0683ba71aab14ffe0e9f9014a86bd32"
  is: "empty"
  says: "oracle key 1 has no code"
  for:
  - notes
  - what
- id: "o2"
  code: "0x59f0ecee41420b58cb2ca88a4cc92a62e241e38c"
  is: "empty"
  says: "oracle key 2 has no code"
  for:
  - notes
  - what
- id: "o3"
  code: "0xc5977bc26961e87fd65cbd13bf185835d12cc33d"
  is: "empty"
  says: "oracle key 3 has no code"
  for:
  - notes
  - what
- id: "k0"
  call: "0x36a0e44c73e5a6a7727817377c0127f320a9456e"
  fn: "oracles(uint256)(address)"
  args: ["0"]
  is: "0x54297Ba9f0683bA71aaB14fFe0e9F9014A86bD32"
  says: "stored oracle key 0"
  for:
  - notes
  - what
- id: "k1"
  call: "0x36a0e44c73e5a6a7727817377c0127f320a9456e"
  fn: "oracles(uint256)(address)"
  args: ["1"]
  is: "0x59f0eceE41420B58cB2CA88A4CC92a62E241e38C"
  says: "stored oracle key 1"
  for:
  - notes
  - what
- id: "k2"
  call: "0x36a0e44c73e5a6a7727817377c0127f320a9456e"
  fn: "oracles(uint256)(address)"
  args: ["2"]
  is: "0xC5977bC26961E87fD65CBD13Bf185835D12CC33D"
  says: "stored oracle key 2"
  for:
  - notes
  - what
- id: "sym"
  call: "0x36a0e44c73e5a6a7727817377c0127f320a9456e"
  fn: "symbol()(string)"
  is: "wMPC"
  says: "the token's symbol is wMPC"
  for:
  - notes
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Three oracle keys, 2 of 3, cap not reached, recent withdrawal, upgrade via large oracle: read at the block; MEDIUM per step 3."
  claims: "eea82f4774f4c670cfbfd475cfc6508916bcbd9039e42382a3a7801b4a981583"
related:
- withdrawanddepositerc20pbc-36a0e44c-rotate-signer-before-migrating
---

## What happens

This contract is Partisia's wMPC token on Ethereum. It mints tokens for a withdrawal from Partisia when two of its three oracle keys have signed with ECDSA. A quantum attacker who derives two keys can mint wMPC up to the cap of each epoch.

## Evidence

- [withdraw](https://etherscan.io/address/0x085d652629635032732df136c4b593099ada33e8#code) recovers each signature with ECDSA and requires a stored oracle key and a majority of the oracles.
- [update](https://etherscan.io/address/0x085d652629635032732df136c4b593099ada33e8#code) replaces the oracle set when the large oracle accepts a signature over the new keys.
- A [withdrawal](https://etherscan.io/tx/0x59199bada0646817f5d72afc752303384714918ef480613f5f9624e853e77322) signed by the oracles succeeded on 2026-10-14.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to WithdrawAndDepositErc20Pbc, the wMPC token, which mints on withdrawal and burns on deposit. withdraw (lines 1594-1640) requires withdrawSum + amount <= withdrawMaximum (line 1599), then for each 65-byte signature oracles[offset] == ECDSA.recover(digest, signature) (line 1620), and oracles.length/2 + 1 signatures (line 1629); it mints to the destination. With 3 oracles, 2 must sign. update (lines 1538-1574) needs a largeOracleNonce no lower than the stored one and a signature the large oracle contract (0x3435...8272) verifies for that nonce (line 1558); it stores the old epoch's Merkle root (line 1561), installs the new keys (line 1570) and resets withdrawSum (line 1573). withdrawFromPastEpoch (line 1648) mints, for anyone with a Merkle proof, a withdrawal of a past epoch without signatures. upgradeTo (line 1435) changes the implementation on a signature the large oracle verifies (line 1437). Rated MEDIUM (exposure rubric, step 3): a contract upgrade that the large oracle approves. At the block the three stored oracles are key accounts without code, and the epoch cap is not reached.

### Checks

- eth_getCode at block 26,700,000: 1,115 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x085d652629635032732df136c4b593099ada33e8
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify for 0x36a0e44c73e5a6a7727817377c0127f320a9456e: verified, name ERC1967Proxy
- Sourcify for 0x085d652629635032732df136c4b593099ada33e8: verified, name WithdrawAndDepositErc20Pbc
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the three oracle keys, the epoch sum and cap, the implementation and the large oracle read at the block; MEDIUM kept (exposure rubric, step 3: an upgrade the large oracle approves).