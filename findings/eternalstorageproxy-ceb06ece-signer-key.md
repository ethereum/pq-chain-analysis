---
id: eternalstorageproxy-ceb06ece-signer-key
format: 2
title: "Message bridge runs calls on one validator's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key fakes any message; the proxy owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xceb06ecea3f588cb60e39bd4db7869013c6f65a5"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xceb06ecea3f588cb60e39bd4db7869013c6f65a5#code
  proxy_of: "0x2946f6d458f8cf8723a1d9e95043831d3937461e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xbf3d6f830ce263cae987193982192cd990442b53"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum validator signature."
evidence_level: source
checks:
- id: "init-true"
  call: "0xceb06ecea3f588cb60e39bd4db7869013c6f65a5"
  fn: "isInitialized()(bool)"
  is: true
  says: "the bridge is initialized at this address"
  for: [what]
- id: "exec-src"
  source: "0x2946f6d458f8cf8723a1d9e95043831d3937461e"
  file: "ForeignAMB.sol"
  line: 1299
  has: "Message.hasEnoughValidSignatures(_data, _signatures, validatorContract(), true);"
  says: "a message is relayed only after the validator signatures are checked"
  for: [evidence-1, what, justification, action]
- id: "ecdsa-src"
  source: "0x2946f6d458f8cf8723a1d9e95043831d3937461e"
  file: "ForeignAMB.sol"
  line: 153
  has: "address recoveredAddress = ecrecover(hash, v, r, s);"
  says: "each signature is recovered with ecrecover"
  for: [evidence-1, what, justification, action]
- id: "isval-src"
  source: "0x2946f6d458f8cf8723a1d9e95043831d3937461e"
  file: "ForeignAMB.sol"
  line: 154
  has: "require(_validatorContract.isValidator(recoveredAddress));"
  says: "the recovered address must be a validator"
  for: [evidence-1, what]
- id: "val-contract"
  call: "0xceb06ecea3f588cb60e39bd4db7869013c6f65a5"
  fn: "validatorContract()(address)"
  is: "0x01db9f9a32d4d11d82882bf705e01c39e0ddb5cf"
  says: "the bridge trusts that validator contract"
  for: [what]
- id: "required"
  call: "0x01db9f9a32d4d11d82882bf705e01c39e0ddb5cf"
  fn: "requiredSignatures()(uint256)"
  is: 1
  says: "one signature is required"
  for: [evidence-2, what]
- id: "val-list"
  call: "0x01db9f9a32d4d11d82882bf705e01c39e0ddb5cf"
  fn: "validatorList()(address[])"
  is: ["0x2d493c940f5726126fa767ba28050061a4b71185"]
  says: "the validator contract lists one validator"
  for: [evidence-2, what]
- id: "val-count"
  call: "0x01db9f9a32d4d11d82882bf705e01c39e0ddb5cf"
  fn: "validatorCount()(uint256)"
  is: 1
  says: "the validator count is one"
  for: [what]
- id: "val-owner"
  call: "0x01db9f9a32d4d11d82882bf705e01c39e0ddb5cf"
  fn: "owner()(address)"
  is: "0xbf3d6f830ce263cae987193982192cd990442b53"
  says: "the validator contract's owner is that account"
  for: [evidence-2]
- id: "add-src"
  source: "0xeb6e0994d1184bac66615ad4035b022b3676c36d"
  file: "BridgeValidators.sol"
  line: 356
  has: "function addValidator(address _validator) external onlyOwner {"
  says: "the validator contract's owner adds validators"
  for: [evidence-2]
- id: "remove-src"
  source: "0xeb6e0994d1184bac66615ad4035b022b3676c36d"
  file: "BridgeValidators.sol"
  line: 361
  has: "function removeValidator(address _validator) external onlyOwner {"
  says: "the validator contract's owner removes validators"
  for: [evidence-2]
- id: "zero-not-validator"
  source: "0xeb6e0994d1184bac66615ad4035b022b3676c36d"
  file: "BridgeValidators.sol"
  line: 271
  has: "return _validator != F_ADDR && getNextValidator(_validator) != address(0);"
  says: "the zero address is never a validator, so a failed recovery cannot pass"
  for: [what]
