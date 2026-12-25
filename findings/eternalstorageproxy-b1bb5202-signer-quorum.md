---
id: eternalstorageproxy-b1bb5202-signer-quorum
format: 2
title: "Bridge releases locked RAMP on two forgeable validator signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged keys release the RAMP; the upgradeability owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xb1bb52029e91454941706e9020ae6f0525664d34"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: https://routescan.io/address/0x8f9e9cc963fb9f1c080f349371ef265b37cbe9f8#code
  proxy_of: "0x8f9e9cc963fb9f1c080f349371ef265b37cbe9f8"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd29c294290b9746264f0eadf5d4d3e360e918b60"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum validator signatures."
evidence_level: source
checks:
- id: "same1"
  bytecode: "0x8f9e9cc963fb9f1c080f349371ef265b37cbe9f8"
  has: "0x60806040526004361061019d5763ffffffff60e060020a60003504166301e4f53a81146101a25780631dcea427146101c857806321d800ec146101f9578063232a2c1d146102255780632bd0bb0514610269578063392e53cd146102935780633dd95d1b146102a85780633e6968b6146102c05780633f0a"
  says: "the implementation's runtime code starts with these bytes"
  for: [evidence-1, what]
- id: "same1t"
  bytecode: "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e"
  has: "0x60806040526004361061019d5763ffffffff60e060020a60003504166301e4f53a81146101a25780631dcea427146101c857806321d800ec146101f9578063232a2c1d146102255780632bd0bb0514610269578063392e53cd146102935780633dd95d1b146102a85780633e6968b6146102c05780633f0a"
  says: "the verified ForeignBridgeErcToErc at 0x13bb76fe starts with the same bytes"
  for: [evidence-1, what]
- id: "same2"
  bytecode: "0x8f9e9cc963fb9f1c080f349371ef265b37cbe9f8"
  has: "0x1781528251606093600093909290918491828a5af1600051935083925080801561019d575050600083511115612acf57811515612acf57600080fd5b505050505050565b604051602180612ae7833901905600608060405260405160208060218339810160405251600160a060020a038116ff00"
  says: "the implementation's code ends, before its metadata, with these bytes"
  for: [evidence-1, what]
- id: "same2t"
  bytecode: "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e"
  has: "0x1781528251606093600093909290918491828a5af1600051935083925080801561019d575050600083511115612acf57811515612acf57600080fd5b505050505050565b604051602180612ae7833901905600608060405260405160208060218339810160405251600160a060020a038116ff00"
  says: "the verified twin 0x13bb76fe ends with the same bytes"
  for: [evidence-1, what]
- id: "sel"
  selector: "0x8f9e9cc963fb9f1c080f349371ef265b37cbe9f8"
  fn: "executeSignatures(uint8[],bytes32[],bytes32[],bytes)"
  says: "the implementation has the signed withdrawal function"
  for: [what]
- id: "exec"
  source: "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e"
  file: "ForeignBridgeErcToErc.sol"
  line: 753
  has: "Message.hasEnoughValidSignatures(message, vs, rs, ss, validatorContract(), false);"
  says: "executeSignatures checks the validators' signatures before paying"
  for: [evidence-1, what]
- id: "ecdsa"
  source: "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e"
  file: "ForeignBridgeErcToErc.sol"
  line: 222
  has: "address recoveredAddress = ecrecover(hash, _vs[i], _rs[i], _ss[i]);"
  says: "each signature is recovered with ecrecover"
  for: [evidence-1, what, justification, action]
- id: "isval"
  source: "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e"
  file: "ForeignBridgeErcToErc.sol"
  line: 223
  has: "require(_validatorContract.isValidator(recoveredAddress));"
  says: "the recovered address must be a listed validator"
  for: [evidence-1, what, justification, action]
- id: "release"
  source: "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e"
  file: "ForeignBridgeErcToErc.sol"
  line: 842
  has: "return erc20token().transfer(_recipient, amount);"
  says: "a relayed withdrawal transfers the bridged token to the recipient"
  for: [what]
