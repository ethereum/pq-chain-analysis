---
id: hypxerc20-0720747c-hyperlane-mint
format: 2
title: "One relayer key can deliver Hyperlane messages that mint xSPACE"
status: confirmed
severity: MEDIUM
justification: "One recovered ECDSA key mints xSPACE within its bridge limit; the owner can switch the module, but none is post-quantum."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x0720747cfc571579f4d182c394dea62fc16914b6"
  name: "HypXERC20"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0720747cfc571579f4d182c394dea62fc16914b6#code
  proxy_of: "0x4edbf8469ccfbbb8635e6b30d480f1732af1e190"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x52e0b7a4402640743027c1287cbf6b3bf77f1521"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Drop the trusted relayer from the module, and switch to one that checks post-quantum signatures once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0x4edbf8469ccfbbb8635e6b30d480f1732af1e190"
  file: "contracts/token/extensions/HypXERC20.sol"
  line: 53
  has: "wrappedToken.mint(_recipient, _amountOrId);"
  says: "a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "token"
  call: "0x0720747cfc571579f4d182c394dea62fc16914b6"
  fn: "wrappedToken()(address)"
  is: "0x1d1498166ddceee616a6d99868e1e0677300056f"
  says: "the token it mints, xSPACE"
  for: [what]
- id: "ism"
  call: "0x0720747cfc571579f4d182c394dea62fc16914b6"
  fn: "interchainSecurityModule()(address)"
  is: "0x1adc1a2e95342a6d5ce16cc6da42a9681edeb686"
  says: "the module that decides whether a message counts"
  for: [what, evidence-2]
- id: "ism-modules"
  call: "0x1adc1a2e95342a6d5ce16cc6da42a9681edeb686"
  fn: "modulesAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xb1a9acc818d937a01eefaf9568bb8c71b9f6a007", "0xde43714400a92f6d9895f6aee5fa24b6de7b9a05"], 1]
  says: "it needs 1 of these 2 modules"
  for: [what, evidence-2, justification]
- id: "relayer-module"
  call: "0xb1a9acc818d937a01eefaf9568bb8c71b9f6a007"
  fn: "trustedRelayer()(address)"
  is: "0xaeaf0efbd23d02a8241d9c5e643222d2f730d6dd"
  says: "one module trusts this relayer"
  for: [what, evidence-2, justification]
- id: "relayer-rule"
  source: "0xb1a9acc818d937a01eefaf9568bb8c71b9f6a007"
  file: "contracts/isms/TrustedRelayerIsm.sol"
  line: 35
  has: "return mailbox.processor(message.id()) == trustedRelayer;"
  says: "it passes any message that relayer delivered"
  for: [what, evidence-2]
- id: "relayer-key"
  code: "0xaeaf0efbd23d02a8241d9c5e643222d2f730d6dd"
  is: "empty"
  says: "the relayer is a plain ECDSA key"
  for: [what, justification, notes]
- id: "relayer-sent"
  nonce: "0xaeaf0efbd23d02a8241d9c5e643222d2f730d6dd"
  min: 15
  says: "transactions it has sent"
  for: [notes]
- id: "router"
  call: "0x0720747cfc571579f4d182c394dea62fc16914b6"
  fn: "routers(uint32)(bytes32)"
  args: [8453]
  is: "0x0000000000000000000000004edbf8469ccfbbb8635e6b30d480f1732af1e190"
  says: "a router is enrolled for Base"
  for: [notes]
- id: "mint-limit"
  call: "0x1d1498166ddceee616a6d99868e1e0677300056f"
  fn: "mintingCurrentLimitOf(address)(uint256)"
  args: ["0x0720747cfc571579f4d182c394dea62fc16914b6"]
  is: 5000000000000000000000000
  says: "the token lets this router mint 5,000,000 xSPACE now"
  for: [what, notes]
- id: "supply"
  call: "0x1d1498166ddceee616a6d99868e1e0677300056f"
  fn: "totalSupply()(uint256)"
  is: 3254643542102515037249716
  says: "the supply here is 3,254,643 xSPACE"
  for: [evidence-3, notes]
- id: "owner"
  call: "0x0720747cfc571579f4d182c394dea62fc16914b6"
  fn: "owner()(address)"
  is: "0xaeaf0efbd23d02a8241d9c5e643222d2f730d6dd"
  says: "its owner is the same key"
  for: [justification, action, notes]
