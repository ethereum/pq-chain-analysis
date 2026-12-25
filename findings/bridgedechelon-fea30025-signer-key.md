---
id: bridgedechelon-fea30025-signer-key
format: 2
title: "Bridged Echelon mints on one fixed validator's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key mints without limit; the owner can end the mints by adding a validator nobody controls."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xfea300256736dc102f63552303a5b0995b15f79e"
  name: "BridgedEchelon"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfea300256736dc102f63552303a5b0995b15f79e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x301b6ae371273708aeefdf8f5778c09ca4b95c1e"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Stop the signed mints by adding a validator nobody controls, and move holders to a new token."
evidence_level: source
checks:
- id: "validator-array"
  storage: "0xfea300256736dc102f63552303a5b0995b15f79e"
  slot: 4
  is: 1
  says: "the validators array holds one validator"
  for: [evidence-3, notes]
- id: "validator-0"
  call: "0xfea300256736dc102f63552303a5b0995b15f79e"
  fn: "validators(uint256)(address)"
  args: [0]
  is: "0x9eb60da03460c434466a8b8a33876e8661934676"
  says: "validators[0] is 0x9eb60dA03460C434466A8b8A33876e8661934676"
  for: [evidence-3, what, notes]
- id: "validator-1"
  call: "0xfea300256736dc102f63552303a5b0995b15f79e"
  fn: "validators(uint256)(address)"
  args: [1]
  reverts: true
  says: "there is no second validator"
  for: [evidence-3, notes]
- id: "owner"
  call: "0xfea300256736dc102f63552303a5b0995b15f79e"
  fn: "owner()(address)"
  is: "0x301b6ae371273708aeefdf8f5778c09ca4b95c1e"
  says: "the owner is 0x301b6aE371273708aEEFdF8F5778c09Ca4b95C1e"
  for: [evidence-3, notes]
- id: "ecrecover"
  source: "0xfea300256736dc102f63552303a5b0995b15f79e"
  file: "BridgedEchelon.sol"
  line: 155
  has: "addresses[i] = ecrecover(_hash, v, r, s);"
  says: "recoverAddresses recovers each signature with ecrecover"
  for: [evidence-1, what, justification, action, notes]
- id: "recover-loop"
  source: "0xfea300256736dc102f63552303a5b0995b15f79e"
  file: "BridgedEchelon.sol"
  lines: [140, 157]
  has: "for (uint i = 0; i < count; i++)"
  says: "recoverAddresses returns one recovered address per 65-byte signature"
  for: [evidence-1, notes]
- id: "verify-length"
  source: "0xfea300256736dc102f63552303a5b0995b15f79e"
  file: "BridgedEchelon.sol"
  line: 540
  has: "require(recovered.length == validators.length, \"Invalid number of signatures\");"
  says: "verifyValidators requires one recovered address per stored validator"
  for: [evidence-1, notes]
- id: "verify-match"
  source: "0xfea300256736dc102f63552303a5b0995b15f79e"
  file: "BridgedEchelon.sol"
  lines: [539, 547]
  has: "if(validators[i] != recovered[i]) {"
  says: "verifyValidators requires each recovered address to equal the stored validator in order"
  for: [evidence-1, what, justification, action, notes]
- id: "exit-public"
  source: "0xfea300256736dc102f63552303a5b0995b15f79e"
  file: "BridgedEchelon.sol"
  line: 524
  has: "function exit(bytes32 _txnHash, address _foreignContract, uint256 _amount, bytes _signatures) public {"
  says: "exit is public and takes the signatures from its caller"
  for: [evidence-2, what, notes]
- id: "exit-verify"
  source: "0xfea300256736dc102f63552303a5b0995b15f79e"
  file: "BridgedEchelon.sol"
  line: 528
  has: "require(verifyValidators(recovered), \"Validator verification failed.\");"
  says: "exit reverts unless verifyValidators passes"
  for: [evidence-1, what, notes]
- id: "exit-mint"
  source: "0xfea300256736dc102f63552303a5b0995b15f79e"
  file: "BridgedEchelon.sol"
  lines: [524, 533]
  has: "mint(msg.sender, _amount);"
  says: "exit mints the amount to the caller and never calls the validator"
  for: [evidence-2, what, notes]
