---
id: eternalstorageproxy-1801a5c5-signer-quorum
format: 2
title: "Bridge releases USDT on two of three validators' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged keys release the USDT; the proxy owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x1801a5c5e72d174c3989399047975f962cf61c01"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1801a5c5e72d174c3989399047975f962cf61c01#code
  proxy_of: "0xca1f68d25b0ee94c6093c787df1b461a5a96469a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2096b96e51c839182df8ca0a5c88033390de1fb9"
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum validator signatures."
evidence_level: source
checks:
- id: "signed"
  source: "0xca1f68d25b0ee94c6093c787df1b461a5a96469a"
  file: "ForeignBridgeErcToErc.sol"
  lines: [468, 469]
  has: "Message.hasEnoughValidSignatures(message, vs, rs, ss, validatorContract());"
  says: "executeSignatures first checks the validators' signatures"
  for: [what, evidence-1]
- id: "ecdsa"
  source: "0xca1f68d25b0ee94c6093c787df1b461a5a96469a"
  file: "ForeignBridgeErcToErc.sol"
  line: 153
  has: "address recoveredAddress = ecrecover(hash, _vs[i], _rs[i], _ss[i]);"
  says: "each signature is recovered with ecrecover"
  for: [what, evidence-1, justification, action]
- id: "isval"
  source: "0xca1f68d25b0ee94c6093c787df1b461a5a96469a"
  file: "ForeignBridgeErcToErc.sol"
  line: 154
  has: "require(_validatorContract.isValidator(recoveredAddress));"
  says: "the recovered address must be a listed validator"
  for: [what, evidence-1]
- id: "required"
  call: "0xd6391f79ed64153dc1a49788659c4f76dbd26a56"
  fn: "requiredSignatures()(uint256)"
  is: "2"
  says: "2 validator signatures are required"
  for: [what, evidence-1, evidence-2, justification]
- id: "vlist"
  call: "0xd6391f79ed64153dc1a49788659c4f76dbd26a56"
  fn: "validatorCount()(uint256)"
  is: "3"
  says: "3 validators are listed"
  for: [what, evidence-2]
- id: "token"
  call: "0x1801a5c5e72d174c3989399047975f962cf61c01"
  fn: "erc20token()(address)"
  is: "0xdAC17F958D2ee523a2206206994597C13D831ec7"
  says: "the bridged token is USDT"
  for: [what]
- id: "usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1801a5c5e72d174c3989399047975f962cf61c01"]
  is: "1000000"
  says: "the bridge holds 1 USDT"
  for: [what, whose]
- id: "payout"
  source: "0xca1f68d25b0ee94c6093c787df1b461a5a96469a"
  file: "ForeignBridgeErcToErc.sol"
  line: 668
  has: "return tokenTransfer(_recipient, _amount);"
  says: "a signed message pays the bridged USDT to its recipient"
  for: [what, evidence-1, whose]
- id: "addv"
  source: "0xcf009f820a3236f6d4407d298d6ab818b950645f"
  file: "BridgeValidators.sol"
  line: 175
  has: "function addValidator(address _validator) external onlyOwner"
  says: "the owner can add a validator"
  for: [evidence-3]
- id: "vowner"
  call: "0xd6391f79ed64153dc1a49788659c4f76dbd26a56"
  fn: "owner()(address)"
  is: "0x2096B96E51C839182dF8cA0A5c88033390dE1fB9"
  says: "the validator contract's owner at the block"
  for: [evidence-3]
- id: "do-upgrade"
  call: "0x1801a5c5e72d174c3989399047975f962cf61c01"
  data: "0x3ad06d1600000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0x2096b96e51c839182df8ca0a5c88033390de1fb9"
  is: "0x"
  says: "an upgrade passes when 0x2096…1fb9 calls it"
  for: [evidence-3, justification, action, notes]
- id: "do-upgrade-other"
  call: "0x1801a5c5e72d174c3989399047975f962cf61c01"
  data: "0x3ad06d1600000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-3, justification, action, notes]
- id: "impl"
  call: "0x1801a5c5e72d174c3989399047975f962cf61c01"
  fn: "implementation()(address)"
  is: "0xCa1f68d25B0eE94c6093C787DF1B461A5a96469A"
  says: "the proxy runs the ForeignBridgeErcToErc implementation"
  for: [proxy_of]
- id: "powner"
  call: "0x1801a5c5e72d174c3989399047975f962cf61c01"
  fn: "upgradeabilityOwner()(address)"
  is: "0x2096B96E51C839182dF8cA0A5c88033390dE1fB9"
  says: "the proxy owner who can upgrade the bridge"
  for: [upgradeable]