- id: "switch"
  call: "0x0720747cfc571579f4d182c394dea62fc16914b6"
  data: "0x0e72cc060000000000000000000000001adc1a2e95342a6d5ce16cc6da42a9681edeb686"
  from: "0xaeaf0efbd23d02a8241d9c5e643222d2f730d6dd"
  is: "0x"
  says: "the owner can set another module"
  for: [justification, action]
- id: "switch-other"
  call: "0x0720747cfc571579f4d182c394dea62fc16914b6"
  data: "0x0e72cc060000000000000000000000001adc1a2e95342a6d5ce16cc6da42a9681edeb686"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000204f776e61626c653a2063616c6c6572206973206e6f7420746865206f776e6572"
  says: "anyone else is refused"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d6e33ce7a8f53df4d6537e77e9d5806a0fd753aa/hyperlane-minters/run-2.txt"
  says: "the run on a fork: delivered as the relayer key, it mints; delivered by anyone else, refused"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d6e33ce7a8f53df4d6537e77e9d5806a0fd753aa/hyperlane-minters/HyperlaneMinters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "proxy-admin-owner"
  call: "0x52e0b7a4402640743027c1287cbf6b3bf77f1521"
  fn: "owner()(address)"
  is: "0xaeaf0efbd23d02a8241d9c5e643222d2f730d6dd"
  says: "the same key owns the proxy admin, so it can replace the code"
  for: [notes]
- id: "routes"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/444c8390a291bb968f56ec389aaefb07a6f174ec/minter-routes-7467/README.md"
  says: "the eight domains with a router, all behind this one module"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One module serves all eight routes and passes what the plain relayer key delivers; that key also owns the router and its proxy admin, so one key is the fewest. The mint limit of 5,000,000 is read. HypXERC20 is verified."
  claims: "cec9fed9f784c6900b2e6a3f869e044c920c1d85d753c0a18515421dd7fac392"
related: []
---

## What happens

This Hyperlane router mints xSPACE when a message from Base or another chain says so, up to its minting limit. Its security module accepts any message one trusted relayer delivers, and that relayer is a plain ECDSA key. A quantum attacker who recovers it mints xSPACE.

## Evidence

- [Its code](https://etherscan.io/address/0x4edbf8469ccfbbb8635e6b30d480f1732af1e190#code) mints what a delivered transfer states, through the xSPACE token.
- [Its module](https://etherscan.io/address/0x1adc1a2e95342a6d5ce16cc6da42a9681edeb686#readContract) needs one of two modules; [one](https://etherscan.io/address/0xb1a9acc818d937a01eefaf9568bb8c71b9f6a007#code) passes whatever the key 0xaeaf0efb delivers.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/d6e33ce7a8f53df4d6537e77e9d5806a0fd753aa/hyperlane-minters/run-2.txt), a message delivered as that key mints 3,254,643 xSPACE, the whole supply here again; delivered by anyone else, it is refused.

## Reviewer notes

### Mechanism

Hyperlane's Mailbox delivers a message once the recipient's module verifies it. xSPACE's module 0x1adc1a2e needs 1 of 2: the TrustedRelayerIsm 0xb1a9acc8, which passes a message whose processor was the key 0xaeaf0efb (TrustedRelayerIsm.sol line 35), or 0xde437144 (type 1). The router then mints through the xERC20 (HypXERC20.sol line 53), which lets it mint 5,000,000 xSPACE now. The relayer key has sent 15 transactions, so its public key is on chain.

Who can change it: the owner, the same key, can set another module.

Rating: that is one setting, but no module checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 2,882 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x4edbf8469ccfbbb8635e6b30d480f1732af1e190
- EIP-1967 admin slot at block 26,740,000: 0x52e0b7a4402640743027c1287cbf6b3bf77f1521
- Sourcify for 0x0720747cfc571579f4d182c394dea62fc16914b6: verified, name TransparentUpgradeableProxy
- Etherscan for 0x4edbf8469ccfbbb8635e6b30d480f1732af1e190: verified, name HypXERC20
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the router itself holds. What the minted tokens would sell for was not measured.
- The run delivers as the relayer key (standing in for an attacker who recovered it) with a part only for the relayer module; the same message delivered by another account is refused ("!verify").
- Routers are set for eight domains, and one module serves all of them (routes), so no route needs fewer than this one key. The same key owns the router and its proxy admin, so no switch does either.
- Not run: the other module's validators, and the other chains.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader: every route read by skylenet, and none needs fewer keys (#7467).