- id: "vc"
  call: "0xb1bb52029e91454941706e9020ae6f0525664d34"
  fn: "validatorContract()(address)"
  is: "0xccc7b38640c8424df23e99bd08849ffc51f744ed"
  says: "the bridge trusts the validator contract 0xccc7b386"
  for: [what]
- id: "token"
  call: "0xb1bb52029e91454941706e9020ae6f0525664d34"
  fn: "erc20token()(address)"
  is: "0x33d0568941c0c64ff7e0fb4fba0b11bd37deed9f"
  says: "the bridged token is RAMP"
  for: [what, whose]
- id: "req"
  call: "0xccc7b38640c8424df23e99bd08849ffc51f744ed"
  fn: "requiredSignatures()(uint256)"
  is: "2"
  says: "two validator signatures are required"
  for: [what]
- id: "list"
  call: "0xccc7b38640c8424df23e99bd08849ffc51f744ed"
  fn: "validatorList()(address[])"
  is: ["0x9492f913e5886b2fe9558604b6a7747d1d4a16bc", "0x0d42355dc04dd0afdc7c5c96b467493936596968"]
  says: "the validator contract lists two validators"
  for: [what]
- id: "add"
  source: "0x08aa27d9530699a40327a1257be7ad15dc43888e"
  file: "BridgeValidators.sol"
  lines: [356, 359]
  has: "function addValidator(address _validator) external onlyOwner {"
  says: "the owner can add a validator"
  for: [evidence-2, what]
- id: "remove"
  source: "0x08aa27d9530699a40327a1257be7ad15dc43888e"
  file: "BridgeValidators.sol"
  lines: [361, 364]
  has: "function removeValidator(address _validator) external onlyOwner {"
  says: "the owner can remove a validator"
  for: [evidence-2, what]
- id: "onlyowner"
  source: "0x08aa27d9530699a40327a1257be7ad15dc43888e"
  file: "BridgeValidators.sol"
  line: 52
  has: "require(msg.sender == owner());"
  says: "onlyOwner admits only the owner"
  for: [evidence-2]
- id: "vowner"
  call: "0xccc7b38640c8424df23e99bd08849ffc51f744ed"
  fn: "owner()(address)"
  is: "0xc37bb852641072ff9884d2d917a1bca54bf8d45e"
  says: "the validator contract's owner is 0xc37bb852"
  for: [evidence-2, what]
- id: "val-add-ok"
  call: "0xccc7b38640c8424df23e99bd08849ffc51f744ed"
  fn: "addValidator(address)()"
  args: ["0x000000000000000000000000000000000000dead"]
  from: "0xc37bb852641072ff9884d2d917a1bca54bf8d45e"
  is: ""
  says: "the validator contract's owner can add a validator"
  for: [evidence-2, notes]
- id: "val-add-stranger"
  call: "0xccc7b38640c8424df23e99bd08849ffc51f744ed"
  fn: "addValidator(address)()"
  args: ["0x000000000000000000000000000000000000dead"]
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "a different account cannot add a validator"
  for: [evidence-2, notes]
- id: "do-upgrade"
  call: "0xb1bb52029e91454941706e9020ae6f0525664d34"
  data: "0x3ad06d1600000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0x8a63fe8fc68c6dee1201d85637b188c9f096a14f"
  is: "0x"
  says: "an upgrade passes when 0x8a63…a14f calls it"
  for: [evidence-3, justification, action, notes, upgradeable]
- id: "do-upgrade-other"
  call: "0xb1bb52029e91454941706e9020ae6f0525664d34"
  data: "0x3ad06d1600000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-3, justification, action, notes, upgradeable]
- id: "slot8"
  storage: "0xb1bb52029e91454941706e9020ae6f0525664d34"
  slot: "0x8"
  is: "0x0000000000000000000000008f9e9cc963fb9f1c080f349371ef265b37cbe9f8"
  says: "the proxy keeps its implementation, 0x8f9e9cc9, in storage slot 8"
  for: [proxy_of]
