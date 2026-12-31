---
id: withdrawanddepositerc20-71d86ea3-rotate-signer-before-migrating
format: 2
title: Partisia WBTC bridge oracles must rotate keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until two oracle keys move to real code; the large oracle can install a new oracle set first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x71d86ea3f8f3d45ebbd2b54fde7361067fdf1fd4'
  name: WithdrawAndDepositErc20
  project: partisia-blockchain
  code: verified
  code_url: https://etherscan.io/address/0xaa350d6f83e90275bffd528cb18310880ae170d9#code
  proxy_of: '0xaa350d6f83e90275bffd528cb18310880ae170d9'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3435359df1d8c126ea1b68bb51e958fdf43f8272'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace any oracle key through update before that oracle's account takes real code, so that two of three
  can still sign.
evidence_level: source
checks:
- id: recover
  source: '0xaa350d6f83e90275bffd528cb18310880ae170d9'
  file: WithdrawAndDepositErc20.sol
  line: 1408
  has: require(oracles[offset] == ECDSA.recover(digest, signature),
  says: withdraw recovers each signature with ECDSA and requires it to equal the stored oracle key
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0xaa350d6f83e90275bffd528cb18310880ae170d9'
  file: WithdrawAndDepositErc20.sol
  line: 1417
  has: require(sigs >= (oracles.length / 2) + 1, "Not enough signatures");
  says: withdraw needs signatures from a majority of the oracles
  for:
  - evidence-1
  - justification
  - what
- id: size
  call: '0x71d86ea3f8f3d45ebbd2b54fde7361067fdf1fd4'
  fn: getOracleSize()(uint256)
  is: '3'
  says: the bridge has 3 oracle keys at the block
  for:
  - action
  - justification
  - what
- id: token
  call: '0x71d86ea3f8f3d45ebbd2b54fde7361067fdf1fd4'
  fn: token()(address)
  is: '0x2260FAC5E5542a773Aa44fBCfeDf7C193bc2C599'
  says: the bridged token is WBTC
  for:
  - what
  - whose
- id: bal
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x71d86ea3f8f3d45ebbd2b54fde7361067fdf1fd4'
  is: '0'
  says: the bridge holds no WBTC at the block
  for:
  - what
- id: depnonce
  call: '0x71d86ea3f8f3d45ebbd2b54fde7361067fdf1fd4'
  fn: depositNonce()(uint64)
  is: '0'
  says: no deposit has ever been made
  for:
  - what
- id: deposit
  source: '0xaa350d6f83e90275bffd528cb18310880ae170d9'
  file: WithdrawAndDepositErc20.sol
  line: 1528
  has: token.safeTransferFrom(msg.sender, address(this), amount);
  says: deposits are users' own tokens
  for:
  - whose
- id: verifyupd
  source: '0xaa350d6f83e90275bffd528cb18310880ae170d9'
  file: WithdrawAndDepositErc20.sol
  line: 1346
  has: require(largeOracle.verifyUpdate(newLargeOracleNonce, digest, signature),
  says: update requires the large oracle to verify a signature over the new oracle keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setoracles
  source: '0xaa350d6f83e90275bffd528cb18310880ae170d9'
  file: WithdrawAndDepositErc20.sol
  line: 1358
  has: oracles = newOracles;
  says: update installs the new oracle set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: lo
  call: '0x71d86ea3f8f3d45ebbd2b54fde7361067fdf1fd4'
  fn: largeOracle()(address)
  is: '0x3435359Df1D8C126ea1b68BB51E958fdf43F8272'
  says: the large oracle contract is set at the block
  for:
  - admin
  - upgradeable
  - what
- id: upg
  source: '0xaa350d6f83e90275bffd528cb18310880ae170d9'
  file: WithdrawAndDepositErc20.sol
  line: 1230
  has: require(_largeOracle().verifyContractUpdate(message, signature), "Invalid signature");
  says: upgradeTo changes the implementation on a signature the large oracle verifies
  for:
  - admin
  - upgradeable
- id: impl
  storage: '0x71d86ea3f8f3d45ebbd2b54fde7361067fdf1fd4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000aa350d6f83e90275bffd528cb18310880ae170d9'
  says: the EIP-1967 implementation slot names WithdrawAndDepositErc20
  for:
  - upgradeable
- id: no1271
  selector: '0xaa350d6f83e90275bffd528cb18310880ae170d9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 isValidSignature selector is not in the implementation
  for:
  - notes
- id: no1271old
  selector: '0xaa350d6f83e90275bffd528cb18310880ae170d9'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy isValidSignature selector is not in the implementation
  for:
  - notes
- id: team
  source: '0xaa350d6f83e90275bffd528cb18310880ae170d9'
  file: WithdrawAndDepositErc20.sol
  line: 1241
  has: Copyright (C) 2022 Partisia Blockchain Foundation
  says: the verified source names Partisia Blockchain Foundation as its author
  for:
  - project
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
  call: "0x71d86ea3f8f3d45ebbd2b54fde7361067fdf1fd4"
  fn: "oracles(uint256)(address)"
  args: [0]
  is: "0x577279fc9fce774ec857cc076d02e44a34602aac"
  says: "a key of this contract; it is not the large oracle’s"
  for: [notes]
- id: small-key-1
  call: "0x71d86ea3f8f3d45ebbd2b54fde7361067fdf1fd4"
  fn: "oracles(uint256)(address)"
  args: [1]
  is: "0x59f0ecee41420b58cb2ca88a4cc92a62e241e38c"
  says: "a key of this contract; it is not the large oracle’s"
  for: [notes]
- id: small-key-2
  call: "0x71d86ea3f8f3d45ebbd2b54fde7361067fdf1fd4"
  fn: "oracles(uint256)(address)"
  args: [2]
  is: "0xc343b9cd0a177dc96838294b44d8e8ec0525ad8d"
  says: "a key of this contract; it is not the large oracle’s"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-71d86ea3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To rotate-signer-before-migrating, INFORMATIONAL PQ-17: Partisia''s WBTC bridge pays withdrawals
    on 2 of 3 oracle ECDSA keys, and update() lets the large oracle install a new oracle set. Author and refuter
    agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw requires oracles[offset] == ECDSA.recover (line 1408) from a majority of 3 oracles (line 1417); update (lines 1346, 1358) lets the large oracle install a new set"
  claims: "58948d33ec360394b711d84cd48d52caa5a942c9b5ae435b75552feea34fc650"
related: []
---

## What happens

Partisia's WBTC bridge pays withdrawals when 2 of its 3 oracle keys sign with ECDSA. It has never taken a deposit and holds no WBTC. An oracle key whose account takes real code stops counting; an EIP-7702 delegation keeps working. The large oracle can install a new oracle set.

## Evidence

- [withdraw](https://etherscan.io/address/0xaa350d6f83e90275bffd528cb18310880ae170d9#code) recovers each signature with ECDSA and requires a stored oracle key and a majority of the oracles.
- [update](https://etherscan.io/address/0xaa350d6f83e90275bffd528cb18310880ae170d9#code) replaces the oracle set when the large oracle accepts a signature over the new keys.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to WithdrawAndDepositErc20 (token WBTC). withdraw (lines 1382-1428) hashes the request, walks the bitmask, and for each 65-byte signature requires oracles[offset] == ECDSA.recover(digest, signature) (line 1408); it then needs oracles.length/2 + 1 signatures (line 1417) and sends the tokens (line 1427). At the block there are 3 oracles, so 2 must sign; a submitter can leave one oracle out of the bitmask. Under EIP-8151 ecrecover returns nothing for an account with real code, so that oracle's signatures fail; a delegated account still recovers. update (lines 1326-1363) asks the large oracle contract (largeOracle() = 0x3435...8272) to verify a signature over the new keys (line 1346) and installs the new set (line 1358). withdrawFromPastEpoch pays from a past epoch's Merkle root without oracle signatures. upgradeTo (line 1228) also changes the implementation on a signature that the large oracle verifies (line 1230).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only: the oracle set is not replaceable only by an upgrade; update (line 1358) installs a new set on the large oracle's signature, so the issue is a stored signer set that a function can replace.
- Ruled out: an ERC-1271 path for oracles with real code: withdraw compares the recovered address directly (line 1408), and neither isValidSignature selector is in the implementation's code.
- Ruled out: not in use: the proxy is initialized (3 oracles, token WBTC, oracle set updated once, oracleNonce 1); it has never taken a deposit (depositNonce 0) and holds no WBTC, but nothing read shows it retired.
- Ruled out: the large oracle contract 0x3435359df1d8c126ea1b68bb51e958fdf43f8272 verifies update and upgrade signatures with its own keys; that is its own contract and not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
- 2026-12-28: re-read: the large oracle installs the keys; the rating waits on whose keys sign for it.
- 2026-12-31: the large oracle’s current key is none of this contract’s keys, so another key replaces a migrated one: back to fixed/ (#6053 step 2, #6858; skylenet’s reading on #6782, re-run here).
