---
id: contract-1227e98d-fixed-signer
format: 2
title: "Coins sent from Solana are lost if this module's one validator takes real code"
status: candidate
severity: CRITICAL
justification: "If its validator takes real code, coins sent from Solana never arrive, and nobody can take the module out of the bridge."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x1227e98d6b51ebae3a725e51acf416227966db76"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1227e98d6b51ebae3a725e51acf416227966db76#code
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
impact: funds-loss
unfixed: third-party
action: "Before the validator moves to real code, stop sends from Solana through Hyperlane and deliver every message already sent."
evidence_level: source
checks:
- id: path-route-ism
  call: "0x0dc0deb0c095b871acaf108b454177e5cf65ebf5"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf5"
  at: 26700000
  says: "the adapter is its own module and picks one for each chain"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0x0dc0deb0c095b871acaf108b454177e5cf65ebf5"
  fn: "ismOf(uint32)(address)"
  args: [1399811149]
  is: "0x5f89a0dc38a657f821890d92606be6c8eddac838"
  at: 26700000
  says: "for a message from Solana the adapter asks 0x5f89a0dc"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x5f89a0dc38a657f821890d92606be6c8eddac838"
  fn: "modulesAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x1227e98d6b51ebae3a725e51acf416227966db76", "0xb6f86563ffb3eafe60421f503c7e60766d960374"], 2]
  at: 26700000
  says: "0x5f89a0dc wants both of its modules, this one among them"
  for: [evidence-3, what, justification]
- id: kept
  call: "0x0dc0deb0c095b871acaf108b454177e5cf65ebf5"
  fn: "ourIsmOf(uint32)(address)"
  args: [1399811149]
  is: "0x1227e98d6b51ebae3a725e51acf416227966db76"
  at: 26700000
  says: "this module is the one the adapter keeps for Solana"
  for: [evidence-3, what, justification, action, notes]
- id: replace-keeps
  source: "0x0dc0deb0c095b871acaf108b454177e5cf65ebf5"
  file: "src/v4/bridge/transports/HyperlaneAdapterV4.sol"
  lines: [210, 217]
  has: "_checkIsm(ism, ours, side, sideThreshold);"
  says: "the owner's only way to replace a module passes this check, with the kept module as `ours`"
  for: [evidence-3, what, justification, action, notes]
- id: replace-keeps-2
  source: "0x0dc0deb0c095b871acaf108b454177e5cf65ebf5"
  file: "src/v4/bridge/transports/HyperlaneAdapterV4.sol"
  line: 156
  has: "if (!found || ours == address(0)) revert IsmWithoutOurs(ism);"
  says: "the check refuses any choice without the kept module"
  for: [evidence-3, what, justification, action, notes]
- id: set-once
  call: "0x0dc0deb0c095b871acaf108b454177e5cf65ebf5"
  data: "0x996d5eaa00000000000000000000000000000000000000000000000000000000536f6c4d0000000000000000000000001227e98d6b51ebae3a725e51acf416227966db76000000000000000000000000c2fcc75652dd57744059299e269fb2b69382770100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb791cb08878255968e2abc99b7cf0eaa22bd7fc6"
  reverts_with: "0x7db5b1dc"
  at: 26700000
  says: "the owner cannot set the chain a second time (IsmExists)"
  for: [evidence-3, what, justification, action, notes]
- id: adapter-fixed
  source: "0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880"
  file: "src/v4/bridge/PangeaBridgeV4.sol"
  line: 118
  has: "if (adapterOf[tid] != address(0)) revert AdapterExists(tid);"
  says: "the bridge refuses to replace an adapter"
  for: [evidence-3, what, justification, action, notes]
- id: bridge-of
  call: "0x0dc0deb0c095b871acaf108b454177e5cf65ebf5"
  fn: "bridge()(address)"
  is: "0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880"
  at: 26700000
  says: "the adapter serves this bridge"
  for: [what, notes]