- id: "entrance-caller"
  source: "0xfea300256736dc102f63552303a5b0995b15f79e"
  file: "BridgedEchelon.sol"
  line: 571
  has: "return keccak256(abi.encode( bytes4(0x8177cf3c), msg.sender, txnHash, _contractAddress, _amount));"
  says: "the signed hash includes msg.sender, binding the signature to the caller"
  for: [what, notes]
- id: "add-push"
  source: "0xfea300256736dc102f63552303a5b0995b15f79e"
  file: "BridgedEchelon.sol"
  lines: [511, 513]
  has: "validators.push(_validator);"
  says: "addValidator only appends to the validators array"
  for: [evidence-2, what, notes]
- id: "no-remove"
  selector: "0xfea300256736dc102f63552303a5b0995b15f79e"
  fn: "removeValidator(address)"
  absent: true
  says: "the contract has no removeValidator function"
  for: [evidence-2, what, notes]
- id: "no-set"
  selector: "0xfea300256736dc102f63552303a5b0995b15f79e"
  fn: "setValidator(address)"
  absent: true
  says: "the contract has no setValidator function"
  for: [evidence-2, what, notes]
- id: "no-update"
  selector: "0xfea300256736dc102f63552303a5b0995b15f79e"
  fn: "updateValidator(address,address)"
  absent: true
  says: "the contract has no updateValidator function"
  for: [evidence-2, what, notes]
- id: "no-setlist"
  selector: "0xfea300256736dc102f63552303a5b0995b15f79e"
  fn: "setValidators(address[])"
  absent: true
  says: "the contract has no setValidators function"
  for: [evidence-2, what, notes]
- id: "no-upgrade"
  selector: "0xfea300256736dc102f63552303a5b0995b15f79e"
  fn: "upgradeTo(address)"
  absent: true
  says: "the contract has no upgradeTo function"
  for: [evidence-2, what, notes]
- id: "no-upgrade2"
  selector: "0xfea300256736dc102f63552303a5b0995b15f79e"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the contract has no upgradeToAndCall function"
  for: [evidence-2, what, notes]
- id: "entrance-a"
  call: "0xfea300256736dc102f63552303a5b0995b15f79e"
  fn: "entranceHash(bytes32,address,uint256)(bytes32)"
  args: ["0x1111111111111111111111111111111111111111111111111111111111111111", "0x272e810ad0861919f8d5f35f31e92f35dcc7563c", 1000000000000000000]
  from: "0x2c7536e3605d9c16a7a3d7b1898e529396a65c23"
  is: "0xbbd43cf9c28249261efbea21115aca742b4bceb832ecc698e46d5f4a05b15968"
  says: "entranceHash for the test caller is 0xbbd43cf9..."
  for: [what, notes]
- id: "entrance-b"
  call: "0xfea300256736dc102f63552303a5b0995b15f79e"
  fn: "entranceHash(bytes32,address,uint256)(bytes32)"
  args: ["0x1111111111111111111111111111111111111111111111111111111111111111", "0x272e810ad0861919f8d5f35f31e92f35dcc7563c", 1000000000000000000]
  from: "0x00000000000000000000000000000000000000aa"
  is: "0x0e1f2fc41a54f2251bf318ade8b303271c2156c91a3fb47e382ff5d12cdd2e5d"
  says: "entranceHash for another caller differs, so the hash names the caller"
  for: [what, notes]
- id: "exit-junk"
  call: "0xfea300256736dc102f63552303a5b0995b15f79e"
  fn: "exit(bytes32,address,uint256,bytes)()"
  args: ["0x1111111111111111111111111111111111111111111111111111111111111111", "0x272e810ad0861919f8d5f35f31e92f35dcc7563c", 1000000000000000000, "0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b"]
  from: "0x2c7536e3605d9c16a7a3d7b1898e529396a65c23"
  reverts_with: "Validator verification failed"
  says: "a junk signature reverts Validator verification failed"
  for: [what, notes]
