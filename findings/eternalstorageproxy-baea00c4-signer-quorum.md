---
id: eternalstorageproxy-baea00c4-signer-quorum
format: 2
title: "Message bridge would run calls on its validators' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Forged keys would fake any message; the proxy's owner can upgrade the bridge first."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363#code
  proxy_of: "0x5c74b9a1648b9b009c49dda99d0265c0a908239e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xda210d9896025d3123949f4162de76556f8914a2"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum signatures before initializing it."
evidence_level: source
checks:
- id: "upg-owner"
  call: "0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363"
  fn: "upgradeabilityOwner()(address)"
  is: "0xda210d9896025d3123949f4162de76556f8914a2"
  says: "the proxy's upgradeability owner is that account"
  for: [what, admin, upgradeable]
- id: "init-false"
  call: "0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363"
  fn: "isInitialized()(bool)"
  is: false
  says: "the bridge was never initialized at this address"
  for: [what]
- id: "val-zero"
  call: "0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363"
  fn: "validatorContract()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "no validator contract is set here"
  for: [what]
- id: "owner-zero"
  call: "0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the bridge has no owner here"
  for: [what]
- id: "exec-reverts"
  call: "0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363"
  fn: "executeSignatures(bytes,bytes)"
  args: ["0x", "0x"]
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "no message can be relayed here: the call reverts for a stranger"
  for: [what]
- id: "exec-src"
  source: "0x5c74b9a1648b9b009c49dda99d0265c0a908239e"
  file: "contracts/upgradeable_contracts/arbitrary_message/BasicForeignAMB.sol"
  line: 16
  has: "Message.hasEnoughValidSignatures(_data, _signatures, validatorContract(), true);"
  says: "a message is relayed only after the validator signatures are checked"
  for: [evidence-1, what, justification, action]
- id: "ecdsa-src"
  source: "0x5c74b9a1648b9b009c49dda99d0265c0a908239e"
  file: "contracts/libraries/Message.sol"
  line: 123
  has: "address recoveredAddress = ecrecover(hash, v, r, s);"
  says: "each signature is recovered with ecrecover"
  for: [evidence-1, what, justification, action]
- id: "isval-src"
  source: "0x5c74b9a1648b9b009c49dda99d0265c0a908239e"
  file: "contracts/libraries/Message.sol"
  line: 124
  has: "require(_validatorContract.isValidator(recoveredAddress));"
  says: "the recovered address must be a validator"
  for: [evidence-1, what]
- id: "init-src"
  source: "0x5c74b9a1648b9b009c49dda99d0265c0a908239e"
  file: "contracts/upgradeable_contracts/arbitrary_message/BasicAMB.sol"
  line: 38
  has: "addressStorage[VALIDATOR_CONTRACT] = _validatorContract;"
  says: "initialize stores the validator contract the bridge will trust"
  for: [evidence-2]
- id: "init-guard"
  source: "0x5c74b9a1648b9b009c49dda99d0265c0a908239e"
  file: "contracts/upgradeable_contracts/Ownable.sol"
  lines: [32, 41]
  has: "msg.sender == IUpgradeabilityOwnerStorage(this).upgradeabilityOwner()"
  says: "through a proxy, only its upgradeability owner passes the initializer's guard"
  for: [evidence-2, what]
- id: "init-owner"
  call: "0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363"
  data: "0x25fbf4ee00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000008a71000000000000000000000000978d95f4e4b70b97039810cc7f3fd4aa9967678300000000000000000000000000000000000000000000000000000000001e848000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000da210d9896025d3123949f4162de76556f8914a2"
  from: "0xda210d9896025d3123949f4162de76556f8914a2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the proxy owner's initialize call succeeds and answers true"
  for: [evidence-2, what]
- id: "init-stranger"
  call: "0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363"
  data: "0x25fbf4ee00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000008a71000000000000000000000000978d95f4e4b70b97039810cc7f3fd4aa9967678300000000000000000000000000000000000000000000000000000000001e848000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000da210d9896025d3123949f4162de76556f8914a2"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same initialize call from another account reverts"
  for: [what]
