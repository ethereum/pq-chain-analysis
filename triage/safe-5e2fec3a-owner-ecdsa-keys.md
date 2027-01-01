---
id: safe-5e2fec3a-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b"
  name: "Safe"
  project: sky
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1104195
  whose: operator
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
  call: "0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b"
  fn: "getOwners()(address[])"
  is: ["0x0892941fc008e69cfff057e6dbe39e44d19c2643", "0x2da2b7a72da4a9bb49009b4068ad839bfee40b83", "0x20e2daf049524070821f902ecc6e172ba711fd22"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x0892941fc008e69cfff057e6dbe39e44d19c2643"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x2da2b7a72da4a9bb49009b4068ad839bfee40b83"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x20e2daf049524070821f902ecc6e172ba711fd22"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b"
  fn: "nonce()(uint256)"
  is: 137
  says: "the Safe has run 137 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: the Allowance Module"
  for: [what, action, notes]
- id: allow-delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getDelegates(address,uint48,uint8)(address[],uint48)"
  args: ["0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b", 0, 50]
  is: [["0xbe8e3e3618f7474f8cb1d074a26affef007e98fb"], 0]
  says: "one account may send from it"
  for: [what, action, notes]
- id: allow-delegate-1
  code: "0xbe8e3e3618f7474f8cb1d074a26affef007e98fb"
  is: contract
  says: "0xbe8e3e36 is a contract"
  for: [what, action, notes]
- id: allow-1-usds
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b", "0xbe8e3e3618f7474f8cb1d074a26affef007e98fb", "0xdc035d45d973e3ec169d2276ddab16f1e407384f"]
  is: [10000000000000000000000000000, 0, 0, 29612941, 1]
  says: "0xbe8e3e36 may send 10,000,000,000 USDS in all, without a reset; 0 of it is spent"
  for: [what, action, notes]
- id: allow-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdc035d45d973e3ec169d2276ddab16f1e407384f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b"]
  is: 1104394260703815959706267
  says: "the Safe holds 1,104,394 USDS"
  for: [what, evidence-3]
- id: taken
  call: "0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b"
  data: "0x6a761202000000000000000000000000dc035d45d973e3ec169d2276ddab16f1e407384f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000e9dd5534ca8cf7c5fa9b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000829aaf294d388d7223f983ab1a160e13be48dfe0ecf9f8d8f083910044a16a9fba1cdb1c91e26ac071913e11d3c37798f015feb20df8b4e1f5744f9c79d14793961cb863454cec0209971ed5bc12e4dc72fc1bf4ab833e8461dda2a18c5c525cd5b23de72c3afa934b06c3a5a7821264db1b9b656184c379cdd150561350ab9acf3d1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDS to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b"
  data: "0x6a761202000000000000000000000000dc035d45d973e3ec169d2276ddab16f1e407384f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000e9dd5534ca8cf7c5fa9b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000829aaf294d388d7223f983ab1a160e13be48dfe0ecf9f8d8f083910044a16a9fba1cdb1c91e26ac071913e11d3c37798f015feb20df8b4e1f5744f9c79d14793961cb863454cec0209971ed5bc12e4dc72fc1bf4ab833e8461dda2a18c5c525cd5b23de72c3afa934b06c3a5a7821264db1b9b656184c379cdd150561350ab9acf3d1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b"
  data: "0x6a761202000000000000000000000000dc035d45d973e3ec169d2276ddab16f1e407384f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000e9dd5534ca8cf7c5fa9b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000829aaf294d388d7223f983ab1a160e13be48dfe0ecf9f8d8f083910044a16a9fba1cdb1c91e26ac071913e11d3c37798f015feb20df8b4e1f5744f9c79d14793961cb863454cec0209971ed5bc12e4dc72fc1bf4ab833e8461dda2a18c5c525cd5b23de72c3afa934b06c3a5a7821264db1b9b656184c379cdd150561350ab9acf3d1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000892941fc008e69cfff057e6dbe39e44d19c2643000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000892941fc008e69cfff057e6dbe39e44d19c2643000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: named
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/a79855d33ba874417cf20326ac2d348f148bd163/money-owners/project-pages/README.md"
  says: "Sky's executive vote names this Safe as its Demand Side Buffer and pays it from Sky's surplus"
  for: [project, whose, notes]
- id: payer-1
  logs: "0xdc035d45d973e3ec169d2276ddab16f1e407384f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000005e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b"]
  from: 26478347
  to: 26478347
  min: 1
  has: "00000000000000000000000000000000000000000000d3c21bcecceda1000000"
  says: "Sky's vote minted 1,000,000 USDS to this Safe"
  for: [whose, notes]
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

This Safe obeys two of its three owners, all ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,104,394 USDS. A contract can also send set sums alone, through its Allowance Module.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDS](https://etherscan.io/address/0xdc035d45d973e3ec169d2276ddab16f1e407384f?a=0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.01 ETH + 1 priced token = $1,104,195
- Allowance Module: 0xbe8e3e36 (a contract) may send 10,000,000,000 USDS in all, without a reset.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDS $1.1M; $1.1M in all. `value.usd` counts only ETH and the tokens our tool prices.
- Whose money: Sky's executive vote of November 2026 pays 1,000,000 USDS from Sky's surplus to this Safe and calls it the Demand Side Buffer. A project's own treasury or budget counts as the operator's (the census on #6753).
- The simulation writes test keys into the owner list and changes nothing else.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
- 2027-01-01: `whose` is the operator: the project names this Safe as its own (#6610).