- id: "exit-wrong-caller"
  call: "0xfea300256736dc102f63552303a5b0995b15f79e"
  fn: "exit(bytes32,address,uint256,bytes)()"
  args: ["0x1111111111111111111111111111111111111111111111111111111111111111", "0x272e810ad0861919f8d5f35f31e92f35dcc7563c", 1000000000000000000, "0x26bee85cd58c34e76f1454516b644aca79c018a4de247f374907544be35a79e077f111a00847e2028a2155a3ca018081cbec7224d9767963c95d328478052df01c"]
  from: "0x00000000000000000000000000000000000000aa"
  override: {"0xfea300256736dc102f63552303a5b0995b15f79e": {"stateDiff": {"0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd19b": "0x0000000000000000000000002c7536e3605d9c16a7a3d7b1898e529396a65c23"}}}
  reverts_with: "Validator verification failed"
  says: "a signature for one caller reverts from another, even with validators[0] set to it"
  for: [what, notes]
- id: "exit-good"
  call: "0xfea300256736dc102f63552303a5b0995b15f79e"
  fn: "exit(bytes32,address,uint256,bytes)()"
  args: ["0x1111111111111111111111111111111111111111111111111111111111111111", "0x272e810ad0861919f8d5f35f31e92f35dcc7563c", 1000000000000000000, "0x26bee85cd58c34e76f1454516b644aca79c018a4de247f374907544be35a79e077f111a00847e2028a2155a3ca018081cbec7224d9767963c95d328478052df01c"]
  from: "0x2c7536e3605d9c16a7a3d7b1898e529396a65c23"
  override: {"0xfea300256736dc102f63552303a5b0995b15f79e": {"stateDiff": {"0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd19b": "0x0000000000000000000000002c7536e3605d9c16a7a3d7b1898e529396a65c23"}}}
  is: "0x"
  says: "with validators[0] set to the test key, its signature lets exit succeed"
  for: [what, notes]
- id: "symbol"
  call: "0xfea300256736dc102f63552303a5b0995b15f79e"
  fn: "symbol()(string)"
  is: "bECH"
  says: "the token's symbol is bECH"
  for: [what, notes]
- id: "close"
  call: "0xfea300256736dc102f63552303a5b0995b15f79e"
  data: "0x4d238c8e000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x301b6ae371273708aeefdf8f5778c09ca4b95c1e"
  is: "0x"
  says: "the owner can add a validator nobody controls"
  for: [evidence-3, justification, action, notes]
- id: "close-other"
  call: "0xfea300256736dc102f63552303a5b0995b15f79e"
  data: "0x4d238c8e000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-3, justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: bridged Echelon mints on one fixed validator's forgeable signature."
  claims: "f94a406c9f3205c4d61a44b314a2151a675a0d3966a88d53c9f81d2dc0c38908"
related:
- bridgedechelon-fea30025-fixed-signer
---

## What happens

This token mints to anyone who shows an ECDSA signature of its one stored validator naming them. No function replaces the validator. A quantum attacker who derives that key can mint any amount and dilute every holder.

## Evidence

- The [verified source](https://etherscan.io/address/0xfea300256736dc102f63552303a5b0995b15f79e#code) recovers each signature with ecrecover and requires the stored validators, in order and in full.
- [exit](https://etherscan.io/address/0xfea300256736dc102f63552303a5b0995b15f79e#code) mints to the caller on that signature; [addValidator](https://etherscan.io/address/0xfea300256736dc102f63552303a5b0995b15f79e#code) only appends, and nothing removes a validator.
- The [owner](https://etherscan.io/address/0x301b6ae371273708aeefdf8f5778c09ca4b95c1e) can add a validator, which every later mint then needs too.

## Reviewer notes

### Mechanism

exit (BridgedEchelon 524-533) hashes the caller, the transaction hash, foreignContract and the amount, recovers one address per signature with ecrecover (155) and requires them to equal the validators array in order and in full (539-547); then it mints. addValidator (511-513), the owner's, only appends, and each added validator is one more signature needed. No proxy. The signed path is live: validators[0] is set and exit takes its signature from any account; the owner can only append validators. Rated MEDIUM (exposure rubric, step 3): a new token; until then the owner can close the mint by one call.

### Checks

- eth_getCode at block 26,700,000: 6,174 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x301b6ae371273708aeefdf8f5778c09ca4b95c1e
- Sourcify for 0xfea300256736dc102f63552303a5b0995b15f79e: verified, name BridgedEchelon
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a cap on the mint: exit mints the signed amount.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
