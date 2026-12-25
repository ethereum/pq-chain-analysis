---
id: contract-f208fdab-signer-key
format: 2
title: "Bridge releases USDT on one validator's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged validator key releases the USDT; the proxy owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xf208fdab10503295e74c877a4d6b1d840deb8e4f"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: https://routescan.io/address/0xa740d5eb72f91db9adbd7250b30cfd8fac88889d#code
  proxy_of: "0xa740d5eb72f91db9adbd7250b30cfd8fac88889d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd050d300ff0db28b9229dde3ce12199b9828f470"
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum validator signatures."
evidence_level: source
checks:
- id: "name"
  source: "0xf208fdab10503295e74c877a4d6b1d840deb8e4f"
  file: "contracts/upgradeability/EternalStorageProxy.sol"
  line: 13
  has: "contract EternalStorageProxy is"
  says: "the contract declaration"
  for: [name]
- id: "slot8"
  storage: "0xf208fdab10503295e74c877a4d6b1d840deb8e4f"
  slot: "0x8"
  is: "0x000000000000000000000000a740d5eb72f91db9adbd7250b30cfd8fac88889d"
  says: "the proxy keeps its implementation, 0xa740d5eb, in storage slot 8"
  for: [notes, proxy_of]
- id: "same1"
  bytecode: "0xa740d5eb72f91db9adbd7250b30cfd8fac88889d"
  has: "0x60806040526004361061019d5763ffffffff60e060020a60003504166301e4f53a81146101a25780631dcea427146101c857806321d800ec146101f9578063232a2c1d146102255780632bd0bb0514610269578063392e53cd146102935780633dd95d1b146102a85780633e6968b6146102c05780633f0a"
  says: "the implementation's runtime code starts with these bytes"
  for: [evidence-1]
- id: "same1t"
  bytecode: "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e"
  has: "0x60806040526004361061019d5763ffffffff60e060020a60003504166301e4f53a81146101a25780631dcea427146101c857806321d800ec146101f9578063232a2c1d146102255780632bd0bb0514610269578063392e53cd146102935780633dd95d1b146102a85780633e6968b6146102c05780633f0a"
  says: "the verified ForeignBridgeErcToErc at 0x13bb76fe starts with the same bytes"
  for: [evidence-1]
- id: "same2"
  bytecode: "0xa740d5eb72f91db9adbd7250b30cfd8fac88889d"
  has: "0x1781528251606093600093909290918491828a5af1600051935083925080801561019d575050600083511115612acf57811515612acf57600080fd5b505050505050565b604051602180612ae7833901905600608060405260405160208060218339810160405251600160a060020a038116ff00"
  says: "the implementation's code ends, before its metadata, with these bytes"
  for: [evidence-1]
- id: "same2t"
  bytecode: "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e"
  has: "0x1781528251606093600093909290918491828a5af1600051935083925080801561019d575050600083511115612acf57811515612acf57600080fd5b505050505050565b604051602180612ae7833901905600608060405260405160208060218339810160405251600160a060020a038116ff00"
  says: "the verified twin 0x13bb76fe ends with the same bytes"
  for: [evidence-1]
- id: "sel"
  selector: "0xa740d5eb72f91db9adbd7250b30cfd8fac88889d"
  fn: "executeSignatures(uint8[],bytes32[],bytes32[],bytes)"
  says: "the implementation has the signed withdrawal function"
  for: [evidence-1]
- id: "exec"
  source: "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e"
  file: "ForeignBridgeErcToErc.sol"
  line: 753
  has: "Message.hasEnoughValidSignatures(message, vs, rs, ss, validatorContract(), false);"
  says: "executeSignatures checks the validators' signatures before paying"
  for: [what, evidence-1]
- id: "ecdsa"
  source: "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e"
  file: "ForeignBridgeErcToErc.sol"
  line: 222
  has: "address recoveredAddress = ecrecover(hash, _vs[i], _rs[i], _ss[i]);"
  says: "each signature is recovered with ecrecover"
  for: [what, evidence-1, justification, action]
- id: "isval"
  source: "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e"
  file: "ForeignBridgeErcToErc.sol"
  line: 223
  has: "require(_validatorContract.isValidator(recoveredAddress));"
  says: "the recovered address must be a listed validator"
  for: [what, evidence-1]
- id: "release"
  source: "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e"
  file: "ForeignBridgeErcToErc.sol"
  line: 842
  has: "return erc20token().transfer(_recipient, amount);"
  says: "a relayed withdrawal transfers the bridged token to the recipient"
  for: [what, evidence-1]
- id: "deposit"
  source: "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e"
  file: "ForeignBridgeErcToErc.sol"
  line: 882
  has: "erc20token().transferFrom(_sender, address(this), _amount);"
  says: "users deposit the bridged token into the bridge with relayTokens"
  for: [what, whose]
- id: "vc"
  call: "0xf208fdab10503295e74c877a4d6b1d840deb8e4f"
  fn: "validatorContract()(address)"
  is: "0x23f267441a9b947d7cc8b7b7ad6b50565691933e"
  says: "the bridge trusts the validator contract 0x23f26744"
  for: [evidence-2]
- id: "token"
  call: "0xf208fdab10503295e74c877a4d6b1d840deb8e4f"
  fn: "erc20token()(address)"
  is: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  says: "the bridged token is USDT"
  for: [what, whose]
- id: "bal"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf208fdab10503295e74c877a4d6b1d840deb8e4f"]
  is: "1986677"
  says: "the bridge holds 1.99 USDT"
  for: [what, whose]
