---
id: contract-1b3f6ec6-fixed-signer
format: 2
title: "Hyperlane module refuses messages if two of four fixed validators take real code"
status: confirmed
severity: INFORMATIONAL
justification: "Its four validators are fixed in its code; if two take real code, none passes; recipients can't make them vouch."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x1b3f6ec6bb96e3f00c62de373bd72e4b40a1430c"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1b3f6ec6bb96e3f00c62de373bd72e4b40a1430c#code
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
impact: liveness
unfixed: third-party
action: "Move the routes that use this module to a new one before its validators' accounts take real code."
evidence_level: source
checks:
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [notes]
- id: "vt"
  call: "0x1b3f6ec6bb96e3f00c62de373bd72e4b40a1430c"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x21e93a81920b73c0e98aed8e6b058dae409e4909", "0x761980c3debdc8ddb69a2713cf5126d4db900f0f", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xa6c998f0db2b56d7a63faf30a9b677c8b9b6faab"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x1b3f6ec6bb96e3f00c62de373bd72e4b40a1430c"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x1b3f6ec6bb96e3f00c62de373bd72e4b40a1430c"
  has: "00000000000000000000000021e93a81920b73c0e98aed8e6b058dae409e4909000000000000000000000000761980c3debdc8ddb69a2713cf5126d4db900f0f000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000a6c998f0db2b56d7a63faf30a9b677c8b9b6faab"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x1b3f6ec6bb96e3f00c62de373bd72e4b40a1430c"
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
  - evidence-3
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
  call: "0x1b3f6ec6bb96e3f00c62de373bd72e4b40a1430c"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x726f757465725f706f73745f6469737061746368000000030000000000000000d9cdda403d47f0fc85c86cd1a8af8448b849c637de53131b0197d6cc9640660d0000119c9bdbaba26b23f15ab20d5ad7efe65630dde72fb015a5bfe8de68b0512b799b0f666a2ce914a6e027983bf768335f5b06cc7a94dd92b4bf6b928c70df3f9ce6db1bac090a8c06ba546f23930210189e26fd6b6ca968fa793a09b9ceaabd2579a1df1594e8c252ee1490ad057156191c0571277905ad9cb00e309540a7eade1f55d21cec933f174faf2ec7dc8efbb1fed8f578891d6103d48375ea6034f920d1a8b6a219d9dcf70680697e9d366de1741d05a1f1700806264594c5083e3c0af88f35dd1c", "0x030000119c43454c45726f757465725f6170700000000000000000000000000001000000000000000000000001000000000000000000000000b8fb4e8512c8272e8986058d0318c8cefcb21aa700000000000000000000000028b2e681484f85ce3d74632556a7d8538ee7079c0000000000000000000000000000000000000000000000000000000001ab3f00"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x1b3f6ec6bb96e3f00c62de373bd72e4b40a1430c"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x726f757465725f706f73745f6469737061746368000000030000000000000000d9cdda403d47f0fc85c86cd1a8af8448b849c637de53131b0197d6cc9640660d0000119c9bdbaba26b23f15ab20d5ad7efe65630dde72fb015a5bfe8de68b0512b799b0f666a2ce914a6e027993bf768335f5b06cc7a94dd92b4bf6b928c70df3f9ce6db1bac090a8c06ba546f23930210189e26fd6b6ca968fa793a09b9ceaabd2579a1df1594e8c252ee1490ad057156191c0571277905ad9cb00e309540a7eade1f55d21cec933f174faf2ec7dc8efbb1fed8f578891d6103d48375ea6034f920d1a8b6a219d9dcf70680697e9d366de1741d05a1f1700806264594c5083e3c0af88f35dd1c", "0x030000119c43454c45726f757465725f6170700000000000000000000000000001000000000000000000000001000000000000000000000000b8fb4e8512c8272e8986058d0318c8cefcb21aa700000000000000000000000028b2e681484f85ce3d74632556a7d8538ee7079c0000000000000000000000000000000000000000000000000000000001ab3f00"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x1d8f7a9d9d002dc100251dd1c36ec01dfdc8062940db257674cec51bf829a568"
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
  code: "0x21e93a81920b73c0e98aed8e6b058dae409e4909"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x761980c3debdc8ddb69a2713cf5126d4db900f0f"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0xa6c998f0db2b56d7a63faf30a9b677c8b9b6faab"
  is: "empty"
  says: "validator 4 has no code at the block"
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
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at the block: the validators and threshold are fixed in the module's code, the re-run message passes and an altered signature is refused; the routes that used it no longer name it, so it is dormant, not removed."
  claims: "6014981b769f7531cc117fc20a419bab08b778654beb22226a757266c568c83b"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Name and code now match the tool. The named search found no reader: the module is absent from routes.tsv (95092dd); its one past recipient 0xb8fb4e85 now uses the Mailbox default (ISM 0). Checks ok."
  claims: "e329c7022c87b31a2e245457ca6bfc8456537d99dab19fab0a655d066f8258a1"
---

## What happens

This Hyperlane module passes a message only with signatures from three of its four validators, fixed in its code. Once two of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x1b3f6ec6bb96e3f00c62de373bd72e4b40a1430c#code) returns four validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x1d8f7a9d9d002dc100251dd1c36ec01dfdc8062940db257674cec51bf829a568) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 1128614981 for recipient 0xb8fb4e8512c8272e8986058d0318c8cefcb21aa7. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. Searched, none found: no contract reaches this module, so no user's tokens depend on it and the card stays INFORMATIONAL (the census on #6070).

### Checks

- eth_getCode at block 26,690,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x1b3f6ec6bb96e3f00c62de373bd72e4b40a1430c: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,269,762; the routes that used it no longer name it at the block.
- Ruled out: a live route at block 26,690,000. XATU's calls in blocks 26,046,000–26,690,000 show only 0xb8fb4e8512c8272e8986058d0318c8cefcb21aa7 as recipients, the last in block 26,269,762; at the block no route's ISM reaches this module. Dormant, not removed.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; its claims hold.
- 2026-12-28: #6071: the contracts that rely on it were searched, and what each is was read; none is a token route that relies on it alone.
