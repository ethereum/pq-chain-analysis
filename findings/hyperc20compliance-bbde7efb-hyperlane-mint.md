---
id: hyperc20compliance-bbde7efb-hyperlane-mint
format: 2
title: "Forged Hyperlane messages mint CENT without backing"
status: confirmed
severity: MEDIUM
justification: "Forged validator keys mint CENT at will; the owner can switch the module, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xbbde7efb7a1ab3ed9122a14b33dc5c07d982367e"
  name: "HypERC20Compliance"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbbde7efb7a1ab3ed9122a14b33dc5c07d982367e#code
  proxy_of: "0x60ee022965229409421bddd61a2a94d555fac909"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x0d90a9ede570349adcd359653e547a8eec340630"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Switch to a security module that checks post-quantum signatures, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0x60ee022965229409421bddd61a2a94d555fac909"
  file: "contracts/token/HypERC20.sol"
  line: 82
  has: "_mint(_recipient, _amount);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "router-rule"
  source: "0x60ee022965229409421bddd61a2a94d555fac909"
  file: "contracts/client/Router.sol"
  line: 102
  has: "require(_router == _sender, \"Enrolled router does not match sender\");"
  says: "a message must come from the router enrolled for its chain"
  for: [notes]
- id: "router"
  call: "0xbbde7efb7a1ab3ed9122a14b33dc5c07d982367e"
  fn: "routers(uint32)(bytes32)"
  args: [56]
  is: "0x0000000000000000000000001e9a8531548aed9b7fb83e80ef66422d182998c3"
  says: "a router is enrolled for BNB Chain"
  for: [what, notes]
- id: "mailbox"
  call: "0xbbde7efb7a1ab3ed9122a14b33dc5c07d982367e"
  fn: "mailbox()(address)"
  is: "0xc005dc82818d67af737725bd4bf75435d065d239"
  says: "Hyperlane's Mailbox delivers its messages"
  for: [notes]
- id: "ism"
  call: "0xbbde7efb7a1ab3ed9122a14b33dc5c07d982367e"
  fn: "interchainSecurityModule()(address)"
  is: "0xb94e8e80cf43429fb0857037c4d6de6f3be77458"
  says: "the module that decides whether a message counts"
  for: [what, evidence-2]
- id: "ism-modules"
  call: "0xb94e8e80cf43429fb0857037c4d6de6f3be77458"
  fn: "modulesAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xfcb5e07cb29ea6840ef01852113bfba6b556bbda", "0xf9fc8804062c3b0ab37fb99646c6bed1c19fa0c8"], 2]
  says: "it needs two of these two modules"
  for: [evidence-2, notes]
- id: "validators"
  call: "0xfcb5e07cb29ea6840ef01852113bfba6b556bbda"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x3af684f021e283fcdace9097180ed85bcf49064b", "0x4df6ab97d7757069a03684cf09f5d1f2e5857278", "0x51e4a13dd12c94fec9ca72203f08db158de57c79"], 2]
  says: "the signing module needs two of three validators"
  for: [what, evidence-2, justification]
- id: "validators-ecdsa"
  source: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  line: 87
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "each validator signature is recovered with ECDSA"
  for: [what, evidence-2]
- id: "module-f9fc8804"
  call: "0xf9fc8804062c3b0ab37fb99646c6bed1c19fa0c8"
  fn: "moduleType()(uint8)"
  is: 6
  says: "the other module is of the type that checks no signature"
  for: [notes]
- id: "owner"
  call: "0xbbde7efb7a1ab3ed9122a14b33dc5c07d982367e"
  fn: "owner()(address)"
  is: "0x64f6c20eaeaf8418f73e1d399d8b86b9ea26e6f2"
  says: "its owner"
  for: [justification, action, notes]
- id: "owner-safe"
  call: "0x64f6c20eaeaf8418f73e1d399d8b86b9ea26e6f2"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "a Safe that needs three signatures"
  for: [notes]
- id: "switch"
  call: "0xbbde7efb7a1ab3ed9122a14b33dc5c07d982367e"
  data: "0x0e72cc06000000000000000000000000b94e8e80cf43429fb0857037c4d6de6f3be77458"
  from: "0x64f6c20eaeaf8418f73e1d399d8b86b9ea26e6f2"
  is: "0x"
  says: "the owner can set another module"
  for: [justification, action]
- id: "switch-other"
  call: "0xbbde7efb7a1ab3ed9122a14b33dc5c07d982367e"
  data: "0x0e72cc06000000000000000000000000b94e8e80cf43429fb0857037c4d6de6f3be77458"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000204f776e61626c653a2063616c6c6572206973206e6f7420746865206f776e6572"
  says: "anyone else is refused"
  for: [notes]
