---
id: withdrawanddepositerc20-35ad4b0b-rotate-signer-before-migrating
format: 2
title: 'Dormant Partisia WBTC bridge: oracle keys must rotate before taking real code'
status: candidate
severity: INFORMATIONAL
justification: Dormant with no oracle key; keys the large oracle installs can be replaced with update before moving
  to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35ad4b0b41d01ae67c747c37cedf6e26b08eb906'
  name: WithdrawAndDepositErc20
  project: partisia-blockchain
  code: verified
  code_url: https://etherscan.io/address/0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866#code
  proxy_of: '0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866'
  copies: 2
  family: a5fb2c77a5bf0c765b9c50fee3bfe211
  upgradeable: 'yes'
  admin: '0x3435359df1d8c126ea1b68bb51e958fdf43f8272'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace any oracle key through update before that oracle's account takes real code.
evidence_level: source
checks:
- id: team
  source: '0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866'
  file: WithdrawAndDepositErc20.sol
  line: 1486
  has: Copyright (C) 2022 Partisia Blockchain Foundation
  says: the verified source names the Partisia Blockchain Foundation
  for:
  - project
  - what
- id: token
  call: '0x35ad4b0b41d01ae67c747c37cedf6e26b08eb906'
  fn: token()(address)
  is: '0x2260FAC5E5542a773Aa44fBCfeDf7C193bc2C599'
  says: the bridged token is WBTC
  for:
  - what
- id: oracles
  call: '0x35ad4b0b41d01ae67c747c37cedf6e26b08eb906'
  fn: getOracleSize()(uint256)
  is: '0'
  says: no oracle key is stored
  for:
  - evidence-1
  - justification
  - what
- id: deposits
  call: '0x35ad4b0b41d01ae67c747c37cedf6e26b08eb906'
  fn: depositNonce()(uint64)
  is: '0'
  says: no deposit has been made
  for:
  - what
- id: wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x35ad4b0b41d01ae67c747c37cedf6e26b08eb906'
  is: '0'
  says: the bridge holds no WBTC
  for:
  - what
