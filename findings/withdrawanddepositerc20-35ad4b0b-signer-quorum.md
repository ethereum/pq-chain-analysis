---
id: withdrawanddepositerc20-35ad4b0b-signer-quorum
format: 2
title: "Partisia WBTC bridge copy with no oracle keys set yet"
status: confirmed
severity: LOW
justification: "No oracle key is stored, so nothing passes; only the large oracle can install keys. No deposit was ever made here."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x35ad4b0b41d01ae67c747c37cedf6e26b08eb906"
  name: "WithdrawAndDepositErc20"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x35ad4b0b41d01ae67c747c37cedf6e26b08eb906#code
  proxy_of: "0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866"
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
impact: liveness
action: "Don't install oracle keys here before an upgrade that checks post-quantum signatures."
evidence_level: source
checks:
- id: "oracles"
  call: "0x35ad4b0b41d01ae67c747c37cedf6e26b08eb906"
  fn: "getOracleSize()(uint256)"
  is: "0"
  says: "no oracle key is stored"
  for:
  - evidence-1
  - what
  - justification
  - action
- id: "withdraw-call"
  call: "0x35ad4b0b41d01ae67c747c37cedf6e26b08eb906"
  fn: "withdraw(uint64,address,uint256,uint32,bytes)()"
  args: [0, "0x0000000000000000000000000000000000000001", 1, 1, "0x"]
  reverts_with: "Not enough signatures"
  says: "withdraw cannot pass with no oracle stored"
  for:
  - evidence-1
  - what
- id: "recover"
  source: "0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866"
  file: "WithdrawAndDepositErc20.sol"
  line: 1404
  has: "require(oracles[offset] == ECDSA.recover(digest, signature),"
  says: "withdraw compares each recovered address with a stored oracle key"
  for:
  - evidence-1
  - what
- id: "quorum"
  source: "0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866"
  file: "WithdrawAndDepositErc20.sol"
  line: 1413
  has: "require(sigs >= (oracles.length / 2) + 1, \"Not enough signatures\");"
  says: "withdraw needs a majority of the oracles"
  for:
  - evidence-1
  - what
- id: "update-src"
  source: "0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866"
  file: "WithdrawAndDepositErc20.sol"
  line: 1342
  has: "require(largeOracle.verifyUpdate(newLargeOracleNonce, digest, signature),"
  says: "update asks the large oracle to verify a signature over the new keys"
  for:
  - evidence-2
  - justification
  - action
- id: "update-set"
  source: "0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866"
  file: "WithdrawAndDepositErc20.sol"
  line: 1354
  has: "oracles = newOracles;"
  says: "update stores the new oracle set"
  for:
  - evidence-2
- id: "update-call"
  call: "0x35ad4b0b41d01ae67c747c37cedf6e26b08eb906"
  data: "0x2333ad8b00000000000000000000000000000000000000000000000000000000000000250000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000040111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000041a01fd9343bce99b2865d4f63e8ece20ca5b741772ead1069e28cc878bf52015f4b8b089c65f5f24b8ca8d3a987c2392a4ea7b379c457f85d7b91cab609d39c441c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000002"
  reverts_with: "Could not verify signature"
  says: "update with large-oracle nonce 37, from any address, fails only on the large oracle's signature check"
  for:
  - evidence-2
- id: "large"
  call: "0x35ad4b0b41d01ae67c747c37cedf6e26b08eb906"
  fn: "largeOracle()(address)"
  is: "0x3435359Df1D8C126ea1b68BB51E958fdf43F8272"
  says: "the large oracle is 0x3435359df1d8c126ea1b68bb51e958fdf43f8272"
  for:
  - evidence-2
  - admin
- id: "upg"
  source: "0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866"
  file: "WithdrawAndDepositErc20.sol"
  line: 1226
  has: "require(_largeOracle().verifyContractUpdate(message, signature), \"Invalid signature\");"
  says: "upgradeTo changes the implementation on a signature the large oracle verifies"
  for:
  - upgradeable
- id: "token"
  call: "0x35ad4b0b41d01ae67c747c37cedf6e26b08eb906"
  fn: "token()(address)"
  is: "0x2260FAC5E5542a773Aa44fBCfeDf7C193bc2C599"
  says: "the bridged token is WBTC"
  for:
  - notes
  - justification
