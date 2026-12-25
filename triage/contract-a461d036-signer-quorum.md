---
id: contract-a461d036-signer-quorum
format: 2
title: "Hyperlane module for chain 6714 trusts two of three ECDSA validator keys"
status: candidate
severity: LOW
justification: "Two forged keys pass any message; one owner can switch every route to another module with a setting."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xa461d0360830599d3b68e4b6fe3d5b3b694ff54c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa461d0360830599d3b68e4b6fe3d5b3b694ff54c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 154972884
  whose: users
  basis: "escrow"
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the routes to a module that checks post-quantum validator signatures."
evidence_level: bytecode
checks:
- id: "vt"
  call: "0xa461d0360830599d3b68e4b6fe3d5b3b694ff54c"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x24e9121965a747ed340e67dd70fe4b69f994450b", "0x291de48b40f88dd8f8377e456b9e4f2366fa2e3a", "0xed42dd3fdc5a8e255eaf6fd9e92b6fa81de50f8a"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xa461d0360830599d3b68e4b6fe3d5b3b694ff54c"
  has: "00000000000000000000000024e9121965a747ed340e67dd70fe4b69f994450b000000000000000000000000291de48b40f88dd8f8377e456b9e4f2366fa2e3a000000000000000000000000ed42dd3fdc5a8e255eaf6fd9e92b6fa81de50f8a"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0x4e4d198ffccefd3d3173697a4a6bb89a9f58a31b"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0xa461d0360830599d3b68e4b6fe3d5b3b694ff54c"
  has: "734e4d198ffccefd3d3173697a4a6bb89a9f58a31b"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xa461d0360830599d3b68e4b6fe3d5b3b694ff54c"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x250ba4e73a365cefdd170a2b1ff9fc03097d64f3"
  data: "0xde523cf3"
  reverts: true
  says: "the route names no module of its own, so the Mailbox default applies"
  for:
  - evidence-2
  - what
- id: "default-ism"
  call: "0xbc9de608366cb445db704894ecd15e6f1581ab67"
  data: "0x6e5f516e"
  is: "0x000000000000000000000000a461d0360830599d3b68e4b6fe3d5b3b694ff54c"
  says: "the Mailbox's default module"
  for:
  - evidence-2
  - what
- id: "holds-250ba4-dai"
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x250ba4e73a365cefdd170a2b1ff9fc03097d64f3"]
  is: "155000201471000000000000000"
  says: "the route 0x250ba4e7 holds 155,000,201.4710 DAI"
  for:
  - what
  - evidence-2
- id: "holds-250ba4-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x250ba4e73a365cefdd170a2b1ff9fc03097d64f3"]
  is: "4000000"
  says: "the route 0x250ba4e7 holds 4.0000 USDT"
  for:
  - what
  - evidence-2
- id: "dai-limit"
  call: "0x250ba4e73a365cefdd170a2b1ff9fc03097d64f3"
  data: "0x35075b52a5e92f3efb6826155f1f728e162af9d7cda33a574a1153b58f03ea01cc37e568"
  is: "0x00000000000000000000000000000000000000000000d3c21bcecceda1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d3c21bcecceda1000000000000000000000000000000000000000000000000000000000000006b2d04d7"
  says: "the bridge's limit is 1 million DAI a day"
  for:
  - what
  - notes
- id: "limit-src"
  source: "0x3b76ee52a0d38f2fb0787fb95447b06d07ce278c"
  file: "contracts/HyperlaneTokenBridge.sol"
  line: 284
  has: "if (cfg.current24hAmount + amountLocal > cfg.dailyLimit) {"
  says: "a message above the daily limit is booked as a claim, not paid"
  for:
  - what
  - notes
- id: "limit-usdt"
  call: "0x250ba4e73a365cefdd170a2b1ff9fc03097d64f3"
  data: "0x35075b528b1a1d9c2b109e527c9134b25b1a1833b16b6594f92daa9f6d9b7a6024bce9d0"
  is: "0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000006b2d04d7"
  says: "the bridge's daily limit for USDT"
  for:
  - notes
- id: "limit-usdc"
  call: "0x250ba4e73a365cefdd170a2b1ff9fc03097d64f3"
  data: "0x35075b52d6aca1be9729c13d677335161321649cccae6a591554772516700f986f942eaa"
  is: "0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000006b2d04d7"
  says: "the bridge's daily limit for USDC"
  for:
  - notes