- id: withdraw-call
  call: '0x35ad4b0b41d01ae67c747c37cedf6e26b08eb906'
  fn: withdraw(uint64,address,uint256,uint32,bytes)()
  args:
  - 0
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 1
  - 0x
  reverts_with: Not enough signatures
  says: withdraw cannot pass with no oracle stored
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866'
  file: WithdrawAndDepositErc20.sol
  line: 1404
  has: require(oracles[offset] == ECDSA.recover(digest, signature),
  says: withdraw compares each recovered address with a stored oracle key
  for:
  - evidence-1
  - what
- id: quorum
  source: '0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866'
  file: WithdrawAndDepositErc20.sol
  line: 1413
  has: require(sigs >= (oracles.length / 2) + 1, "Not enough signatures");
  says: withdraw needs a majority of the oracles
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866'
  file: WithdrawAndDepositErc20.sol
  line: 770
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover
  for:
  - what
- id: update-src
  source: '0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866'
  file: WithdrawAndDepositErc20.sol
  line: 1342
  has: require(largeOracle.verifyUpdate(newLargeOracleNonce, digest, signature),
  says: update asks the large oracle to verify a signature over the new keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: update-set
  source: '0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866'
  file: WithdrawAndDepositErc20.sol
  line: 1354
  has: oracles = newOracles;
  says: update stores the new oracle set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: update-call
  call: '0x35ad4b0b41d01ae67c747c37cedf6e26b08eb906'
  data: '0x2333ad8b00000000000000000000000000000000000000000000000000000000000000250000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000040111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000041a01fd9343bce99b2865d4f63e8ece20ca5b741772ead1069e28cc878bf52015f4b8b089c65f5f24b8ca8d3a987c2392a4ea7b379c457f85d7b91cab609d39c441c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Could not verify signature
  says: update with large-oracle nonce 37, from any address, fails only on the large oracle's signature check
  for:
  - action
  - evidence-2
- id: large
  call: '0x35ad4b0b41d01ae67c747c37cedf6e26b08eb906'
  fn: largeOracle()(address)
  is: '0x3435359Df1D8C126ea1b68BB51E958fdf43F8272'
  says: the large oracle is 0x3435359df1d8c126ea1b68bb51e958fdf43f8272
  for:
  - admin
  - evidence-2
- id: upg
  source: '0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866'
  file: WithdrawAndDepositErc20.sol
  line: 1226
  has: require(_largeOracle().verifyContractUpdate(message, signature), "Invalid signature");
  says: upgradeTo changes the implementation on a signature the large oracle verifies
  for:
  - admin
  - upgradeable
- id: impl-slot
  storage: '0x35ad4b0b41d01ae67c747c37cedf6e26b08eb906'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000085e6c9a404532c256e95e62d9fc3bfe7e0ca3866'
  says: the address is an EIP-1967 proxy of 0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866
  for:
  - upgradeable
- id: dep-src
  source: '0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866'
  file: WithdrawAndDepositErc20.sol
  line: 1524
  has: token.safeTransferFrom(msg.sender, address(this), amount);
  says: the bridge would hold depositors' tokens
  for:
  - whose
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
- id: no-small-key
  call: "0x35ad4b0b41d01ae67c747c37cedf6e26b08eb906"
  fn: "oracles(uint256)(address)"
  args: [0]
  reverts: true
  says: "this contract stores no key of its own"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-35ad4b0b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A dormant Partisia WBTC bridge proxy: withdrawals need ECDSA signatures from oracle keys that update
    (line 1354) installs or replaces on the large oracle''s signature, without a code upgrade; at the block no oracle
    key is stored, no deposit was made, and it holds no WBTC or ETH. Moved from signer-upgrade-only to rotate-signer-before-migrating,
    INFORMATIONAL (PQ-17). The refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: no oracle key stored, a test withdraw reverting for lack of signatures, update installing keys on the large oracle signature (source and a test call), the empty balances. PQ-17 INFORMATIONAL fits as a dormant migration notice."
  claims: "7cf34c4c4bd18b3e40da6d1ba7632b735c11b0dc61055db95793a4daa3b9c6b7"
related: []
---

## What happens

This Partisia WBTC bridge stores no oracle keys, has taken no deposit and holds no WBTC, so no withdrawal passes today. The large oracle can install keys with update; withdrawals then need a majority of ECDSA signatures, and a key whose account takes real code stops counting.

## Evidence

- [withdraw](https://etherscan.io/address/0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866#code) requires a majority of stored oracle keys to sign with ECDSA; with none stored it reverts.
- [update](https://etherscan.io/address/0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866#code) installs a new oracle set when the large oracle 0x3435359df1d8c126ea1b68bb51e958fdf43f8272 accepts a signature over it.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to WithdrawAndDepositErc20, initialized with token WBTC, zero oracle keys and large oracle 0x3435...8272. withdraw (lines 1378-1424) walks the bitmask and requires oracles[offset] == ECDSA.recover(digest, signature) (line 1404), then oracles.length/2 + 1 signatures (line 1413); with no oracle stored the loop stops at once and the call reverts with Not enough signatures. update (lines 1322-1358) accepts any large-oracle nonce at or above the stored one (0), asks largeOracle.verifyUpdate (line 1342) and stores the new keys (line 1354); a test call with nonce 37 and a wrong signature reverts on the signature. upgradeTo (line 1226) changes the implementation when the large oracle's verifyContractUpdate accepts. Under EIP-8151 ecrecover returns nothing for an account with real code, so an installed oracle key that moves to real code stops counting; an EIP-7702 delegation keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: signer-upgrade-only: update (line 1354) replaces the oracle set without an upgrade, so the issue is a stored set that a function can replace.
- Ruled out: closed for good: the oracle set is empty, but update can install one when the large oracle's current key (nonce 37, 0xcb444a1892721d9aa7a075c92a67051134033ccd, no code) signs, so the contract is dormant, not closed.
- Ruled out: an ERC-1271 path for oracles with real code: withdraw compares the recovered address directly (line 1404).
- Ruled out: unused implementation: this is the proxy, initialized (slot 0 is 1) with its own token and large oracle; implementation 0x85e6...3866 is its own row.
- Ruled out: the large oracle's own key: LargeOracle 0x3435...8272 verifies update and upgrade signatures with its keys and has its own card (largeoracle-3435359d-rotate-signer-before-migrating).
- Ruled out: withdrawFromPastEpoch: it pays on a Merkle proof against a stored epoch root, with no signature; epochs(0) is empty here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
- 2026-12-28: re-read: the large oracle installs the keys; the rating waits on whose keys sign for it.
- 2026-12-31: the large oracle’s current key is none of this contract’s keys, so another key replaces a migrated one: back to fixed/ (#6053 step 2, #6858; skylenet’s reading on #6782, re-run here).
