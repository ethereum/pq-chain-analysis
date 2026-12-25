---
id: bridgeethethereum-2add4242-signer-key
format: 2
title: "Bridge pays out USDC on one stored key's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged key pays out the USDC; the owner can replace the signer by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x2add4242b7eb8aa167ee374f706b8db28258c708"
  name: "BridgeEthEthereum"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2add4242b7eb8aa167ee374f706b8db28258c708#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6278a66aefa73180416572aae73d119fd5ca9778"
value:
  usd: 11
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks a post-quantum signature and move the USDC to it."
evidence_level: source
checks:
- id: "fwd"
  source: "0x2add4242b7eb8aa167ee374f706b8db28258c708"
  file: "BridgeEthEthereum.sol"
  lines: [2352, 2353]
  has: "_bridgeSigner,"
  says: "forward checks the signature against the stored bridge signer"
  for: [what, evidence-1]
- id: "recover"
  source: "0x2add4242b7eb8aa167ee374f706b8db28258c708"
  file: "BridgeEthEthereum.sol"
  line: 2314
  has: "address _signer = ECDSA.recover(hash, v, r, s);"
  says: "the forward signature is recovered with ECDSA"
  for: [what, evidence-1, justification, action]
- id: "cmp"
  source: "0x2add4242b7eb8aa167ee374f706b8db28258c708"
  file: "BridgeEthEthereum.sol"
  lines: [2315, 2316]
  has: "revert BridgeInvalidSigner(_signer, from);"
  says: "forward reverts unless the recovered address is the bridge signer"
  for: [what, evidence-1]
- id: "pay"
  source: "0x2add4242b7eb8aa167ee374f706b8db28258c708"
  file: "BridgeEthEthereum.sol"
  line: 2374
  has: "token.transfer(to, amount);"
  says: "forward sends the token from the bridge to the recipient"
  for: [what, evidence-1]
- id: "token"
  storage: "0x2add4242b7eb8aa167ee374f706b8db28258c708"
  slot: "0x7"
  is: "0x0000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800"
  says: "the bridge's token is USDC (packed after the paused flag, which is false)"
  for: [what]
- id: "signer"
  call: "0x2add4242b7eb8aa167ee374f706b8db28258c708"
  fn: "signer()(address)"
  is: "0x6278b9d3b4a4dbc6938f798a4ef3af8b8824ed38"
  says: "the stored bridge signer"
  for: [what]
- id: "setsig"
  source: "0x2add4242b7eb8aa167ee374f706b8db28258c708"
  file: "BridgeEthEthereum.sol"
  line: 2087
  has: "function setSigner(address _signer) external onlyOwner {"
  says: "only the owner can call setSigner"
  for: [evidence-3, justification]
- id: "setsig2"
  source: "0x2add4242b7eb8aa167ee374f706b8db28258c708"
  file: "BridgeEthEthereum.sol"
  line: 2088
  has: "_bridgeSigner = _signer;"
  says: "setSigner replaces the bridge signer"
  for: [evidence-3]
- id: "owner"
  call: "0x2add4242b7eb8aa167ee374f706b8db28258c708"
  fn: "owner()(address)"
  is: "0x6278a66aefa73180416572aae73d119fd5ca9778"
  says: "the owner that can replace the signer"
  for: [evidence-3]
- id: "paused"
  call: "0x2add4242b7eb8aa167ee374f706b8db28258c708"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused"
  for: [notes]
- id: "usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2add4242b7eb8aa167ee374f706b8db28258c708"]
  is: 10998811
  says: "the bridge holds 10.998811 USDC"
  for: [what, evidence-2]
- id: "ecr"
  source: "0x2add4242b7eb8aa167ee374f706b8db28258c708"
  file: "BridgeEthEthereum.sol"
  line: 1326
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "ECDSA.recover calls the ecrecover precompile"
  for: [what, evidence-1]
- id: "set-signer"
  call: "0x2add4242b7eb8aa167ee374f706b8db28258c708"
  data: "0x6c19e7830000000000000000000000000000000000000000000000000000000000000001"
  from: "0x6278a66aefa73180416572aae73d119fd5ca9778"
  is: "0x"
  says: "the owner can store another signer"
  for: [evidence-3, justification, action]
- id: "set-signer-other"
  call: "0x2add4242b7eb8aa167ee374f706b8db28258c708"
  data: "0x6c19e7830000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-3, justification, action]