- id: "upgrade"
  source: "0x1801a5c5e72d174c3989399047975f962cf61c01"
  file: "EternalStorageProxy.sol"
  line: 268
  has: "function upgradeTo(uint256 version, address implementation) public onlyProxyOwner"
  says: "the proxy owner can replace the implementation"
  for: [upgradeable]
- id: "forge-release"
  call: "0x1801a5c5e72d174c3989399047975f962cf61c01"
  data: "0x232a2c1d000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000025d225261d5bc4801933c6be59c2f52fef719dbff17b962a6c78637d71e34fb2a9c87bd1b81a434f97bad503661c0a32742d56f93140cb355dae2a2439ae6d372000000000000000000000000000000000000000000000000000000000000000253f249f6e456e4c897a1a325ac4401f9442aa9d76edea0cd185ffdfddddbbdde0de3e6693e07bcb4162fd1d46c537caa2d5938ea8b0394271cebcdfa16d6c97c0000000000000000000000000000000000000000000000000000000000000068000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000f424042424242424242424242424242424242424242424242424242424242424242421801a5c5e72d174c3989399047975f962cf61c01000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0xd6391f79ed64153dc1a49788659c4f76dbd26a56": {"stateDiff": {"0xfac8c92905f1871fd2b4176e2d47ab34a0411e59e6a90a406736dd7366190162": "0x0000000000000000000000000000000000000000000000000000000000000001", "0xcf161b0909d980fd5aad96190a19c580ba213d598711aa0d4269d107401af9ff": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x"
  says: "a transfer of its 1 USDT to another address, signed by two test keys set as validators, goes through"
  for: [what, evidence-1, justification, notes]
- id: "forge-release-refused"
  call: "0x1801a5c5e72d174c3989399047975f962cf61c01"
  data: "0x232a2c1d000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000025d225261d5bc4801933c6be59c2f52fef719dbff17b962a6c78637d71e34fb2a9c87bd1b81a434f97bad503661c0a32742d56f93140cb355dae2a2439ae6d372000000000000000000000000000000000000000000000000000000000000000253f249f6e456e4c897a1a325ac4401f9442aa9d76edea0cd185ffdfddddbbdde0de3e6693e07bcb4162fd1d46c537caa2d5938ea8b0394271cebcdfa16d6c97c0000000000000000000000000000000000000000000000000000000000000068000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000f424042424242424242424242424242424242424242424242424242424242424242421801a5c5e72d174c3989399047975f962cf61c01000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same transfer reverts while the test keys are not validators"
  for: [what, evidence-1]
- id: "maxpertx"
  call: "0x1801a5c5e72d174c3989399047975f962cf61c01"
  fn: "executionMaxPerTx()(uint256)"
  is: 10000000000
  says: "a release may carry up to 10,000 USDT, above what the bridge holds"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa28-c532-748a-bf58-95125984e053, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim has a passing check: forge-release pays its USDT on two test keys set as validators and forge-release-refused reverts otherwise; maxpertx is above the balance; MEDIUM by step 3 (an upgrade)."
  claims: "bee9dfa41ca8fca16a172232cee0b392646359983dca1f58f1669293aa41f266"
related:
- eternalstorageproxy-1801a5c5-rotate-signer-before-migrating
---

## What happens

This bridge holds USDT and releases it when two of its three validators sign the transfer with ECDSA. A quantum attacker who derives two of those keys can sign transfers of all of it to any address.

## Evidence

- [executeSignatures](https://etherscan.io/address/0xca1f68d25b0ee94c6093c787df1b461a5a96469a#code) recovers each signature with ecrecover and requires listed validators.
- The [validator contract](https://etherscan.io/address/0xd6391f79ed64153dc1a49788659c4f76dbd26a56) lists three validators and asks for two.
- The [proxy owner](https://etherscan.io/address/0x2096b96e51c839182df8ca0a5c88033390de1fb9) can upgrade the code and change the validators.

## Reviewer notes

### Mechanism

The address is an EternalStorageProxy of ForeignBridgeErcToErc. executeSignatures (468) calls Message.hasEnoughValidSignatures (140-160): requiredSignatures (2) signatures, ecrecover, isValidator, no repeats. Then the USDT goes to the recipient (668). One account owns the proxy and the validator contract. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 1,137 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x2096b96e51c839182df8ca0a5c88033390de1fb9
- Sourcify for 0x1801a5c5e72d174c3989399047975f962cf61c01: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 1 priced token = $1
- Ruled out: one signature being enough: two are required.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; two test keys set as validators sign a release of its USDT.
