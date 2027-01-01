---
id: safe-6f3f6852-owner-ecdsa-keys
format: 2
title: "One forged key can take most of what this 3-of-6 Safe holds within days"
status: candidate
severity: MEDIUM
justification: "One forged delegate key takes most of it within days, three owner keys all; the owners can remove the module."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 11236700
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the Allowance Module, or give it post-quantum delegates; then swap each owner for a post-quantum signer contract."
evidence_level: executed
checks:
- id: checked
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: exec
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 203
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes any call with any value
  for: [what, justification]
- id: ecdsa
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary signature slot is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: owner-match
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be a current owner; the owner's account is not asked
  for: [what, evidence-1, justification]
- id: legacy-1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: legacy-magic
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the answer expected is the legacy magic 0x20c13b0b
  for: [action, notes]
- id: legacy-bytecode
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 6320c13b0b
  says: the singleton pushes the legacy selector 0x20c13b0b
  for: [action, notes]
- id: no-final-1271
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for: [action, notes]
- id: swap
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification]
- id: swap-set
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for: [action]
- id: self-call
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner changes need a Safe transaction, so three owners approve them
  for: [action, justification]
- id: threshold
  call: "0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13"
  fn: "getOwners()(address[])"
  is: ["0xa2507c9284654df0ccc419becd458637b3eefc80", "0xb3905d77186c0024667da23449d3eb2b92afe994", "0x32cbc4812ae0f33b394dbd3728b07166ba60eb6f", "0xa1fcc3618b10102e2b60aef892c09fef6e25d8d0", "0x1d544630452e216925dfa027f8124e20e343b18b", "0x1d2fb20f55bb5eef92681dd11effa47557495717"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa2507c9284654df0ccc419becd458637b3eefc80"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xb3905d77186c0024667da23449d3eb2b92afe994"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x32cbc4812ae0f33b394dbd3728b07166ba60eb6f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xa1fcc3618b10102e2b60aef892c09fef6e25d8d0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x1d544630452e216925dfa027f8124e20e343b18b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x1d2fb20f55bb5eef92681dd11effa47557495717"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13"
  fn: "nonce()(uint256)"
  is: 235
  says: "the Safe has run 235 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, the Allowance Module"
  for: [what, action, notes, evidence-2, justification]
- id: delegate-1
  code: "0xa2507c9284654df0ccc419becd458637b3eefc80"
  is: empty
  says: "this delegate, also an owner, has no code: a plain key"
  for: [what, action, notes, evidence-2, justification]
- id: allowance-1-wsteth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13", "0xa2507c9284654df0ccc419becd458637b3eefc80", "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"]
  is: [1000000000000000000000, 0, 1440, 29975884, 6]
  says: "0xa2507c92 may send 1,000 wstETH each day (1,440 minutes)"
  for: [what, action, notes, evidence-2, justification]
- id: allowance-1-wsteth-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a0000000000000000000000006f3f68525e5edad6f06f8b0eae0dd7b9f695af130000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000003635c9adc5dea0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a2507c9284654df0ccc419becd458637b3eefc8000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa2507c9284654df0ccc419becd458637b3eefc80"
  is: "0x"
  says: "that key alone sends 1,000 wstETH of the Safe to a stranger"
  for: [what, notes, evidence-2, justification]
- id: allowance-1-usdc
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13", "0xa2507c9284654df0ccc419becd458637b3eefc80", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: [3000000000000, 0, 1440, 29975913, 3]
  says: "0xa2507c92 may send 3,000,000 USDC each day (1,440 minutes)"
  for: [what, action, notes, evidence-2, justification]
- id: allowance-1-usdc-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a0000000000000000000000006f3f68525e5edad6f06f8b0eae0dd7b9f695af13000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000022475e62c0b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a2507c9284654df0ccc419becd458637b3eefc8000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa2507c9284654df0ccc419becd458637b3eefc80"
  is: "0x"
  says: "that key alone sends 2,355,620 USDC of the Safe to a stranger"
  for: [what, notes, evidence-2, justification]
- id: allowance-1-usdt
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13", "0xa2507c9284654df0ccc419becd458637b3eefc80", "0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: [3000000000000, 0, 1440, 29975908, 9]
  says: "0xa2507c92 may send 3,000,000 USDT each day (1,440 minutes)"
  for: [what, action, notes, evidence-2, justification]
- id: allowance-1-usdt-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a0000000000000000000000006f3f68525e5edad6f06f8b0eae0dd7b9f695af13000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000066ea2319c700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a2507c9284654df0ccc419becd458637b3eefc8000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa2507c9284654df0ccc419becd458637b3eefc80"
  is: "0x"
  says: "that key alone sends 442,015 USDT of the Safe to a stranger"
  for: [what, notes, evidence-2, justification]
- id: allowance-other
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a0000000000000000000000006f3f68525e5edad6f06f8b0eae0dd7b9f695af13000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000066ea2319c700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a2507c9284654df0ccc419becd458637b3eefc8000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "the same call from another account is refused"
  for: [what, notes, evidence-2, justification]
- id: delegate-2
  code: "0xb3905d77186c0024667da23449d3eb2b92afe994"
  is: empty
  says: "this delegate, also an owner, has no code: a plain key"
  for: [what, action, notes]
- id: allowance-2-crv
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13", "0xb3905d77186c0024667da23449d3eb2b92afe994", "0xd533a949740bb3306d119cc777fa900ba034cd52"]
  is: [100000000000000000000000, 0, 1440, 29975734, 16]
  says: "0xb3905d77 may send 100,000 CRV each day (1,440 minutes)"
  for: [what, action, notes]
- id: allowance-2-crv-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a0000000000000000000000006f3f68525e5edad6f06f8b0eae0dd7b9f695af13000000000000000000000000d533a949740bb3306d119cc777fa900ba034cd52000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000004104795686ce45cfd2200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b3905d77186c0024667da23449d3eb2b92afe99400000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb3905d77186c0024667da23449d3eb2b92afe994"
  is: "0x"
  says: "that key alone sends 19,190 CRV of the Safe to a stranger"
  for: [what, notes]
- id: allowance-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes, evidence-2, justification]
- id: module-off
  call: "0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13"]
  is: 4400391840569394321006
  says: "the Safe holds 4,400 wstETH"
  for: [what, evidence-3]