- id: "upowner"
  call: "0xb1bb52029e91454941706e9020ae6f0525664d34"
  fn: "upgradeabilityOwner()(address)"
  is: "0x8a63fe8fc68c6dee1201d85637b188c9f096a14f"
  says: "the proxy's upgradeability owner is 0x8a63fe8f"
  for: [upgradeable, evidence-3, justification]
- id: "noclaim"
  source: "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e"
  file: "ForeignBridgeErcToErc.sol"
  line: 831
  has: "require(_token != address(erc20token()));"
  says: "claimTokens cannot take the bridged token"
  for: [whose]
- id: "deposit"
  source: "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e"
  file: "ForeignBridgeErcToErc.sol"
  line: 882
  has: "erc20token().transferFrom(_sender, address(this), _amount);"
  says: "users deposit the bridged token into the bridge with relayTokens"
  for: [whose]
- id: "bal"
  call: "0x33d0568941c0c64ff7e0fb4fba0b11bd37deed9f"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb1bb52029e91454941706e9020ae6f0525664d34"]
  is: "6842642867150257161857334"
  says: "the bridge holds 6,842,642.87 RAMP"
  for: [whose]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2acae-3a79-762a-89dd-e53a1a6b38d8, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSignatures releases RAMP on two validators' ecrecover; the validator owner swaps ECDSA keys; the upgradeability owner can upgrade; MEDIUM."
  claims: "adced5426f235d89321d97f0f61a237a9695c6a0d7fbe5abb293f181e3f22a82"
- who: "skylenet:T-01a2acae-3a79-762a-89dd-e53a1a6b38d8, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSignatures releases RAMP on two validators' ecrecover; the validator owner swaps ECDSA keys; the upgradeability owner can upgrade; MEDIUM."
  claims: "4b2e3b63eacd0c9d6574109e878f78bff5676c925956ea8b8c02b0a1544c54f0"
related:
- eternalstorageproxy-b1bb5202-rotate-signer-before-migrating
---

## What happens

This bridge holds 6.84 million RAMP that users locked and releases them when both of its validators sign with ECDSA. A quantum attacker who derives the two keys can sign releases of all of it to any address.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e#code), the same code as this bridge's, recovers each signature with ecrecover and requires a listed validator.
- [addValidator and removeValidator](https://etherscan.io/address/0x08aa27d9530699a40327a1257be7ad15dc43888e#code) let the validator contract's owner replace a validator with another ECDSA key.
- The [upgradeability owner](https://etherscan.io/address/0x8a63fe8fc68c6dee1201d85637b188c9f096a14f) can upgrade the bridge.

## Reviewer notes

### Mechanism

The address is an EternalStorageProxy; its implementation is not verified but equals the verified ForeignBridgeErcToErc at 0x13bb76fe up to the metadata. executeSignatures (752) calls Message.hasEnoughValidSignatures (204-227): requiredSignatures (2), ecrecover, isValidator; then the RAMP goes to the recipient (842). The validator contract's owner (0xc37b…d45e) can replace validators, all ECDSA; the proxy's upgradeability owner (0x8a63…a14f) can upgrade the bridge, which is the fix. Rated MEDIUM (exposure rubric, step 3).

### Checks

- eth_getCode at block 26,700,000: 992 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0xd29c294290b9746264f0eadf5d4d3e360e918b60
- Sourcify for 0xb1bb52029e91454941706e9020ae6f0525664d34: verified, name EternalStorageProxy
- Routescan for 0x8f9e9cc963fb9f1c080f349371ef265b37cbe9f8: verified, name ForeignBridgeErcToErc
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: taking the RAMP with claimTokens: it refuses the bridged token.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: code: bytecode, because no site shows the source of the implementation.
- 2026-12-25: confirmed; validator replacement keeps ECDSA, the fix is the upgrade.
- 2026-12-25: code set to verified from the Routescan source.
