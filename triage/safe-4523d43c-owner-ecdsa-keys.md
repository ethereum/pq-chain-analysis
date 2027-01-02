---
id: safe-4523d43c-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x4523d43c75c7252a26dc5540985d0bc9670147c9"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4523d43c75c7252a26dc5540985d0bc9670147c9#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 5364209
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0x4523d43c75c7252a26dc5540985d0bc9670147c9"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x4523d43c75c7252a26dc5540985d0bc9670147c9"
  fn: "getOwners()(address[])"
  is: ["0x78e99ed484605ba66ca9804b0b6fe700242c85bc", "0x11c34d9c67162dd21273e8844c831f7b182026a6", "0x9af7c9747b0048441b7040f4fa02e895a5657c03", "0xfed375b9808f926daf4cfddde83c3504899f5cdd", "0x6ab18af4c6b1b6ea7273d79d81f70814c1a72089"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x78e99ed484605ba66ca9804b0b6fe700242c85bc"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x11c34d9c67162dd21273e8844c831f7b182026a6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x9af7c9747b0048441b7040f4fa02e895a5657c03"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xfed375b9808f926daf4cfddde83c3504899f5cdd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x6ab18af4c6b1b6ea7273d79d81f70814c1a72089"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-1-need
  call: "0x78e99ed484605ba66ca9804b0b6fe700242c85bc"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: version
  call: "0x4523d43c75c7252a26dc5540985d0bc9670147c9"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x4523d43c75c7252a26dc5540985d0bc9670147c9"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x4523d43c75c7252a26dc5540985d0bc9670147c9"
  fn: "nonce()(uint256)"
  is: 214
  says: "the Safe has run 214 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x4523d43c75c7252a26dc5540985d0bc9670147c9"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x4523d43c75c7252a26dc5540985d0bc9670147c9"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4523d43c75c7252a26dc5540985d0bc9670147c9"]
  is: 2493733381730
  says: "the Safe holds 2,493,733 aEthUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0x4523d43c75c7252a26dc5540985d0bc9670147c9"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002449e17a66200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008232f852d867f27d6b7def0dc693cbed706998ca97ec8b4e8426f96ce5b06bcf857bbd57bc0a6e36c03a7d7ca3f317fc48e8f4150c2bc9b426f88f8b5674913c1a1cdbbab1f344db1656a22aa1e07c63850b174d1e6e4e53852d18ee64d250c6990029a7e689bc972e01658939ae004ade92da1a3f75d05eb6cfb03abfdc4481312b1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x4523d43c75c7252a26dc5540985d0bc9670147c9":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the aEthUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x4523d43c75c7252a26dc5540985d0bc9670147c9"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002449e17a66200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008232f852d867f27d6b7def0dc693cbed706998ca97ec8b4e8426f96ce5b06bcf857bbd57bc0a6e36c03a7d7ca3f317fc48e8f4150c2bc9b426f88f8b5674913c1a1cdbbab1f344db1656a22aa1e07c63850b174d1e6e4e53852d18ee64d250c6990029a7e689bc972e01658939ae004ade92da1a3f75d05eb6cfb03abfdc4481312b1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x4523d43c75c7252a26dc5540985d0bc9670147c9"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002449e17a66200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008232f852d867f27d6b7def0dc693cbed706998ca97ec8b4e8426f96ce5b06bcf857bbd57bc0a6e36c03a7d7ca3f317fc48e8f4150c2bc9b426f88f8b5674913c1a1cdbbab1f344db1656a22aa1e07c63850b174d1e6e4e53852d18ee64d250c6990029a7e689bc972e01658939ae004ade92da1a3f75d05eb6cfb03abfdc4481312b1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x4523d43c75c7252a26dc5540985d0bc9670147c9":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x4523d43c75c7252a26dc5540985d0bc9670147c9"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000078e99ed484605ba66ca9804b0b6fe700242c85bc000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x4523d43c75c7252a26dc5540985d0bc9670147c9"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x4523d43c75c7252a26dc5540985d0bc9670147c9"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000078e99ed484605ba66ca9804b0b6fe700242c85bc000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x80ac24aa929eaf5013f6436cda2a7ba190f5cc0b"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4523d43c75c7252a26dc5540985d0bc9670147c9"]
  is: 1753611235321
  says: "the Safe holds 1,753,611 syrupUSDC"
  for: [what, notes]
