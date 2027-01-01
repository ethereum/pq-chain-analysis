---
id: contract-0df58804-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if this module's one validator takes real code"
status: confirmed
severity: HIGH
justification: "If its one validator takes real code, users' transfers are stuck unless the route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x0df5880423c564c0a6e8a7d997acf318609f5b45"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0df5880423c564c0a6e8a7d997acf318609f5b45#code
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
action: "Switch every contract that relies on this module to one with other validators before its validator moves to real code."
evidence_level: source
checks:
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x0df5880423c564c0a6e8a7d997acf318609f5b45']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor
  code: '0x8c72f38b21ea9add46b445842d8690812d6edd49'
  is: empty
  at: 26700000
  says: "the account that can make this change is a plain key"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0xeb43e60a52a8cbe8757a38750c7fabb91fdd1d9e"
  data: "0xde523cf3"
  is: "0x000000000000000000000000230d699a56c18d50191020aaed2a54f34934f75a"
  at: 26700000
  says: "the route names its own module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0x230d699a56c18d50191020aaed2a54f34934f75a"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001001a2f9d010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000eb43e60a52a8cbe8757a38750c7fabb91fdd1d9e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000df5880423c564c0a6e8a7d997acf318609f5b450000000000000000000000007878e63f8e2a9634c75d824e61b7b431301ad06e"
  at: 26700000
  says: "0x230d699a wants two of its two modules, 0x0df58804 among them"
  for: [evidence-3, what, justification]
- id: money-holds-eb43e6-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xeb43e60a52a8cbe8757a38750c7fabb91fdd1d9e"]
  is: "4022000000000004"
  at: 26700000
  says: "the route 0xeb43e60a holds 0.0040 ETH"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0xeb43e60a52a8cbe8757a38750c7fabb91fdd1d9e"
  data: "0x0e72cc060000000000000000000000000df5880423c564c0a6e8a7d997acf318609f5b45"
  from: "0x8c72f38b21ea9add46b445842d8690812d6edd49"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xeb43e60a52a8cbe8757a38750c7fabb91fdd1d9e"
  data: "0x0e72cc060000000000000000000000000df5880423c564c0a6e8a7d997acf318609f5b45"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x0df5880423c564c0a6e8a7d997acf318609f5b45"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xbde649f8f1479df8e1a323d2d9eaf7e4834071b4"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x0df5880423c564c0a6e8a7d997acf318609f5b45"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x0df5880423c564c0a6e8a7d997acf318609f5b45"
  has: "000000000000000000000000bde649f8f1479df8e1a323d2d9eaf7e4834071b4"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x0df5880423c564c0a6e8a7d997acf318609f5b45"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - what
  - evidence-1
  - admin
  - upgradeable
- id: "args"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/StaticMultisigIsm.sol"
  line: 25
  has: "return abi.decode(MetaProxy.metadata(), (address[], uint8));"
  says: "validators and threshold are read from the module's own code"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "recover"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - what
  - notes
  - justification
- id: "zero"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  lines: [152, 153]
  has: "if (signer == address(0)) {"
  says: "an empty answer from ecrecover is an invalid signature"
  for:
  - what
  - justification
- id: "real"
  call: "0x0df5880423c564c0a6e8a7d997acf318609f5b45"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000d8a9291d8868768c4c3ce49e26105bddf6e990d1dec1dea4f9815e892acefc4a1295fed81835af695555b2c08cf210db4b99bb330000000133afe8e6a50916282ffee95b4001707f677d7fa559ee912616721313b5168b0f5b1eb41136ce73f209a840492a0739bd63e69331cb6c7e75519b932b927bdc1f1c", "0x0300000001001a2f9d000000000000000000000000459a32b604d5640529153f49e098038ebfd4eb7b00000001000000000000000000000000eb43e60a52a8cbe8757a38750c7fabb91fdd1d9e0000000000000000000000008c72f38b21ea9add46b445842d8690812d6edd4900000000000000000000000000000000000000000000000002ff4ed8c14c9ffc"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x0df5880423c564c0a6e8a7d997acf318609f5b45"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000d8a9291d8868768c4c3ce49e26105bddf6e990d1dec1dea4f9815e892acefc4a1295fed81835af695555b2c08cf210db4b99bb330000000133afe8e6a50916282ffee95b4001707f677d7fa559ee912616721313b5168b0f5b1eb41136ce73f208a840492a0739bd63e69331cb6c7e75519b932b927bdc1f1c", "0x0300000001001a2f9d000000000000000000000000459a32b604d5640529153f49e098038ebfd4eb7b00000001000000000000000000000000eb43e60a52a8cbe8757a38750c7fabb91fdd1d9e0000000000000000000000008c72f38b21ea9add46b445842d8690812d6edd4900000000000000000000000000000000000000000000000002ff4ed8c14c9ffc"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x4792f9887e0cb3576ed9daf02c3d0162440698fc1c9259d0291d0c04e635b419"
  to: "0xc005dc82818d67af737725bd4bf75435d065d239"
  ok: true
  says: "the transaction that delivered the message succeeded"
  for:
  - evidence-2
- id: "anyone-delivers"
  source: "0x7b4d881c122a5e61adcffb56a2e3ce9927d53455"
  file: "Mailbox.sol"
  lines: [13115, 13119]
  has: "function process(bytes calldata _metadata, bytes calldata _message)"
  says: "any account can deliver a message through the Mailbox; no validator sends it"
  for:
  - what
  - justification
- id: "validator-1"
  code: "0xbde649f8f1479df8e1a323d2d9eaf7e4834071b4"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "change"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 returns nothing for an account with real code unless that code vouches; an EIP-7702 delegation still recovers"
  for:
  - what
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "skylenet:T-01a2a5c3-139a-74a1-97d4-4b4f0916af8e, Ergo"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at the block: the validators and threshold are fixed in the module's code, the re-run message passes and an altered signature is refused, and the third-party reading follows; no other finding covers it."
  claims: "4b5167394b1f80aa60c4d7f1df75dbbd2b616acf3134e865535938e07876bb0a"
- who: "skylenet:T-01a2bf91-a1bd-751a-b94e-e060b4bf555c, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 29 folder 04 on #6034 (comment 8171952011), for claims a1c26aeee859; the census (CPerezz:census-01a28342) ran the node part. The reader: One validator, threshold one; no owner or setter; the route requires it, and the owner can switch"
  claims: "e61791f3906240f6befd3493fb1daf9d24a042b2b1cfbd71b56f63b76d6e9d99"
---

## What happens

This Hyperlane module passes messages from chain 1716125 only when its one fixed validator signs. One token route relies on it alone. If it takes real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x0df5880423c564c0a6e8a7d997acf318609f5b45#code) returns one validator and a threshold of one, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x4792f9887e0cb3576ed9daf02c3d0162440698fc1c9259d0291d0c04e635b419) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0xeb43e60a52a8cbe8757a38750c7fabb91fdd1d9e#code) accepts no message from chain 1716125 that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers one signature with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 1716125 for recipient 0xeb43e60a52a8cbe8757a38750c7fabb91fdd1d9e. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 1 reaches this module. 1 is a token route that can't pass a message once these validators are gone, counted by design, empty or not. It can get another module: 1 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x0df5880423c564c0a6e8a7d997acf318609f5b45: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,271,968.
- Routes at block 26,690,000: 0xeb43e60a52a8cbe8757a38750c7fabb91fdd1d9e name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
