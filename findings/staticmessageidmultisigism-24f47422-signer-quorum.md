---
id: staticmessageidmultisigism-24f47422-signer-quorum
format: 2
title: "Hyperlane module for chain 88188 trusts three of five ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys pass any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x24f474222fa2324797a6e6208dc1bf89ef659078"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x24f474222fa2324797a6e6208dc1bf89ef659078#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 0
  whose:
  basis: "escrow"
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the routes to a module that checks post-quantum validator signatures."
evidence_level: source
checks:
- id: "vt"
  call: "0x24f474222fa2324797a6e6208dc1bf89ef659078"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x5eec03a1ef90123eebdec7112c0fd69b049d444c", "0x72c14c0635e165408d24e2e0196cb96a3d35c265", "0xa02a090298108e292c6beba775d2a9c8950130d3", "0xa3bbfe8e63df4af5854152c0530950fe27d5f9f3", "0xaff196ab627f6415b2710b9505307727bdeac9d1"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x24f474222fa2324797a6e6208dc1bf89ef659078"
  has: "0000000000000000000000005eec03a1ef90123eebdec7112c0fd69b049d444c00000000000000000000000072c14c0635e165408d24e2e0196cb96a3d35c265000000000000000000000000a02a090298108e292c6beba775d2a9c8950130d3000000000000000000000000a3bbfe8e63df4af5854152c0530950fe27d5f9f3000000000000000000000000aff196ab627f6415b2710b9505307727bdeac9d1"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - evidence-1
  - what
- id: "real"
  call: "0x24f474222fa2324797a6e6208dc1bf89ef659078"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x726f757465725f706f73745f646973706174636800000003000000000000000019f9caf675bba3f9ff7d05cf746e00854cb81a682e2fc88e3e71b80cf502de780000053b4d930cdaa903b78bb29fe8bafb1d5dad0cffb267227ff013e99b368e4ea4619a18c454a611618dee241569834e97aa6b5146a2a338ee46ccda3d86804fb54bd01b6c85a437b11677a95b459505f651af01d26aa06d7519c300d524964a275816cd5938a4c8757e8a5607f23cbdbc7b7b20669af86c58f02df4880c4b005274ebf61c4e7698b0c63ab8b6c72daf618da39328e6febed5a2baeacaacdb41955c44603456d46afbe4d203a417e241cd46ee22afae52455a660345f54c41164d6c3ab7be1c", "0x030000029d0001587c726f757465725f617070000000000000000000000000000a000000000000000100000001000000000000000000000000b562c02e69011b35da88afadfb7daaf44b552cb9000000000000000000000000bffce0fd6494916e2bf50e4ac9191a2f7b3252dc000000000000000000000000000000000000000000000036c06d49d7f8c70000"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - evidence-3
- id: "altered"
  call: "0x24f474222fa2324797a6e6208dc1bf89ef659078"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x726f757465725f706f73745f646973706174636800000003000000000000000019f9caf675bba3f9ff7d05cf746e00854cb81a682e2fc88e3e71b80cf502de780000053b4d930cdaa903b78bb29fe8bafb1d5dad0cffb267227ff013e99b368e4ea4619a18c454a611618dee251569834e97aa6b5146a2a338ee46ccda3d86804fb54bd01b6c85a437b11677a95b459505f651af01d26aa06d7519c300d524964a275816cd5938a4c8757e8a5607f23cbdbc7b7b20669af86c58f02df4880c4b005274ebf61c4e7698b0c63ab8b6c72daf618da39328e6febed5a2baeacaacdb41955c44603456d46afbe4d203a417e241cd46ee22afae52455a660345f54c41164d6c3ab7be1c", "0x030000029d0001587c726f757465725f617070000000000000000000000000000a000000000000000100000001000000000000000000000000b562c02e69011b35da88afadfb7daaf44b552cb9000000000000000000000000bffce0fd6494916e2bf50e4ac9191a2f7b3252dc000000000000000000000000000000000000000000000036c06d49d7f8c70000"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - evidence-3
- id: "delivery"
  tx: "0x5fe590f826fbcc89a60a0c0d7613d8e7eb390a5f067f4adc1ff9e78a18329694"
  to: "0xc005dc82818d67af737725bd4bf75435d065d239"
  ok: true
  says: "the transaction that delivered the message succeeded"
  for:
  - evidence-3
- id: "clone"
  bytecode: "0x24f474222fa2324797a6e6208dc1bf89ef659078"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x24f474222fa2324797a6e6208dc1bf89ef659078"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xb562c02e69011b35da88afadfb7daaf44b552cb9"
  data: "0xde523cf3"
  is: "0x00000000000000000000000024f474222fa2324797a6e6208dc1bf89ef659078"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "can-change"
  call: "0xb562c02e69011b35da88afadfb7daaf44b552cb9"
  data: "0x91d1485471840dc4906352362b0cdaf79870196c8e42acafade72d5d5a6d59291253ceb1000000000000000000000000881e543f2737f42807fa25e9cd99b6d01214359c"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a Safe that needs two signatures holds the role that sets the module"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0xb562c02e69011b35da88afadfb7daaf44b552cb9"
  data: "0x2e779beb00000000000000000000000024f474222fa2324797a6e6208dc1bf89ef659078"
  from: "0x881e543f2737f42807fa25e9cd99b6d01214359c"
  is: "0x"
  says: "the owner of the route 0xb562c02e names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xb562c02e69011b35da88afadfb7daaf44b552cb9"
  data: "0x2e779beb00000000000000000000000024f474222fa2324797a6e6208dc1bf89ef659078"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: safe-threshold
  call: '0x881e543f2737f42807fa25e9cd99b6d01214359c'
  fn: getThreshold()(uint256)
  is: '2'
  says: the role holder is a Safe that needs two signatures
  for:
  - justification
  - notes