- id: taken
  call: "0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000ee8bb448b90215d66e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3063ec8d31f62ce93b344f82ea830fb5e3a4e0820e2aec93e313096e880bbc8500d2cdf2d176583ef7dd8576a72b3f01acb6d2d430e7e7f4ec8205d9cb1e3ce811b8ffc969a896016417fd4553614a6f58970e80ee56e45dc81f1015bacb87931d04290bdf88682558039cf226a73efb3ea3f1b55be36cfa78d7f4f440106c1facb1cfa0701bfac026a9ca09d848fef6a6adcc6941152c39d47b3f45718b0dcbeec9859ded89cec55e921af2ff1d5ecf2bf2a7abd5779a9008289e38679e4555c9f541b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the wstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000ee8bb448b90215d66e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3063ec8d31f62ce93b344f82ea830fb5e3a4e0820e2aec93e313096e880bbc8500d2cdf2d176583ef7dd8576a72b3f01acb6d2d430e7e7f4ec8205d9cb1e3ce811b8ffc969a896016417fd4553614a6f58970e80ee56e45dc81f1015bacb87931d04290bdf88682558039cf226a73efb3ea3f1b55be36cfa78d7f4f440106c1facb1cfa0701bfac026a9ca09d848fef6a6adcc6941152c39d47b3f45718b0dcbeec9859ded89cec55e921af2ff1d5ecf2bf2a7abd5779a9008289e38679e4555c9f541b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000ee8bb448b90215d66e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3063ec8d31f62ce93b344f82ea830fb5e3a4e0820e2aec93e313096e880bbc8500d2cdf2d176583ef7dd8576a72b3f01acb6d2d430e7e7f4ec8205d9cb1e3ce811b8ffc969a896016417fd4553614a6f58970e80ee56e45dc81f1015bacb87931d04290bdf88682558039cf226a73efb3ea3f1b55be36cfa78d7f4f440106c1facb1cfa0701bfac026a9ca09d848fef6a6adcc6941152c39d47b3f45718b0dcbeec9859ded89cec55e921af2ff1d5ecf2bf2a7abd5779a9008289e38679e4555c9f541b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a2507c9284654df0ccc419becd458637b3eefc80000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a2507c9284654df0ccc419becd458637b3eefc80000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe obeys three of its six owners, all ECDSA keys. One of those keys can also act alone, through the Allowance Module: each day it may send 1,000 wstETH and all the USDC and USDT. A quantum attacker who derives it can take most of the $11.2 million within five days.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- The [Allowance Module](https://etherscan.io/address/0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134#code) lets 0xa2507c92, a plain key, send up to 1,000 wstETH, 3 million USDC and 3 million USDT a day alone.
- In a simulation, three test keys in the owners' places make the Safe send all its [wstETH](https://etherscan.io/address/0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0?a=0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 170 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13: verified, name Proxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.06 ETH + 7 priced tokens = $11,236,700
- The Allowance Module is a second way in, and the shorter one: delegate 0xa2507c92, also an owner, may take 1,000 wstETH, 3,000,000 USDC and 3,000,000 USDT a day, so one key empties the Safe within days. 0xb3905d77, another owner, may take 100,000 CRV a day. No guard is set.
- What it holds, by our price list: wstETH worth $8,433,590, USDC worth $2,355,010, USDT worth $441,577, COMP worth $3,967, CRV worth $2,468, ETH worth $88.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. The owners' accounts paid in $108.9M and took out $212.9M. 0x6cf2656c left $1.3M, and it had sent ETH to an owner who then ran the Safe. Other accounts left $445.7M, the largest 0x876eabf4 with $99.0M. The owners took out what they had paid in, so what is left came from others, and nothing shows whose it is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