- id: by-tid
  source: "0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880"
  file: "src/v4/bridge/PangeaBridgeV4.sol"
  lines: [307, 308]
  has: "if (msg.sender != adapterOf[tid] || msg.sender == address(0)) revert NotAdapter();"
  says: "a message sent through Hyperlane can only arrive through this adapter"
  for: [what, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: "vt"
  call: "0x1227e98d6b51ebae3a725e51acf416227966db76"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xc2fcc75652dd57744059299e269fb2b693827701"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x1227e98d6b51ebae3a725e51acf416227966db76"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x1227e98d6b51ebae3a725e51acf416227966db76"
  has: "000000000000000000000000c2fcc75652dd57744059299e269fb2b693827701"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x1227e98d6b51ebae3a725e51acf416227966db76"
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
  call: "0x1227e98d6b51ebae3a725e51acf416227966db76"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0xc236500cf10c409df566b1415b99679c9285072bf856fe311b3cc1bb946279a5f4f5b8599b216113b2c480f7ebee693d15139b83636e0c98f30516bd21dcce5300066b82b12020156f8094f3941217517050c2e1bcbcf2a28472a854554291ea7d97dd0e591c754398c5fd2004afd4da16217a97a7872ffe647acd27573bbdbffc4e80371c", "0x0300066b82536f6c4d6ca54a420aa4ac3dd46527d59555bffd01fc6a5b24c7c559c5892e58d8120f1a000000010000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf505020200536f6c4d000000018f47f8858aaf2e8e07362dc0f6940e4aa1bb32c0df7a013904eae6275bee459300000000000000000000000000000000000000000000000000000000000000009ef866f5ccdac8e627fec52e5a5a448bcec380462188192124572e47a21370530000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004779b505cf22dbf31f9f9f4d2da6be299875b684c7c54bbb0dda207be4ad2fca4a216eb53e6505da8a6a69c2fada1a9eeb131ace000000000000000100"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x1227e98d6b51ebae3a725e51acf416227966db76"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0xc236500cf10c409df566b1415b99679c9285072bf856fe311b3cc1bb946279a5f4f5b8599b216113b2c480f7ebee693d15139b83636e0c98f30516bd21dcce5300066b82b12020156f8094f3941217517050c2e1bcbcf2a28472a854554291ea7d97dd0e591c754398c5fd2005afd4da16217a97a7872ffe647acd27573bbdbffc4e80371c", "0x0300066b82536f6c4d6ca54a420aa4ac3dd46527d59555bffd01fc6a5b24c7c559c5892e58d8120f1a000000010000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf505020200536f6c4d000000018f47f8858aaf2e8e07362dc0f6940e4aa1bb32c0df7a013904eae6275bee459300000000000000000000000000000000000000000000000000000000000000009ef866f5ccdac8e627fec52e5a5a448bcec380462188192124572e47a21370530000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004779b505cf22dbf31f9f9f4d2da6be299875b684c7c54bbb0dda207be4ad2fca4a216eb53e6505da8a6a69c2fada1a9eeb131ace000000000000000100"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xaae5c1ce17aafd1edad79164f6cbcd8f9db6d7eb7bfb0b4ab8ace13f02a60730"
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
  code: "0xc2fcc75652dd57744059299e269fb2b693827701"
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
  claims: "8f191b82d2258f38c77159354f80c7b7951389056a750c47e0d4c5df842e407d"
---

## What happens

This Hyperlane module passes messages from Solana only when its one fixed validator signs. Pangea's bridge needs it for every one. If it takes real code, coins already sent from Solana never arrive, and users can't make it vouch. The bridge's owner can change other validators, not this one.

## Evidence

- [The module](https://etherscan.io/address/0x1227e98d6b51ebae3a725e51acf416227966db76#code) returns one validator and a threshold of one, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xaae5c1ce17aafd1edad79164f6cbcd8f9db6d7eb7bfb0b4ab8ace13f02a60730) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The bridge's Hyperlane adapter](https://etherscan.io/address/0x0dc0deb0c095b871acaf108b454177e5cf65ebf5#code) keeps this module for Solana in every choice its owner can make; the bridge refuses another adapter.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers one signature with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 1399811149 for recipient 0x0dc0deb0c095b871acaf108b454177e5cf65ebf5. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 1 contract reaches this module, by design a token route: HyperlaneAdapterV4 0x0dc0deb0, the Hyperlane side of the Pangea bridge 0x52a4b40f. For Solana it asks 0x5f89a0dc, which wants both this module and 0xb6f86563. Its owner can replace 0xb6f86563's part, but replaceIsm refuses any choice without this module; setIsm works once per chain; and the bridge's setTransport refuses to replace an adapter. The bridge could add another transport for later sends, which doesn't deliver a message sent through Hyperlane. The coins of Pangea's older bridge name an adapter with this module too, but accept nothing from Solana. Nobody can switch its one reader: CRITICAL (the census on #6070 and #6118).

### Checks

- owner() and admin() at block 26,690,000: no answer
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,694,609.
- Routes at block 26,690,000: 0x0dc0deb0c095b871acaf108b454177e5cf65ebf5 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to CRITICAL by who can switch the contracts that rely on it (the census on #6118), and moved to triage/ as a candidate, without its old reviews.