- id: safe-version
  call: '0x881e543f2737f42807fa25e9cd99b6d01214359c'
  fn: VERSION()(string)
  is: 1.5.0
  says: the role holder is a Safe 1.5.0
  for:
  - notes
- id: guard-paused
  call: '0xc87e6253201e540ed9bc6cd3d06a9a9984bfe852'
  fn: isPaused()(bool)
  is: true
  says: the route's emergency guard is paused at the block
  for:
  - notes
- id: guard-role
  call: '0xc87e6253201e540ed9bc6cd3d06a9a9984bfe852'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041', '0x881e543f2737f42807fa25e9cd99b6d01214359c']
  is: true
  says: the same Safe holds the guard's role and can unpause the route
  for:
  - notes
- id: route-handle
  source: '0xb94a7328efb4ee125036822df08a53d87be32445'
  file: src/bridge/AtosCollateral.sol
  lines:
  - 260
  - 264
  has: function handle(uint32 origin, bytes32 sender, bytes calldata message)
  says: the route takes a message through its handle function, only when not paused
  for:
  - what
  - evidence-2
- id: route-router
  source: '0xb94a7328efb4ee125036822df08a53d87be32445'
  file: src/bridge/AtosCollateral.sol
  line: 266
  has: if (msg.sender != address(mailbox)) revert NotMailbox(msg.sender);
  says: the route accepts a message only from its Mailbox
  for:
  - what
  - evidence-2
- id: route-sender
  source: '0xb94a7328efb4ee125036822df08a53d87be32445'
  file: src/bridge/AtosCollateral.sol
  line: 268
  has: if (sender != atoshiAssetApp) revert WrongSender(sender, atoshiAssetApp);
  says: the route accepts a message only from its enrolled Atoshi sender
  for:
  - what
- id: route-collateral
  source: '0xb94a7328efb4ee125036822df08a53d87be32445'
  file: src/bridge/AtosCollateral.sol
  line: 288
  has: if (amount > lockedAmount) revert InsufficientCollateral(amount, lockedAmount);
  says: the route releases only up to the collateral it recorded as locked
  for:
  - what
- id: route-pay
  source: '0xb94a7328efb4ee125036822df08a53d87be32445'
  file: src/bridge/AtosCollateral.sol
  line: 291
  has: IERC20(wrappedToken).safeTransfer(recipient, amount);
  says: a delivered message pays the recipient from the route's balance
  for:
  - what
  - evidence-2
- id: mailbox-process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  line: 13150
  has: ism.verify(_metadata, _message),
  says: the Mailbox delivers a message only after the recipient's module verifies it
  for:
  - what
  - evidence-2
- id: holds-route-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xb562c02e69011b35da88afadfb7daaf44b552cb9']
  is: '0'
  says: the route holds no ETH
  for:
  - what
- id: holds-atos
  call: '0x4d0528598f916fd1d8dc80e5f54a8feedcfd4b18'
  fn: balanceOf(address)(uint256)
  args: ['0xb562c02e69011b35da88afadfb7daaf44b552cb9']
  is: '0'
  says: the route holds no ATOS
  for:
  - what
- id: no-rate-limit
  call: '0xb562c02e69011b35da88afadfb7daaf44b552cb9'
  data: '0xab99095d0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the route has no rate-limit function, so no daily limit applies
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aab2-699a-75af-ad88-03f4a2f1762d, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 3 of 5 validators in code, the route path resolves to it, and one owner can switch every route to another module with one call (step 3, LOW)."
  claims: "82c9eea44c4fb811b80d4dfd0056d14889ff6e56e78b75a5b368c28281588cb9"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x881e543f, controls (setIsm on 0xb562c02e)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "b462bdd40211a8c929edc1b86b2e5bd0efd10a757f50bbf92c31e8277365ea14"
related:
- contract-24f47422-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from chain 88188 is genuine: three of its five validators must have signed it with ECDSA. One contract trusts it. A quantum attacker who derives three keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x24f474222fa2324797a6e6208dc1bf89ef659078#code) names its five validators and the threshold of three in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0xb562c02e69011b35da88afadfb7daaf44b552cb9) accepts messages from chain 88188 through this module.
- [A delivered message](https://etherscan.io/tx/0x5fe590f826fbcc89a60a0c0d7613d8e7eb390a5f067f4adc1ff9e78a18329694) passes its check at the block; with one digit of a signature changed, it is refused.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, through a module of its own. They hold no priced token. No second module can pass the same messages, so the threshold that counts for the route is three. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x881e543f, controls (setIsm on 0xb562c02e). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x24f474222fa2324797a6e6208dc1bf89ef659078: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
