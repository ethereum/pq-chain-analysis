---
id: contract-24f47422-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if three of five fixed validators take real code"
status: candidate
severity: HIGH
justification: "If three of five validators take real code, users' transfers are stuck unless their live governance switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x24f474222fa2324797a6e6208dc1bf89ef659078"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x24f474222fa2324797a6e6208dc1bf89ef659078#code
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
action: "Switch both contracts that rely on this module to one with other validators before they move to real code."
evidence_level: source
checks:
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x24f474222fa2324797a6e6208dc1bf89ef659078']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/a1fcd51bcb1eaa72a80526e87ab157d94b43aac9/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor-threshold
  call: '0x881e543f2737f42807fa25e9cd99b6d01214359c'
  fn: getThreshold()(uint256)
  is: '2'
  at: 26700000
  says: "the account that can make this change is a Safe that acts on 2 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0x881e543f2737f42807fa25e9cd99b6d01214359c'
  fn: getOwners()(address[])
  is: ["0x8b9cf32ea5d7770d70792e2fbdd0a4ac8c8ff2cd", "0x590be6dc8dc35a3f161eb75296b05dbff65d08c3", "0xcfd8c146db8936ba558536cd2950f62c960da514"]
  at: 26700000
  says: "the Safe has 3 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x1858567043772159e15272c347772b0a5eca7e57"
  data: "0xde523cf3"
  is: "0x00000000000000000000000024f474222fa2324797a6e6208dc1bf89ef659078"
  at: 26700000
  says: "the contract names its own module"
  for: [evidence-3, what, justification]