- id: "req"
  call: "0x23f267441a9b947d7cc8b7b7ad6b50565691933e"
  fn: "requiredSignatures()(uint256)"
  is: "1"
  says: "one validator signature is required"
  for: [what, evidence-2, justification]
- id: "list"
  call: "0x23f267441a9b947d7cc8b7b7ad6b50565691933e"
  fn: "validatorList()(address[])"
  is: ["0x5951495c867914a0c8621f542aa1e41da17eb3c1"]
  says: "the validator contract lists one validator"
  for: [what, evidence-2]
- id: "vowner"
  call: "0x23f267441a9b947d7cc8b7b7ad6b50565691933e"
  fn: "owner()(address)"
  is: "0xd050d300ff0db28b9229dde3ce12199b9828f470"
  says: "the validator contract's owner is 0xd050d300"
  for: [evidence-3]
- id: "val-add-ok"
  call: "0x23f267441a9b947d7cc8b7b7ad6b50565691933e"
  fn: "addValidator(address)()"
  args: ["0x000000000000000000000000000000000000dead"]
  from: "0xd050d300ff0db28b9229dde3ce12199b9828f470"
  is: ""
  says: "the validator contract's owner can add a validator"
  for: [evidence-3, notes]
- id: "val-add-stranger"
  call: "0x23f267441a9b947d7cc8b7b7ad6b50565691933e"
  fn: "addValidator(address)()"
  args: ["0x000000000000000000000000000000000000dead"]
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "a different account cannot add a validator"
  for: [evidence-3, notes]
- id: "noclaim"
  source: "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e"
  file: "ForeignBridgeErcToErc.sol"
  line: 831
  has: "require(_token != address(erc20token()));"
  says: "claimTokens cannot take the bridged token"
  for: [notes, whose]
- id: "do-upgrade"
  call: "0xf208fdab10503295e74c877a4d6b1d840deb8e4f"
  data: "0x3ad06d1600000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0xd050d300ff0db28b9229dde3ce12199b9828f470"
  is: "0x"
  says: "an upgrade passes when 0xd050…f470 calls it"
  for: [evidence-3, justification, action, notes, upgradeable]
- id: "do-upgrade-other"
  call: "0xf208fdab10503295e74c877a4d6b1d840deb8e4f"
  data: "0x3ad06d1600000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-3, justification, action, notes, upgradeable]
- id: "upowner"
  call: "0xf208fdab10503295e74c877a4d6b1d840deb8e4f"
  fn: "upgradeabilityOwner()(address)"
  is: "0xd050d300ff0db28b9229dde3ce12199b9828f470"
  says: "the proxy's upgradeability owner is 0xd050d300"
  for: [upgradeable, evidence-3, justification]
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
  note: "tools/verify_card.py, another model, from --prepare: executeSignatures releases USDT on one validator's ecrecover; the owner swaps ECDSA keys or upgrades the proxy; the bridge holds 1.99 USDT; MEDIUM."
  claims: "aba4740aead999ae012f8098ca4e0d7e96689ecb8c5290381f1766af96c78dd9"
- who: "skylenet:T-01a2acae-3a79-762a-89dd-e53a1a6b38d8, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSignatures releases USDT on one validator's ecrecover; the owner swaps ECDSA keys or upgrades the proxy; the bridge holds 1.99 USDT; MEDIUM."
  claims: "ead0892a4e58e44d3c02959aa4694783c96b3f119abf8727c2861c4788e62bff"
related:
- eternalstorageproxy-f208fdab-rotate-signer-before-migrating
---

## What happens

This bridge holds USDT that users locked and releases it when its one listed validator signs the withdrawal with ECDSA. A quantum attacker who derives that key can sign withdrawals of all of it to any address.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e#code) recovers each signature with ecrecover and requires a listed validator.
- The [validator contract](https://etherscan.io/address/0x23f267441a9b947d7cc8b7b7ad6b50565691933e) lists one validator and asks for one signature.
- The [proxy owner](https://etherscan.io/address/0xd050d300ff0db28b9229dde3ce12199b9828f470) can upgrade the code and replace the validator with another ECDSA key.

## Reviewer notes

### Mechanism

The address is an EternalStorageProxy; its implementation 0xa740d5eb is not verified, but its code equals the verified ForeignBridgeErcToErc at 0x13bb76fe up to the metadata. executeSignatures (752) calls Message.hasEnoughValidSignatures (204-227): requiredSignatures (1), ecrecover, isValidator; then the USDT goes to the recipient (842). One account owns the proxy and the validator contract: it can add or remove validators, all ECDSA, or upgrade the proxy, which is the fix. Rated MEDIUM (exposure rubric, step 3).

### Checks

- eth_getCode at block 26,700,000: 992 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0xd050d300ff0db28b9229dde3ce12199b9828f470
- Routescan for 0xf208fdab10503295e74c877a4d6b1d840deb8e4f: verified, name EternalStorageProxy; its implementation 0xa740d5eb72f91db9adbd7250b30cfd8fac88889d: verified, name ForeignBridgeErcToErc
- value at block 26,700,000: 0.00 ETH + 1 priced token = $2
- Ruled out: taking the USDT with claimTokens: it refuses the bridged token.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed; validator replacement keeps ECDSA, the fix is the upgrade; corrected the Evidence link to the verified twin.
- 2026-12-25: name and code set from the Routescan verified sources.
