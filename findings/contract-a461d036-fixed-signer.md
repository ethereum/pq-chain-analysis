---
id: contract-a461d036-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if two of three fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If two of three validators take real code, users' transfers are stuck unless the route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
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
  admin: none
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Switch every contract that relies on this module to one with other validators before they move to real code."
evidence_level: bytecode
checks:
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xa461d0360830599d3b68e4b6fe3d5b3b694ff54c']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor
  code: '0x73d7297753f47414a436c1b4123c5113917a496d'
  is: empty
  at: 26700000
  says: "the account that can make this change is a plain key"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x250ba4e73a365cefdd170a2b1ff9fc03097d64f3"
  data: "0xde523cf3"
  reverts: true
  at: 26700000
  says: "the route names no module of its own, so the Mailbox default applies"
  for: [evidence-3, what, justification]
- id: path-default-ism
  call: "0xbc9de608366cb445db704894ecd15e6f1581ab67"
  data: "0x6e5f516e"
  is: "0x000000000000000000000000a461d0360830599d3b68e4b6fe3d5b3b694ff54c"
  at: 26700000
  says: "the Mailbox's default module"
  for: [evidence-3, what, justification]
- id: money-holds-250ba4-dai
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x250ba4e73a365cefdd170a2b1ff9fc03097d64f3"]
  is: "155000201471000000000000000"
  at: 26700000
  says: "the route 0x250ba4e7 holds 155,000,201.4710 DAI"
  for: [what, justification, notes]
- id: money-holds-250ba4-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x250ba4e73a365cefdd170a2b1ff9fc03097d64f3"]
  is: "4000000"
  at: 26700000
  says: "the route 0x250ba4e7 holds 4.0000 USDT"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x250ba4e73a365cefdd170a2b1ff9fc03097d64f3"
  data: "0x4f1ef2860000000000000000000000003b76ee52a0d38f2fb0787fb95447b06d07ce278c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x73d7297753f47414a436c1b4123c5113917a496d"
  is: "0x"
  at: 26700000
  says: "the owner account can upgrade the bridge at the block"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x250ba4e73a365cefdd170a2b1ff9fc03097d64f3"
  data: "0x4f1ef2860000000000000000000000003b76ee52a0d38f2fb0787fb95447b06d07ce278c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0xa461d0360830599d3b68e4b6fe3d5b3b694ff54c"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x24e9121965a747ed340e67dd70fe4b69f994450b", "0x291de48b40f88dd8f8377e456b9e4f2366fa2e3a", "0xed42dd3fdc5a8e255eaf6fd9e92b6fa81de50f8a"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xa461d0360830599d3b68e4b6fe3d5b3b694ff54c"
  has: "734e4d198ffccefd3d3173697a4a6bb89a9f58a31b"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xa461d0360830599d3b68e4b6fe3d5b3b694ff54c"
  has: "00000000000000000000000024e9121965a747ed340e67dd70fe4b69f994450b000000000000000000000000291de48b40f88dd8f8377e456b9e4f2366fa2e3a000000000000000000000000ed42dd3fdc5a8e255eaf6fd9e92b6fa81de50f8a"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xa461d0360830599d3b68e4b6fe3d5b3b694ff54c"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - what
  - evidence-1
  - admin
  - upgradeable
- id: "recover"
  bytecode: "0x4e4d198ffccefd3d3173697a4a6bb89a9f58a31b"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - what
  - justification
- id: "threshold"
  bytecode: "0x4e4d198ffccefd3d3173697a4a6bb89a9f58a31b"
  has: "217468726573686f6c64"
  says: "the implementation carries the \"!threshold\" refusal"
  for:
  - what
  - justification
- id: "no-1271"
  selector: "0x4e4d198ffccefd3d3173697a4a6bb89a9f58a31b"
  fn: "isValidSignature(bytes32,bytes)"
  absent: true
  says: "the implementation never asks a validator through ERC-1271"
  for:
  - what
  - notes
- id: "no-setter"
  selector: "0x4e4d198ffccefd3d3173697a4a6bb89a9f58a31b"
  fn: "setValidatorsAndThreshold(address[],uint8)"
  absent: true
  says: "the implementation has no validator setter"
  for:
  - what
  - upgradeable