- id: "signed-forward"
  call: "0x2add4242b7eb8aa167ee374f706b8db28258c708"
  data: "0xb0cd8866000000000000000000000000612b7be154a64292aae070aaa86fcd66ba218071000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000a7d41b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f48657000000000000000000000000000000000000000000000000000000000000001092000000000000000000000000000000000000000000000000000000000000001cf4f5e2b815d5230ca23a4b6aa610af79f232ca5f4000e18536bae7c61d1466804740a1f3877de733972b8c7e65d10eeb3009f6cf94b6aefa81143a938e9bfa7c00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041fb28f3c99715e4373a6738aec365e84e8ee9d736b78f8dacce456255a2f14fe83cdde42a8cbb87d8a7b1ba087d120b85bd8e76c81d2b567c61a6020231b40bb31b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0x2add4242b7eb8aa167ee374f706b8db28258c708": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000009": "0x000000000000000000000000d2431ca38735c2fd438e2caa23f094191d89675b"}}}
  is: "0x"
  says: "a forward of all 10.998811 USDC to 0x...beef, signed by a test key stored as bridge signer and a test depositor key, passes"
  for: [what, evidence-1, justification]
- id: "signed-forward-refused"
  call: "0x2add4242b7eb8aa167ee374f706b8db28258c708"
  data: "0xb0cd8866000000000000000000000000612b7be154a64292aae070aaa86fcd66ba218071000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000a7d41b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f48657000000000000000000000000000000000000000000000000000000000000001092000000000000000000000000000000000000000000000000000000000000001cf4f5e2b815d5230ca23a4b6aa610af79f232ca5f4000e18536bae7c61d1466804740a1f3877de733972b8c7e65d10eeb3009f6cf94b6aefa81143a938e9bfa7c00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041fb28f3c99715e4373a6738aec365e84e8ee9d736b78f8dacce456255a2f14fe83cdde42a8cbb87d8a7b1ba087d120b85bd8e76c81d2b567c61a6020231b40bb31b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xdccb3d5e"
  says: "the same forward reverts with BridgeInvalidSigner while the real bridge signer is stored"
  for: [what, evidence-1]
- id: "deposit-in"
  source: "0x2add4242b7eb8aa167ee374f706b8db28258c708"
  file: "BridgeEthEthereum.sol"
  lines: [2135, 2137]
  has: "token.receiveWithAuthorization("
  says: "deposit pulls a depositor's USDC into the bridge, so the USDC held is deposits"
  for: [whose]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa28-c532-748a-bf58-95125984e053, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed-forward pays all the USDC on a test key stored as bridge signer and signed-forward-refused reverts with the real one; setsig and set-signer show the owner swaps the key"
  claims: "7b853463aa345b9e9e47ea2fe2ef73cec95c31c3b52890f5bd23750cc3c9e5f4"
related:
- bridgeethethereum-2add4242-rotate-signer-before-migrating
---

## What happens

This bridge pays out the USDC it holds when a transfer carries a signature from one stored bridge key. A quantum attacker who derives that key can sign transfers of all of it to any address.

## Evidence

- [forward](https://etherscan.io/address/0x2add4242b7eb8aa167ee374f706b8db28258c708#code) recovers the signature with ECDSA, requires the stored bridge signer and sends USDC to the recipient.
- It holds [10.99 USDC](https://etherscan.io/address/0x2add4242b7eb8aa167ee374f706b8db28258c708).
- The [owner](https://etherscan.io/address/0x6278a66aefa73180416572aae73d119fd5ca9778) can store another key, which still signs with ECDSA.

## Reviewer notes

### Mechanism

forward (BridgeEthEthereum.sol 2330-2367) checks the window and nonce, recovers the depositor's own signature, then _verifyForwardSignature (2314-2316) recovers the bridge signature and requires _bridgeSigner. It pays the recipient and the fees vault from the contract's USDC. An attacker signs the depositor's part with its own key: with a test key stored as bridge signer and another as depositor, a forward pays out all the USDC. setSigner is the owner's. The contract is not a proxy. Rated MEDIUM (exposure rubric, step 3): a new contract; the owner can store a key of its own and pay the USDC over.

### Checks

- eth_getCode at block 26,700,000: 12,921 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x6278a66aefa73180416572aae73d119fd5ca9778
- Sourcify for 0x2add4242b7eb8aa167ee374f706b8db28258c708: verified, name BridgeEthEthereum
- value at block 26,700,000: 0.00 ETH + 1 priced token = $11
- Ruled out: the depositor's signature stopping it: the depositor is any address the caller names.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: checked by a second reader with a forward signed by test keys; whose set to users (deposits); MEDIUM kept.