- id: "do-upgrade"
  call: "0xceb06ecea3f588cb60e39bd4db7869013c6f65a5"
  data: "0x3ad06d1600000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0xbf3d6f830ce263cae987193982192cd990442b53"
  is: "0x"
  says: "an upgrade passes when 0xbf3d…2b53 calls it"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0xceb06ecea3f588cb60e39bd4db7869013c6f65a5"
  data: "0x3ad06d1600000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
- id: "impl-call"
  call: "0xceb06ecea3f588cb60e39bd4db7869013c6f65a5"
  fn: "implementation()(address)"
  is: "0x2946f6d458f8cf8723a1d9e95043831d3937461e"
  says: "the proxy delegates to the ForeignAMB implementation"
  for: [proxy_of]
- id: "impl-slot"
  storage: "0xceb06ecea3f588cb60e39bd4db7869013c6f65a5"
  slot: "0x8"
  is: "0x0000000000000000000000002946f6d458f8cf8723a1d9e95043831d3937461e"
  says: "the proxy keeps its implementation in storage slot 8"
  for: [proxy_of]
- id: "upg-owner"
  call: "0xceb06ecea3f588cb60e39bd4db7869013c6f65a5"
  fn: "upgradeabilityOwner()(address)"
  is: "0xbf3d6f830ce263cae987193982192cd990442b53"
  says: "the proxy's upgradeability owner is that account"
  for: [upgradeable]
- id: "upgrade-to"
  source: "0xceb06ecea3f588cb60e39bd4db7869013c6f65a5"
  file: "EternalStorageProxy.sol"
  line: 300
  has: "function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {"
  says: "the upgradeability owner can replace the implementation"
  for: [upgradeable]
- id: "relayed-tx"
  tx: "0x51c85cb5f9efc6be9d45c23ee52c71ea665feb485a8eb7f5dd7f6baa33163ed3"
  to: "0xceb06ecea3f588cb60e39bd4db7869013c6f65a5"
  ok: true
  says: "an executeSignatures call to the bridge succeeded in block 10,945,852"
  for: [notes]
- id: "relayed-log"
  logs: "0xceb06ecea3f588cb60e39bd4db7869013c6f65a5"
  topic: "0x27333edb8bdcd40a0ae944fb121b5e2d62ea782683946654a0f5e607a908d578"
  from: 10945852
  to: 10945852
  count: 1
  says: "that block holds one RelayedMessage event of the bridge"
  for: [notes]
- id: "upg-owner-eoa"
  code: "0xbf3d6f830ce263cae987193982192cd990442b53"
  is: empty
  says: "the proxy's owner, who also owns the validator contract, is an account without code"
  for: [notes, justification]
- id: "upg-owner-live"
  nonce: "0xbf3d6f830ce263cae987193982192cd990442b53"
  is: 560
  says: "it has sent 560 transactions"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSignatures recovers with ecrecover and asks isValidator (ForeignAMB 1299, 153-154); one validator, one signature; the proxy's owner, a live account, upgrades it (do-upgrade)"
  claims: "e947190f3eaba47bb057a33b60cff1745aa27921255c30c616c09c0e98d3a8bd"
related:
- eternalstorageproxy-ceb06ece-rotate-signer-before-migrating
---

## What happens

This bridge runs a message from another chain when its one validator signs it with ECDSA. A quantum attacker who derives that key can fake a message to every contract that trusts the bridge.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x2946f6d458f8cf8723a1d9e95043831d3937461e#code) recovers each signature with ecrecover and requires the validator contract to accept the recovered address.
- The [validator contract](https://etherscan.io/address/0x01db9f9a32d4d11d82882bf705e01c39e0ddb5cf#code) lists one validator, requires one signature, and its owner can add and remove validators.

## Reviewer notes

### Mechanism

executeSignatures recovers each signature with ecrecover and asks the validator contract isValidator; one signature is required and one validator is listed. It then makes the message's call. The validator contract's owner changes the list; the proxy's owner the code. A signed message ran in block 10,945,852. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 992 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0xbf3d6f830ce263cae987193982192cd990442b53
- Sourcify for 0xceb06ecea3f588cb60e39bd4db7869013c6f65a5: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a second validator being needed: one is listed.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): the proxy's owner, a live account, can upgrade; MEDIUM stands. A cited message is now backed by its transaction.
