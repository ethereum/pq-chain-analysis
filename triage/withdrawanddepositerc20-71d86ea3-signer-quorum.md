---
id: withdrawanddepositerc20-71d86ea3-signer-quorum
format: 2
title: "Partisia's WBTC bridge pays out on two oracles' ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Two forged oracle keys release deposited WBTC; the large oracle's signers can upgrade the contract."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x71d86ea3f8f3d45ebbd2b54fde7361067fdf1fd4"
  name: "WithdrawAndDepositErc20"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x71d86ea3f8f3d45ebbd2b54fde7361067fdf1fd4#code
  proxy_of: "0xaa350d6f83e90275bffd528cb18310880ae170d9"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3435359df1d8c126ea1b68bb51e958fdf43f8272"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum oracle signatures."
evidence_level: source
checks:
- id: "recover"
  source: "0xaa350d6f83e90275bffd528cb18310880ae170d9"
  file: "WithdrawAndDepositErc20.sol"
  line: 1408
  has: "require(oracles[offset] == ECDSA.recover(digest, signature),"
  says: "withdraw recovers each signature with ECDSA and requires it to equal the stored oracle key"
  for:
  - evidence-1
  - what
- id: "quorum"
  source: "0xaa350d6f83e90275bffd528cb18310880ae170d9"
  file: "WithdrawAndDepositErc20.sol"
  line: 1417
  has: "require(sigs >= (oracles.length / 2) + 1, \"Not enough signatures\");"
  says: "withdraw needs signatures from a majority of the oracles"
  for:
  - evidence-1
  - what
- id: "verifyupd"
  source: "0xaa350d6f83e90275bffd528cb18310880ae170d9"
  file: "WithdrawAndDepositErc20.sol"
  line: 1346
  has: "require(largeOracle.verifyUpdate(newLargeOracleNonce, digest, signature),"
  says: "update requires the large oracle to verify a signature over the new oracle keys"
  for:
  - evidence-2
- id: "setoracles"
  source: "0xaa350d6f83e90275bffd528cb18310880ae170d9"
  file: "WithdrawAndDepositErc20.sol"
  line: 1358
  has: "oracles = newOracles;"
  says: "update installs the new oracle set"
  for:
  - evidence-2
- id: "size"
  call: "0x71d86ea3f8f3d45ebbd2b54fde7361067fdf1fd4"
  fn: "getOracleSize()(uint256)"
  is: "3"
  says: "the bridge has 3 oracle keys at the block"
  for:
  - what
- id: "deposit"
  source: "0xaa350d6f83e90275bffd528cb18310880ae170d9"
  file: "WithdrawAndDepositErc20.sol"
  line: 1528
  has: "token.safeTransferFrom(msg.sender, address(this), amount);"
  says: "deposits are users' own tokens"
  for:
  - what
- id: "lo"
  call: "0x71d86ea3f8f3d45ebbd2b54fde7361067fdf1fd4"
  fn: "largeOracle()(address)"
  is: "0x3435359Df1D8C126ea1b68BB51E958fdf43F8272"
  says: "the large oracle contract is set at the block"
  for:
  - justification
  - action
  - admin
- id: "upg"
  source: "0xaa350d6f83e90275bffd528cb18310880ae170d9"
  file: "WithdrawAndDepositErc20.sol"
  line: 1230
  has: "require(_largeOracle().verifyContractUpdate(message, signature), \"Invalid signature\");"
  says: "upgradeTo changes the implementation on a signature the large oracle verifies"
  for:
  - justification
  - action
  - upgradeable
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- withdrawanddepositerc20-71d86ea3-rotate-signer-before-migrating
---

## What happens

This bridge pays out WBTC when two of its three oracle keys sign the withdrawal with ECDSA. A quantum attacker who derives two keys can take the WBTC that users deposit. It has held none so far.

## Evidence

- [withdraw](https://etherscan.io/address/0xaa350d6f83e90275bffd528cb18310880ae170d9#code) recovers each signature with ECDSA and requires a stored oracle key and a majority of the oracles.
- [update](https://etherscan.io/address/0xaa350d6f83e90275bffd528cb18310880ae170d9#code) replaces the oracle set when the large oracle accepts a signature over the new keys.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to WithdrawAndDepositErc20 (token WBTC). withdraw (lines 1382-1428) hashes the request, walks the bitmask, and for each 65-byte signature requires oracles[offset] == ECDSA.recover(digest, signature) (line 1408); it then needs oracles.length/2 + 1 signatures (line 1417) and sends the tokens (line 1427). At the block there are 3 oracles, so 2 must sign; a submitter can leave one oracle out of the bitmask. update (lines 1326-1363) asks the large oracle contract (largeOracle() = 0x3435...8272) to verify a signature over the new keys (line 1346) and installs the new set (line 1358). withdrawFromPastEpoch pays from a past epoch's Merkle root without oracle signatures. upgradeTo (line 1228) also changes the implementation on a signature that the large oracle verifies (line 1230). Rated MEDIUM (exposure rubric, step 3): a contract upgrade that the large oracle approves.

### Checks

- eth_getCode at block 26,700,000: 1,101 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xaa350d6f83e90275bffd528cb18310880ae170d9
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify and Etherscan for 0x71d86ea3f8f3d45ebbd2b54fde7361067fdf1fd4: not verified
- Sourcify for 0xaa350d6f83e90275bffd528cb18310880ae170d9: verified, name WithdrawAndDepositErc20
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