- id: "add-src"
  source: "0x978d95f4e4b70b97039810cc7f3fd4aa99676783"
  file: "BridgeValidators.sol"
  line: 354
  has: "function addValidator(address _validator) external onlyOwner {"
  says: "the validator contract's owner adds validators"
  for: [evidence-3]
- id: "remove-src"
  source: "0x978d95f4e4b70b97039810cc7f3fd4aa99676783"
  file: "BridgeValidators.sol"
  line: 359
  has: "function removeValidator(address _validator) external onlyOwner {"
  says: "the validator contract's owner removes validators"
  for: [evidence-3]
- id: "val-only-owner"
  source: "0x978d95f4e4b70b97039810cc7f3fd4aa99676783"
  file: "BridgeValidators.sol"
  line: 51
  has: "require(msg.sender == owner());"
  says: "only the validator contract's owner passes those functions' guard"
  for: [evidence-3]
- id: "zero-not-validator"
  source: "0x978d95f4e4b70b97039810cc7f3fd4aa99676783"
  file: "BridgeValidators.sol"
  line: 270
  has: "return _validator != F_ADDR && getNextValidator(_validator) != address(0);"
  says: "the zero address is never a validator, so a failed recovery cannot pass"
  for: [what]
- id: "do-upgrade"
  call: "0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363"
  data: "0x3ad06d1600000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0xda210d9896025d3123949f4162de76556f8914a2"
  is: "0x"
  says: "an upgrade passes when 0xda21…14a2 calls it"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363"
  data: "0x3ad06d1600000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
- id: "impl-call"
  call: "0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363"
  fn: "implementation()(address)"
  is: "0x5c74b9a1648b9b009c49dda99d0265c0a908239e"
  says: "the proxy delegates to the bridge implementation"
  for: [proxy_of]
- id: "impl-slot"
  storage: "0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363"
  slot: "0x8"
  is: "0x0000000000000000000000005c74b9a1648b9b009c49dda99d0265c0a908239e"
  says: "the proxy keeps its implementation in storage slot 8"
  for: [proxy_of]
- id: "upgrade-to"
  source: "0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363"
  file: "EternalStorageProxy.sol"
  line: 300
  has: "function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {"
  says: "only the upgradeability owner can replace the implementation"
  for: [upgradeable]
- id: "upg-owner-eoa"
  code: "0xda210d9896025d3123949f4162de76556f8914a2"
  is: empty
  says: "the upgradeability owner is an account without code"
  for: [evidence-2, notes]
- id: "upg-owner-live"
  nonce: "0xda210d9896025d3123949f4162de76556f8914a2"
  is: 37
  says: "it has sent 37 transactions"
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
  note: "tools/verify_card.py, another model, from --prepare: isInitialized is false and no validator contract is set, so relays revert now; initialize and upgradeTo pass only from the upgradeability owner, a live account without code"
  claims: "b38639bebff629ca81cf46131017fb1aa1e4d05ee1e12953adb35417715a4690"
related:
- eternalstorageproxy-baea00c4-rotate-signer-before-migrating
---

## What happens

This bridge runs a message from another chain when its validators sign it with ECDSA. It isn't initialized; the proxy's owner still can do that. A quantum attacker who then derives the validators' keys can fake any message.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x5c74b9a1648b9b009c49dda99d0265c0a908239e#code) recovers each signature with ecrecover and requires the validator contract to accept the recovered address.
- [initialize](https://etherscan.io/address/0x5c74b9a1648b9b009c49dda99d0265c0a908239e#code) stores the validator contract, and only the proxy's upgradeability owner, an account with no code, can call it here.
- The set is changed in the validator contract: [BridgeValidators](https://etherscan.io/address/0x978d95f4e4b70b97039810cc7f3fd4aa99676783#code) lets its owner add and remove validators.

## Reviewer notes

### Mechanism

executeSignatures recovers each signature with ecrecover and asks the validator contract isValidator, then makes the message's call. The proxy reads isInitialized false and no validator contract, so it reverts now. initialize passes from the upgradeability owner at the block and is refused from another account. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 992 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: forged signatures passing today: no validator contract is set.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): the bridge is not initialized and holds nothing; its owner, a live account, can upgrade first, so MEDIUM stands.