- id: "limit-eth"
  call: "0x250ba4e73a365cefdd170a2b1ff9fc03097d64f3"
  data: "0x35075b52aaaebeba3810b1e6b70781f14b2d72c1cb89c0b2b320c43bb67ff79f562f5ff4"
  is: "0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000006b2d04d7"
  says: "the bridge's daily limit for ETH"
  for:
  - notes
- id: "owner-upgrades"
  call: "0x250ba4e73a365cefdd170a2b1ff9fc03097d64f3"
  data: "0x4f1ef2860000000000000000000000003b76ee52a0d38f2fb0787fb95447b06d07ce278c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x73d7297753f47414a436c1b4123c5113917a496d"
  is: "0x"
  says: "the owner account can upgrade the bridge at the block"
  for:
  - evidence-3
  - notes
- id: "other-upgrades"
  call: "0x250ba4e73a365cefdd170a2b1ff9fc03097d64f3"
  data: "0x4f1ef2860000000000000000000000003b76ee52a0d38f2fb0787fb95447b06d07ce278c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - evidence-3
  - notes
- id: "bridge-owner"
  call: "0x250ba4e73a365cefdd170a2b1ff9fc03097d64f3"
  fn: "owner()(address)"
  is: "0x73d7297753f47414a436c1b4123c5113917a496d"
  says: "the owner of the bridge"
  for:
  - evidence-3
  - justification
  - action
  - notes
- id: "owner-sent"
  nonce: "0x73d7297753f47414a436c1b4123c5113917a496d"
  min: 10
  says: "the owner has sent transactions, so its public key is known"
  for:
  - evidence-3
  - notes
- id: "proxy-admin"
  storage: "0xbc9de608366cb445db704894ecd15e6f1581ab67"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000001ad8c85515b81d832894849b9c6720d03bd77b70"
  says: "the proxy admin that can upgrade the Mailbox"
  for:
  - action
  - notes
- id: "proxy-admin-owner"
  call: "0x1ad8c85515b81d832894849b9c6720d03bd77b70"
  fn: "owner()(address)"
  is: "0x73d7297753f47414a436c1b4123c5113917a496d"
  says: "the same account owns that proxy admin"
  for:
  - justification
  - action
  - notes
- id: "can-change"
  call: "0xbc9de608366cb445db704894ecd15e6f1581ab67"
  fn: "owner()(address)"
  is: "0x73d7297753f47414a436c1b4123c5113917a496d"
  says: "the owner of the Mailbox, who sets its default module, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0xbc9de608366cb445db704894ecd15e6f1581ab67"
  data: "0xf794687a000000000000000000000000a461d0360830599d3b68e4b6fe3d5b3b694ff54c"
  from: "0x73d7297753f47414a436c1b4123c5113917a496d"
  is: "0x"
  says: "the owner of the Mailbox names another default module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xbc9de608366cb445db704894ecd15e6f1581ab67"
  data: "0xf794687a000000000000000000000000a461d0360830599d3b68e4b6fe3d5b3b694ff54c"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-a461d036-fixed-signer
---

## What happens

This Hyperlane module decides whether a message from chain 6714 is genuine: two of its three validators must have signed it with ECDSA. One bridge relies on it and holds about 155 million DAI. A quantum attacker who derives two keys can fake messages and take it, up to 1 million DAI a day.

## Evidence

- [The module](https://etherscan.io/address/0xa461d0360830599d3b68e4b6fe3d5b3b694ff54c#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x250ba4e73a365cefdd170a2b1ff9fc03097d64f3) holds 155,000,201.47 DAI and accepts messages from chain 6714 through this module, the Mailbox's default for that chain.
- [One account](https://etherscan.io/address/0x73d7297753f47414a436c1b4123c5113917a496d) owns the bridge and the Mailbox; with its key, an attacker can upgrade the bridge and take everything at once.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module. Value basis escrow: what those routes hold in ETH and priced tokens (0x250ba4e7 155,000,201.47 DAI). The bridge pays at most 1,000,000 DAI a day; anything above is booked as a claim that is paid out on later days under the same limit. Its limits for USDT, USDC and ETH are set so high that they never bind; it holds under $5 of those. One account owns the Mailbox, its proxy admin and the bridge itself. It can name another module or pause the bridge. It has sent transactions, so its key is exposed too: whoever derives it can upgrade the bridge and take everything at once, whatever the daily limit says. No second module can pass the same messages, so the threshold that counts for the route is two. Rated LOW (exposure rubric, step 3): every route's check runs through a setting that one owner, 0x73d72977, controls (setDefaultIsm on the Mailbox).

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xa461d0360830599d3b68e4b6fe3d5b3b694ff54c: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