- id: "deposits"
  call: "0x35ad4b0b41d01ae67c747c37cedf6e26b08eb906"
  fn: "depositNonce()(uint64)"
  is: "0"
  says: "no deposit has been made"
  for:
  - notes
  - justification
- id: "wbtc"
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x35ad4b0b41d01ae67c747c37cedf6e26b08eb906"]
  is: "0"
  says: "the bridge holds no WBTC"
  for:
  - notes
  - justification
- id: "impl-slot"
  storage: "0x35ad4b0b41d01ae67c747c37cedf6e26b08eb906"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000085e6c9a404532c256e95e62d9fc3bfe7e0ca3866"
  says: "the address is an EIP-1967 proxy of 0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866"
  for:
  - notes
  - justification
- id: "withdraw-sends"
  source: "0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866"
  file: "WithdrawAndDepositErc20.sol"
  line: 1423
  has: "_sendValue(destination, amount);"
  says: "a withdrawal that passes sends the amount through _sendValue"
  for: [justification, notes]
- id: "pays-own"
  source: "0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866"
  file: "WithdrawAndDepositErc20.sol"
  lines: [1528, 1530]
  has: "token.safeTransfer(destination, amount);"
  says: "_sendValue transfers WBTC the bridge holds; nothing is minted"
  for: [justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw needs a majority of stored oracle keys; none is stored, no deposit was made and no WBTC is held: dormant"
  claims: "b32f20ba0a57946997490010b038775e450e5f9227d2cf3ea33d8b4a87325f5e"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: oracles 0, recover and quorum show nothing passes; update-src and large show only the large oracle installs keys; deposits, wbtc, withdraw-sends and pays-own bound it"
  claims: "b8bf19c52fb44a8a3535400928988021c21feac3956ff96ebfad1ca5fad11bf3"
related:
- withdrawanddepositerc20-35ad4b0b-rotate-signer-before-migrating
---

## What happens

This copy of Partisia's WBTC bridge pays withdrawals on its oracles' ECDSA signatures, but it stores no oracle key and holds no WBTC. Once the large oracle installs keys, a quantum attacker who derives a majority of them can take users' deposits.

## Evidence

- [withdraw](https://etherscan.io/address/0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866#code) requires a majority of stored oracle keys to sign with ECDSA; with none stored it reverts.
- [update](https://etherscan.io/address/0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866#code) installs a new oracle set when the large oracle 0x3435359df1d8c126ea1b68bb51e958fdf43f8272 accepts a signature over it.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to WithdrawAndDepositErc20, initialized with token WBTC, zero oracle keys and large oracle 0x3435...8272. withdraw (lines 1378-1424) walks the bitmask and requires oracles[offset] == ECDSA.recover(digest, signature) (line 1404), then oracles.length/2 + 1 signatures (line 1413); with no oracle stored the loop stops at once and the call reverts with Not enough signatures. update (lines 1322-1358) accepts any large-oracle nonce at or above the stored one (0), asks largeOracle.verifyUpdate (line 1342) and stores the new keys (line 1354); a test call with nonce 37 and a wrong signature reverts on the signature. upgradeTo (line 1226) changes the implementation when the large oracle's verifyContractUpdate accepts. Rated LOW (exposure rubric; the three conditions for a closed path, the census on #5908): no oracle key is stored, only the large oracle, its administration, can install one, and nobody is stranded, since no deposit was ever made. That covers the other chain too: a withdrawal transfers WBTC this bridge holds (lines 1423, 1529) and mints nothing, so it gives back only what was deposited here. The path is dormant at the block: no oracle key is stored, so every withdrawal reverts, no deposit has been made and the bridge holds no WBTC.

### Checks

- eth_getCode at block 26,700,000: 1,115 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify for 0x35ad4b0b41d01ae67c747c37cedf6e26b08eb906: verified, name ERC1967Proxy
- Sourcify for 0x85e6c9a404532c256e95e62d9fc3bfe7e0ca3866: verified, name WithdrawAndDepositErc20
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the oracle set, the deposits and the WBTC held read at the block; LOW kept (exposure rubric, step 3: no key can sign at the block).
- 2026-12-28: LOW kept under the three conditions for a closed path (the census on #5908): the reason now names the guard, who can lift it, and why nobody waits behind it.
- 2026-12-28: LOW kept by the census's ruling of 04:31 UTC on #5908: added the check that a withdrawal only pays what the bridge holds.