- id: "supply"
  call: "0xbbde7efb7a1ab3ed9122a14b33dc5c07d982367e"
  fn: "totalSupply()(uint256)"
  is: 143745587305573981799682876
  says: "the supply here is 143,745,587 CENT"
  for: [evidence-3, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2a8158f7bb7187721799b53b0232a0fcca85bd3d/hyperlane-minters/run-1.txt"
  says: "the run on a fork: minted with test keys in the validators' place, refused one signature short"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2a8158f7bb7187721799b53b0232a0fcca85bd3d/hyperlane-minters/HyperlaneMinters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: router-incentiv
  call: "0xbbde7efb7a1ab3ed9122a14b33dc5c07d982367e"
  fn: "routers(uint32)(bytes32)"
  args: [24101]
  is: "0x00000000000000000000000023958cba555ac52c9495df9b121ff73003e39dbb"
  says: "the router on Incentiv, which takes CENT sent home"
  for: [what, notes]
- id: blacklist
  selector: "0xf9fc8804062c3b0ab37fb99646c6bed1c19fa0c8"
  fn: "blacklist(bytes32[])"
  says: "the other module has a list of refused message ids"
  for: [notes]
- id: blacklist-owner
  call: "0xf9fc8804062c3b0ab37fb99646c6bed1c19fa0c8"
  fn: "owner()(address)"
  is: "0x64f6c20eaeaf8418f73e1d399d8b86b9ea26e6f2"
  says: "the same Safe keeps that list"
  for: [notes]
- id: proxy-admin-owner
  call: "0x0d90a9ede570349adcd359653e547a8eec340630"
  fn: "owner()(address)"
  is: "0x64f6c20eaeaf8418f73e1d399d8b86b9ea26e6f2"
  says: "the same Safe can upgrade the token"
  for: [action, notes]
- id: home
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/05a609d482d4cddd69e1b0a92a2290fe8f55e49e/minter-homes-7458/README.md"
  says: "the contract on Incentiv holds 105 million CENT and pays all of it out on a genuine message from here"
  for: [what, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CENT: two of three validators on both routes, run mints the supply again; a 3-of-8 Safe can switch the module; Incentiv's contract pays out the 105M it locks"
  claims: "0f85e42169a572873018ed2ad3280c2b62deca13cafcf9be3cedf713c51a6f30"
related: []
---

## What happens

This token is the Hyperlane bridge of CENT: it mints CENT when a message from BNB Chain says so. The message counts once two of three validators sign it with ECDSA keys. A quantum attacker who recovers two keys mints CENT at will. Sent home to Incentiv, they release the 105 million locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x60ee022965229409421bddd61a2a94d555fac909#code) mints whatever amount a delivered transfer states.
- [Its security module](https://etherscan.io/address/0xb94e8e80cf43429fb0857037c4d6de6f3be77458#readContract) needs [two of three validators](https://etherscan.io/address/0xfcb5e07cb29ea6840ef01852113bfba6b556bbda#readContract) to sign, each recovered with ECDSA.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2a8158f7bb7187721799b53b0232a0fcca85bd3d/hyperlane-minters/run-1.txt), test keys in the validators' place mint 143,745,587 CENT, the whole supply here again; one signature short, the message is refused.

## Reviewer notes

### Mechanism

Hyperlane's Mailbox 0xc005dc82 delivers a message once the recipient's module verifies it. CENT's module 0xb94e8e80 is an aggregation that needs two of two modules: a merkle-root multisig 0xfcb5e07c whose two-of-three validators are fixed in its code, and 0xf9fc8804 (type 6), which checks no signature: it only refuses message ids that its owner, the same Safe, has listed. The token then checks that the sender is the router enrolled for the chain (Router.sol line 102) and mints at HypERC20.sol line 82. A router is enrolled for BNB Chain and for Incentiv (domain 24101).

Who can change it: the owner, a Safe that needs three of eight signatures, can set another module (setInterchainSecurityModule).

Rating: that is one setting, but no module checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 2,882 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x60ee022965229409421bddd61a2a94d555fac909
- EIP-1967 admin slot at block 26,740,000: 0x0d90a9ede570349adcd359653e547a8eec340630
- Sourcify for 0xbbde7efb7a1ab3ed9122a14b33dc5c07d982367e: verified, name TransparentUpgradeableProxy
- Sourcify for 0x60ee022965229409421bddd61a2a94d555fac909: verified, name HypERC20Compliance
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- The run writes test-key addresses over the validators' addresses in the multisig module's code: that stands in for an attacker who derived their keys. One signature short is refused.
- Not run: the route from Incentiv (domain 24101), which the same module and the same validators guard (router-incentiv), and the owner's blocklist.
- Where forged CENT can go: its home contract on Incentiv locks 105,058,041 CENT and pays them out to whoever sends CENT home, with no further key (home, run on 2 January 2027). At market price that is about $82,000, which no feed here checks.
- Two validator keys are the shortest way in: the Safe that can switch the module or upgrade the token needs three.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who read every route, the shorter way in and where forged tokens can go (#7458).