- id: taken-2
  call: "0x4523d43c75c7252a26dc5540985d0bc9670147c9"
  data: "0x6a76120200000000000000000000000080ac24aa929eaf5013f6436cda2a7ba190f5cc0b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000000000000001984b5feff9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082d286190e9a1812d256994efa2802f568df939a6d59875c5aafe6b566562355e9673541ecb03acb5700f09f72ad0fe779294fde7143f1a60c9fd1fab8e7d4d7e71b730ea0e0f9d64e53b94fc6275257568a6d3af2d14aa8bcd36fb82d51a052ec9f5b3f755d48ec6d5295575491d96c598c76aea5390452901b88efae6fbb8c103e1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x4523d43c75c7252a26dc5540985d0bc9670147c9":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 1,753,611 syrupUSDC to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4523d43c75c7252a26dc5540985d0bc9670147c9"]
  is: 400004635478209677115
  says: "the Safe holds 400 aEthwstETH"
  for: [what, notes]
- id: owners-then
  call: "0x4523d43c75c7252a26dc5540985d0bc9670147c9"
  fn: "getOwners()(address[])"
  is: ["0x11c34d9c67162dd21273e8844c831f7b182026a6", "0xf009548a311be179c522ba6e6d4870effab99396", "0x55fcf10dcf5098496f156512498e5c27378a61e1", "0x6ab18af4c6b1b6ea7273d79d81f70814c1a72089"]
  at: 19579772
  says: "the four owners of this Safe when 0x67959227 paid in"
  for: [notes]
- id: threshold-then
  call: "0x4523d43c75c7252a26dc5540985d0bc9670147c9"
  fn: "getThreshold()(uint256)"
  is: 2
  at: 19579772
  says: "it needed two of them"
  for: [notes]
- id: payer-owners-then
  call: "0x67959227cd09d25fa4e43baff0dca9e36e028cfc"
  fn: "getOwners()(address[])"
  is: ["0x11c34d9c67162dd21273e8844c831f7b182026a6", "0x159a3685cd7fb5a0ab98667bf147c723bd55108e", "0x6ab18af4c6b1b6ea7273d79d81f70814c1a72089", "0x55fcf10dcf5098496f156512498e5c27378a61e1"]
  at: 19579772
  says: "Safe 0x67959227 shared three of its four owners with this Safe then"
  for: [notes]
- id: payer-threshold-then
  call: "0x67959227cd09d25fa4e43baff0dca9e36e028cfc"
  fn: "getThreshold()(uint256)"
  is: 2
  at: 19579772
  says: "and needed two as well"
  for: [notes]
- id: payer-pays
  logs: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000067959227cd09d25fa4e43baff0dca9e36e028cfc", "0x0000000000000000000000004523d43c75c7252a26dc5540985d0bc9670147c9"]
  from: 19579772
  to: 19579772
  count: 1
  says: "in that block 0x67959227 paid 1,887 stETH into this Safe"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that two of its five owners sign. Four owners are ECDSA keys, and one is itself a Safe. A quantum attacker who derives two of them can take all it holds, above all 2,493,733 aEthUSDC, 1,753,611 syrupUSDC and 400 aEthwstETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x4523d43c75c7252a26dc5540985d0bc9670147c9#readProxyContract) needs two of its five owners; four are keys and one is itself a Safe.
- In a simulation, two test keys in the owners' places make the Safe send all its [aEthUSDC](https://etherscan.io/address/0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c?a=0x4523d43c75c7252a26dc5540985d0bc9670147c9) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x4523d43c75c7252a26dc5540985d0bc9670147c9: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 5 priced tokens = $5,364,209, of it $3,259,718 on deposit, net of debt
- An owner that is itself a Safe is not needed for the attack: the plain keys are enough. Its own owners have to swap their keys too, or the owners replace it.
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 2,493,733 aEthUSDC ($2.5M), 1,753,611 syrupUSDC ($2.1M), 400 aEthwstETH ($0.8M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here beyond the checks. Others left $6.7M: 0x462e8514 $3.4M and Safe 0x67959227 $2.9M the most. When 0x67959227 paid in, it shared three owners with this Safe and both needed two, so it is the same operator (census ruling on #6877). But its owners took out more than they paid in, by its card, safe-67959227-owner-ecdsa-keys. So nothing shows whose any of the money here is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: `whose` set to mixed: a Safe of the same operator paid in (#6753).
- 2026-12-31: `whose` left open: the Safe of the same operator that paid in has nothing of its owners' own left (#6921).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
