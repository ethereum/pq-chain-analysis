---
id: safe-288d540d-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x288d540de7eaa24576362a744a2079defee2d9fa"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x288d540de7eaa24576362a744a2079defee2d9fa#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1257674
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the allowance module, or give it post-quantum delegates; then swap each owner for a post-quantum signer contract."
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
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0x288d540de7eaa24576362a744a2079defee2d9fa"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x288d540de7eaa24576362a744a2079defee2d9fa"
  fn: "getOwners()(address[])"
  is: ["0xe999258f2094fca8e191507f1421c12c6c812b5c", "0x3bd4b0826da7b0b6a2fbfd85aa13de58778027e6", "0x4b9961faddb9394b1ec2253afa0e65e42a204907", "0xb9ccb4fc2d6531f26c2f7cbea87dc0845409f0d6"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xe999258f2094fca8e191507f1421c12c6c812b5c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x3bd4b0826da7b0b6a2fbfd85aa13de58778027e6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x4b9961faddb9394b1ec2253afa0e65e42a204907"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xb9ccb4fc2d6531f26c2f7cbea87dc0845409f0d6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x288d540de7eaa24576362a744a2079defee2d9fa"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x288d540de7eaa24576362a744a2079defee2d9fa"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x288d540de7eaa24576362a744a2079defee2d9fa"
  fn: "nonce()(uint256)"
  is: 40
  says: "the Safe has run 40 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x288d540de7eaa24576362a744a2079defee2d9fa"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: the Allowance Module"
  for: [what, action, notes]
- id: allow-delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getDelegates(address,uint48,uint8)(address[],uint48)"
  args: ["0x288d540de7eaa24576362a744a2079defee2d9fa", 0, 50]
  is: [["0xd6bfc39ed012b5e366b476b7a15d665486e0fcdf"], 0]
  says: "one account may send from it"
  for: [what, action, notes]
- id: allow-delegate-1
  code: "0xd6bfc39ed012b5e366b476b7a15d665486e0fcdf"
  is: empty
  says: "0xd6bfc39e has no code: a plain key"
  for: [what, action, notes]
- id: allow-1-usdc
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x288d540de7eaa24576362a744a2079defee2d9fa", "0xd6bfc39ed012b5e366b476b7a15d665486e0fcdf", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: [75000000000, 0, 43200, 29976384, 91]
  says: "0xd6bfc39e may send 75,000 USDC every 30 days"
  for: [what, action, notes]
- id: allow-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0x288d540de7eaa24576362a744a2079defee2d9fa"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0x288d540de7eaa24576362a744a2079defee2d9fa"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x288d540de7eaa24576362a744a2079defee2d9fa"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x288d540de7eaa24576362a744a2079defee2d9fa"]
  is: 1258000380573
  says: "the Safe holds 1,258,000 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x288d540de7eaa24576362a744a2079defee2d9fa"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000124e6aa729d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38ce257db40b62f6764f4cd4c3fac2b42faa3cc47dce225c1a879775fe0674497276b1e625bbeb33c5cddbbf2a237114cf5675c8d1dd946f6b6ea4be2153a221f1c04d0e5936eee18021e56d34ca51589d84d1e2f0c17b878f21dd676982f44815d762ae6abc5b1bd7ccaac9758b97cab2628c1f73d71404298665a204b2f2627061c2a6abd0a7929f1d53ea8b7ef9eb2b5bb72a75f2e28b92da48d81da63ad937c5e4bb5b4ac8f084969c581d9616730b591c8dc4fe5ad1fddcbd218706572e9f90e1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x288d540de7eaa24576362a744a2079defee2d9fa":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x288d540de7eaa24576362a744a2079defee2d9fa"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000124e6aa729d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38ce257db40b62f6764f4cd4c3fac2b42faa3cc47dce225c1a879775fe0674497276b1e625bbeb33c5cddbbf2a237114cf5675c8d1dd946f6b6ea4be2153a221f1c04d0e5936eee18021e56d34ca51589d84d1e2f0c17b878f21dd676982f44815d762ae6abc5b1bd7ccaac9758b97cab2628c1f73d71404298665a204b2f2627061c2a6abd0a7929f1d53ea8b7ef9eb2b5bb72a75f2e28b92da48d81da63ad937c5e4bb5b4ac8f084969c581d9616730b591c8dc4fe5ad1fddcbd218706572e9f90e1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x288d540de7eaa24576362a744a2079defee2d9fa"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000124e6aa729d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38ce257db40b62f6764f4cd4c3fac2b42faa3cc47dce225c1a879775fe0674497276b1e625bbeb33c5cddbbf2a237114cf5675c8d1dd946f6b6ea4be2153a221f1c04d0e5936eee18021e56d34ca51589d84d1e2f0c17b878f21dd676982f44815d762ae6abc5b1bd7ccaac9758b97cab2628c1f73d71404298665a204b2f2627061c2a6abd0a7929f1d53ea8b7ef9eb2b5bb72a75f2e28b92da48d81da63ad937c5e4bb5b4ac8f084969c581d9616730b591c8dc4fe5ad1fddcbd218706572e9f90e1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x288d540de7eaa24576362a744a2079defee2d9fa":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x288d540de7eaa24576362a744a2079defee2d9fa"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e999258f2094fca8e191507f1421c12c6c812b5c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x288d540de7eaa24576362a744a2079defee2d9fa"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x288d540de7eaa24576362a744a2079defee2d9fa"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e999258f2094fca8e191507f1421c12c6c812b5c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe obeys three of its four owners, all ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,258,000 USDC. One more key can also send 75,000 USDC every 30 days alone, through its Allowance Module.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x288d540de7eaa24576362a744a2079defee2d9fa#readProxyContract) needs three of its four owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x288d540de7eaa24576362a744a2079defee2d9fa) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify and Etherscan (a Similar Match only) for 0x288d540de7eaa24576362a744a2079defee2d9fa: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $1,257,674
- Allowance Module: 0xd6bfc39e (a key) may send 75,000 USDC every 30 days.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDC $1.3M; $1.3M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