- id: route-switch
  call: "0x1858567043772159e15272c347772b0a5eca7e57"
  data: "0x2e779beb00000000000000000000000024f474222fa2324797a6e6208dc1bf89ef659078"
  from: "0x881e543f2737f42807fa25e9cd99b6d01214359c"
  is: "0x"
  at: 26700000
  says: "the holder of the governance role can name a module for the bridge in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x1858567043772159e15272c347772b0a5eca7e57"
  data: "0x2e779beb00000000000000000000000024f474222fa2324797a6e6208dc1bf89ef659078"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-2
  call: "0xb562c02e69011b35da88afadfb7daaf44b552cb9"
  data: "0x2e779beb00000000000000000000000024f474222fa2324797a6e6208dc1bf89ef659078"
  from: "0x881e543f2737f42807fa25e9cd99b6d01214359c"
  is: "0x"
  at: 26700000
  says: "the same account can do so for the other token route"
  for: [evidence-3, what, justification, action, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: "vt"
  call: "0x24f474222fa2324797a6e6208dc1bf89ef659078"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x5eec03a1ef90123eebdec7112c0fd69b049d444c", "0x72c14c0635e165408d24e2e0196cb96a3d35c265", "0xa02a090298108e292c6beba775d2a9c8950130d3", "0xa3bbfe8e63df4af5854152c0530950fe27d5f9f3", "0xaff196ab627f6415b2710b9505307727bdeac9d1"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x24f474222fa2324797a6e6208dc1bf89ef659078"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x24f474222fa2324797a6e6208dc1bf89ef659078"
  has: "0000000000000000000000005eec03a1ef90123eebdec7112c0fd69b049d444c00000000000000000000000072c14c0635e165408d24e2e0196cb96a3d35c265000000000000000000000000a02a090298108e292c6beba775d2a9c8950130d3000000000000000000000000a3bbfe8e63df4af5854152c0530950fe27d5f9f3000000000000000000000000aff196ab627f6415b2710b9505307727bdeac9d1"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x24f474222fa2324797a6e6208dc1bf89ef659078"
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
  call: "0x24f474222fa2324797a6e6208dc1bf89ef659078"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x726f757465725f706f73745f646973706174636800000003000000000000000019f9caf675bba3f9ff7d05cf746e00854cb81a682e2fc88e3e71b80cf502de780000053b4d930cdaa903b78bb29fe8bafb1d5dad0cffb267227ff013e99b368e4ea4619a18c454a611618dee241569834e97aa6b5146a2a338ee46ccda3d86804fb54bd01b6c85a437b11677a95b459505f651af01d26aa06d7519c300d524964a275816cd5938a4c8757e8a5607f23cbdbc7b7b20669af86c58f02df4880c4b005274ebf61c4e7698b0c63ab8b6c72daf618da39328e6febed5a2baeacaacdb41955c44603456d46afbe4d203a417e241cd46ee22afae52455a660345f54c41164d6c3ab7be1c", "0x030000029d0001587c726f757465725f617070000000000000000000000000000a000000000000000100000001000000000000000000000000b562c02e69011b35da88afadfb7daaf44b552cb9000000000000000000000000bffce0fd6494916e2bf50e4ac9191a2f7b3252dc000000000000000000000000000000000000000000000036c06d49d7f8c70000"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x24f474222fa2324797a6e6208dc1bf89ef659078"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x726f757465725f706f73745f646973706174636800000003000000000000000019f9caf675bba3f9ff7d05cf746e00854cb81a682e2fc88e3e71b80cf502de780000053b4d930cdaa903b78bb29fe8bafb1d5dad0cffb267227ff013e99b368e4ea4619a18c454a611618dee251569834e97aa6b5146a2a338ee46ccda3d86804fb54bd01b6c85a437b11677a95b459505f651af01d26aa06d7519c300d524964a275816cd5938a4c8757e8a5607f23cbdbc7b7b20669af86c58f02df4880c4b005274ebf61c4e7698b0c63ab8b6c72daf618da39328e6febed5a2baeacaacdb41955c44603456d46afbe4d203a417e241cd46ee22afae52455a660345f54c41164d6c3ab7be1c", "0x030000029d0001587c726f757465725f617070000000000000000000000000000a000000000000000100000001000000000000000000000000b562c02e69011b35da88afadfb7daaf44b552cb9000000000000000000000000bffce0fd6494916e2bf50e4ac9191a2f7b3252dc000000000000000000000000000000000000000000000036c06d49d7f8c70000"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x5fe590f826fbcc89a60a0c0d7613d8e7eb390a5f067f4adc1ff9e78a18329694"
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
  code: "0x5eec03a1ef90123eebdec7112c0fd69b049d444c"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x72c14c0635e165408d24e2e0196cb96a3d35c265"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0xa02a090298108e292c6beba775d2a9c8950130d3"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0xa3bbfe8e63df4af5854152c0530950fe27d5f9f3"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "validator-5"
  code: "0xaff196ab627f6415b2710b9505307727bdeac9d1"
  is: "empty"
  says: "validator 5 has no code at the block"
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
  claims: "0a4abe95fdd1bc0cadb28397d566b2dfd52ac251f9cf3a85e363a90d0c34e9fd"
---

## What happens

This Hyperlane module passes messages from other chains only when three of its five fixed validators sign. Two token bridges rely on it alone. If three take real code, tokens sent through them are stuck, and users can't make one vouch. Only their live governance can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x24f474222fa2324797a6e6208dc1bf89ef659078#code) returns five validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x5fe590f826fbcc89a60a0c0d7613d8e7eb390a5f067f4adc1ff9e78a18329694) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A bridge that relies on it](https://etherscan.io/address/0x1858567043772159e15272c347772b0a5eca7e57#code) accepts no message that this module's validators have not signed; its governance can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 88188 for recipient 0xb562c02e69011b35da88afadfb7daaf44b552cb9. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 2 reach this module. Both are token bridges that can't pass a message once these validators are gone, counted by design, empty or not: BridgeAdapter 0x18585670, which releases tokens from a vault, and AtosCollateral 0xb562c02e. The holder of their governance role, 0x881e543f, can name another module for each in one call (setIsm). So both can be switched only by an account whom users can't make act: HIGH (the census on #6011 and #6118). The module holds no ETH and was never sent a token.

### Checks

- Sourcify and Routescan for 0x24f474222fa2324797a6e6208dc1bf89ef659078: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,504,604.
- Routes at block 26,690,000: 0xb562c02e69011b35da88afadfb7daaf44b552cb9 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by who can switch the contracts that rely on it (the census on #6118), and moved to triage/ as a candidate, without its old reviews.
- 2026-12-28: origin-chain count dropped: no check read it (#6034).