- id: "real"
  call: "0xa461d0360830599d3b68e4b6fe3d5b3b694ff54c"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000e3aa3ff2e7ed2dce714f7c2ae1aaa18ee21e9b5b0000000c83379777adc119c5f6d3cbe5404f6497bd4e1578a118626fd1cdaa9f107dc9eb83379777adc119c5f6d3cbe5404f6497bd4e1578a118626fd1cdaa9f107dc9ebad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fb5b6d48932e6fb56767af97a8809689cd6b7c976016e7b54f52252bd543dec38085c3071baee27b692256b0dcce5b7c7bd7dda96b87b0a54d495c7fae038752392e58769b32a1beaf1ea27375a44095a0d1fb664ce2dd358e7fcbfb78c26a193440eb01ebfc9ed27500cd4dfc979272d1f0913cc9f66540d7e8005811109e1cf2d887c22bd8750d34016ac3c66b5ff102dacdd73f6b014e710b51e8022af9a1968ffd70157e48063fc33c97a050f7f640233bf646cc98d9524c6b92bcf3ab56f839867cc5f7f196b93bae1e27e6320742445d290f2263827498b54fec539f756afcefad4e508c098b9a7e1d8feb19955fb02ba9675585078710969d3440f5054e0f9dc3e7fe016e050eff260334f18a5d4fe391d82092319f5964f2e2eb7c1c3a5f8b13a49e282f609c317a833fb8d976d11517c571d1221a265d25af778ecf8923490c6ceeb450aecdc82e28293031d10c7d73bf85e57bf041a97360aa2c5d99cc1df82d9c4b87413eae2ef048f94b4d3554cea73d92b0f7af96e0271c691e2bb5c67add7c6caf302256adedf7ab114da0acfe870d449a3a489f781d659e8beccda7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981fe1d3b5c807b281e4683cc6d6315cf95b9ade8641defcb32372f1c126e398ef7a5a2dce0a8a7f68bb74560f8f71837c2c2ebbcbf7fffb42ae1896f13f7c7479a0b46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a90000000d68363fb277f5d663d3b56b450bf5c8d20bfae841cb787b3dc226a72c2ddcd89053e1447324fa231c3de0be8bb778d7e53f803b19d8c178756489c2dea3231d7f1c81ca5cbe276a7559e5ba7bf500b2771786cfa54c812187b31baecacb54312bd26e5b23d6a541a589e7337da73fe27b7afa9ddf3f1f69eb7aa8d43a2601f22fa31b", "0x030000000c00001a3a000000000000000000000000250ba4e73a365cefdd170a2b1ff9fc03097d64f300000001000000000000000000000000250ba4e73a365cefdd170a2b1ff9fc03097d64f300000000000000000000000000000000000000000000000000000000000000018b1a1d9c2b109e527c9134b25b1a1833b16b6594f92daa9f6d9b7a6024bce9d000000000000000000000000043f5399d87730bdedfec202c9be1e02bc98b6be8000000000000000000000000000000000000000000000000000000000001b198"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xa461d0360830599d3b68e4b6fe3d5b3b694ff54c"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000e3aa3ff2e7ed2dce714f7c2ae1aaa18ee21e9b5b0000000c83379777adc119c5f6d3cbe5404f6497bd4e1578a118626fd1cdaa9f107dc9eb83379777adc119c5f6d3cbe5404f6497bd4e1578a118626fd1cdaa9f107dc9ebad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fb5b6d48932e6fb56767af97a8809689cd6b7c976016e7b54f52252bd543dec38085c3071baee27b692256b0dcce5b7c7bd7dda96b87b0a54d495c7fae038752392e58769b32a1beaf1ea27375a44095a0d1fb664ce2dd358e7fcbfb78c26a193440eb01ebfc9ed27500cd4dfc979272d1f0913cc9f66540d7e8005811109e1cf2d887c22bd8750d34016ac3c66b5ff102dacdd73f6b014e710b51e8022af9a1968ffd70157e48063fc33c97a050f7f640233bf646cc98d9524c6b92bcf3ab56f839867cc5f7f196b93bae1e27e6320742445d290f2263827498b54fec539f756afcefad4e508c098b9a7e1d8feb19955fb02ba9675585078710969d3440f5054e0f9dc3e7fe016e050eff260334f18a5d4fe391d82092319f5964f2e2eb7c1c3a5f8b13a49e282f609c317a833fb8d976d11517c571d1221a265d25af778ecf8923490c6ceeb450aecdc82e28293031d10c7d73bf85e57bf041a97360aa2c5d99cc1df82d9c4b87413eae2ef048f94b4d3554cea73d92b0f7af96e0271c691e2bb5c67add7c6caf302256adedf7ab114da0acfe870d449a3a489f781d659e8beccda7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981fe1d3b5c807b281e4683cc6d6315cf95b9ade8641defcb32372f1c126e398ef7a5a2dce0a8a7f68bb74560f8f71837c2c2ebbcbf7fffb42ae1896f13f7c7479a0b46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a90000000d68363fb277f5d663d3b56b450bf5c8d20bfae841cb787b3dc226a72c2ddcd89053e1447324fa231c3ce0be8bb778d7e53f803b19d8c178756489c2dea3231d7f1c81ca5cbe276a7559e5ba7bf500b2771786cfa54c812187b31baecacb54312bd26e5b23d6a541a589e7337da73fe27b7afa9ddf3f1f69eb7aa8d43a2601f22fa31b", "0x030000000c00001a3a000000000000000000000000250ba4e73a365cefdd170a2b1ff9fc03097d64f300000001000000000000000000000000250ba4e73a365cefdd170a2b1ff9fc03097d64f300000000000000000000000000000000000000000000000000000000000000018b1a1d9c2b109e527c9134b25b1a1833b16b6594f92daa9f6d9b7a6024bce9d000000000000000000000000043f5399d87730bdedfec202c9be1e02bc98b6be8000000000000000000000000000000000000000000000000000000000001b198"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x56e1cb3ee1306441be09342a610ad2864ce66597c71418cc4aecaa88b42da516"
  to: "0xbc9de608366cb445db704894ecd15e6f1581ab67"
  ok: true
  says: "the transaction that delivered the message succeeded"
  for:
  - evidence-2
