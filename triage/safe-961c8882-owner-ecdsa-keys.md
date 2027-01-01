---
id: safe-961c8882-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x961c888210ef8ea88aa320a03f06ab9462adc4bd"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x961c888210ef8ea88aa320a03f06ab9462adc4bd#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1497324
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
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0x961c888210ef8ea88aa320a03f06ab9462adc4bd"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x961c888210ef8ea88aa320a03f06ab9462adc4bd"
  fn: "getOwners()(address[])"
  is: ["0x656f4034ff5816e70a6c25436f167554685f4c9a", "0xb3fe2557450b62c9b3b0f773a2dde0516d5b8c33", "0x367896721da58d4cf9b024994bae667bbf388176", "0x80cc51ec9f4790a805badbdb5eab2e2f48235dd0", "0x5e3b5974d5950d756a766491d194d202ff1ff00e", "0xe72e4467c2d2a82c14e42f34594504ce36d4eaf6"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x656f4034ff5816e70a6c25436f167554685f4c9a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xb3fe2557450b62c9b3b0f773a2dde0516d5b8c33"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x367896721da58d4cf9b024994bae667bbf388176"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x80cc51ec9f4790a805badbdb5eab2e2f48235dd0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x5e3b5974d5950d756a766491d194d202ff1ff00e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xe72e4467c2d2a82c14e42f34594504ce36d4eaf6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x961c888210ef8ea88aa320a03f06ab9462adc4bd"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x961c888210ef8ea88aa320a03f06ab9462adc4bd"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x961c888210ef8ea88aa320a03f06ab9462adc4bd"
  fn: "nonce()(uint256)"
  is: 5
  says: "the Safe has run 5 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x961c888210ef8ea88aa320a03f06ab9462adc4bd"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x961c888210ef8ea88aa320a03f06ab9462adc4bd"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x961c888210ef8ea88aa320a03f06ab9462adc4bd"]
  is: 660000090001000000000
  says: "the Safe holds 660 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0x961c888210ef8ea88aa320a03f06ab9462adc4bd"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000023c75759068b726a00000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010418e6bd5d9e908a109a9b1f1bf1aada71abe755dd34ef70798ad2fb847805325d1ce2a617f3d6d4670bbd20ef26fb9b4ea1e174f88ddb37c9af35dda93e72af9e1c2357c721e49fc57d5b1fd4e0277fe69ced86184a5f541164c154cbac871f70b4166d5fc29a4e13ce98a1d8198f24913976cd2e8eaada1416fc46269efc1637221be2d22a2df342dfc623df82194d0e987a8bf286ed74d8411f3d9e1c0e14d05c680122896d8a92b391d1a80294471246b23d3c358688700b424a75e7f0ccd154c91be4a26a97bc816fb5f4fcc04a07089422fa17ae8eb63af96f05e9ed8a0e1afb062290fb93350ebf4c96e1c6e40d6a1e0c29bd0d66f62a020e19d4451f113826ef1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x961c888210ef8ea88aa320a03f06ab9462adc4bd":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x961c888210ef8ea88aa320a03f06ab9462adc4bd"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000023c75759068b726a00000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010418e6bd5d9e908a109a9b1f1bf1aada71abe755dd34ef70798ad2fb847805325d1ce2a617f3d6d4670bbd20ef26fb9b4ea1e174f88ddb37c9af35dda93e72af9e1c2357c721e49fc57d5b1fd4e0277fe69ced86184a5f541164c154cbac871f70b4166d5fc29a4e13ce98a1d8198f24913976cd2e8eaada1416fc46269efc1637221be2d22a2df342dfc623df82194d0e987a8bf286ed74d8411f3d9e1c0e14d05c680122896d8a92b391d1a80294471246b23d3c358688700b424a75e7f0ccd154c91be4a26a97bc816fb5f4fcc04a07089422fa17ae8eb63af96f05e9ed8a0e1afb062290fb93350ebf4c96e1c6e40d6a1e0c29bd0d66f62a020e19d4451f113826ef1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x961c888210ef8ea88aa320a03f06ab9462adc4bd"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000023c75759068b726a00000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010418e6bd5d9e908a109a9b1f1bf1aada71abe755dd34ef70798ad2fb847805325d1ce2a617f3d6d4670bbd20ef26fb9b4ea1e174f88ddb37c9af35dda93e72af9e1c2357c721e49fc57d5b1fd4e0277fe69ced86184a5f541164c154cbac871f70b4166d5fc29a4e13ce98a1d8198f24913976cd2e8eaada1416fc46269efc1637221be2d22a2df342dfc623df82194d0e987a8bf286ed74d8411f3d9e1c0e14d05c680122896d8a92b391d1a80294471246b23d3c358688700b424a75e7f0ccd154c91be4a26a97bc816fb5f4fcc04a07089422fa17ae8eb63af96f05e9ed8a0e1afb062290fb93350ebf4c96e1c6e40d6a1e0c29bd0d66f62a020e19d4451f113826ef1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x961c888210ef8ea88aa320a03f06ab9462adc4bd":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x961c888210ef8ea88aa320a03f06ab9462adc4bd"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000656f4034ff5816e70a6c25436f167554685f4c9a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x961c888210ef8ea88aa320a03f06ab9462adc4bd"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x961c888210ef8ea88aa320a03f06ab9462adc4bd"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000656f4034ff5816e70a6c25436f167554685f4c9a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x1f9840a85d5af5bf1d1762f925bdaddc4201f984"
  fn: "balanceOf(address)(uint256)"
  args: ["0x961c888210ef8ea88aa320a03f06ab9462adc4bd"]
  is: 55189008602692821778432
  says: "and 55,189 UNI"
  for: [what, notes]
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

This Safe runs any transaction that four of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 660 ETH and 55,189 UNI.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x961c888210ef8ea88aa320a03f06ab9462adc4bd#readProxyContract) needs four of its six owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0x961c888210ef8ea88aa320a03f06ab9462adc4bd) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x961c888210ef8ea88aa320a03f06ab9462adc4bd: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 660.00 ETH + 4 priced tokens = $1,497,324
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: ETH $1.0M, UNI $251k, SKY $135k, AAVE $95k; $1.5M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