- id: "validator-1"
  code: "0x24e9121965a747ed340e67dd70fe4b69f994450b"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x291de48b40f88dd8f8377e456b9e4f2366fa2e3a"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0xed42dd3fdc5a8e255eaf6fd9e92b6fa81de50f8a"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "change"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 returns nothing for an account with real code unless that code vouches; an EIP-7702 delegation still recovers"
  for:
  - what
  - justification
- id: route-scan
  ref: https://github.com/skylenet/pq-chain-analysis/blob/8ce174bbdb7ee78ae7527d79de1295b720f4abfa/routes-4983.json
  says: the recipients of this module's verified messages in blocks 26,046,000-26,696,000 and which of their ISM trees name
    it at block 26,690,000
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "skylenet:T-01a2a5c3-1cb5-7452-89e3-032accb68578, Ergo"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 3 validators and threshold 2 are fixed in the module's code, a delivered message passes and a one-digit change is refused; no route names it at the block, so it is dormant."
  claims: "4fd1bc4427daf7f4d529b4d89792cf010f669665a2849cbf6a07da59ac72062e"
- who: "skylenet:T-01a2bf2f-ba7a-7623-b421-fb62aaa2f91f, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks on the node back every claim: the clone fixes 2-of-3 validators in its own code, verify recovers ECDSA signatures with no 1271 path, and the route's live owner can switch its module."
  claims: "59c905e2173644630c9de87d4fe3c23faec25275bdd928241c92ec8c51bb7af0"
---

## What happens

This Hyperlane module passes messages from chain 6714 only when two of its three fixed validators sign. One contract holding or paying out users' tokens relies on it. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0xa461d0360830599d3b68e4b6fe3d5b3b694ff54c#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x56e1cb3ee1306441be09342a610ad2864ce66597c71418cc4aecaa88b42da516) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0x250ba4e73a365cefdd170a2b1ff9fc03097d64f3#code) accepts no message from chain 6714 that this module's validators have not signed; a live owner can point the check at another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x4e4d198ffccefd3d3173697a4a6bb89a9f58a31b (unverified; read from bytecode and calls) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by merkle root: it recovers two signatures with ecrecover, all remaining gas forwarded, and refuses with "!threshold" when one matches no listed validator. An empty answer from ecrecover is refused as an invalid signature. Who sends: verify is a view that any contract or account can call; a relayer delivers the messages; the recipient is who loses. The message re-run here came from domain 6714 for recipient 0x250ba4e73a365cefdd170a2b1ff9fc03097d64f3. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 1 reaches this module. One of them holds or pays out tokens and can't pass a message once these validators are gone. It can change its module (by a setting of the owner's). Rated HIGH by most of them (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- eth_getCode at block 26,690,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- Sourcify and Routescan for 0xa461d0360830599d3b68e4b6fe3d5b3b694ff54c: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,689,492.

- Route check: one route, 0x250ba4e7, reaches it at the block (`route-switch`, `routes-list`).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: no route that used it in the window names it at the block; dormant, confirmed.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: the route check called it dormant; a route reaches it, so the line was corrected (#6034).
