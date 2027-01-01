---
id: safe-6ea84b5b-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-9 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x6ea84b5b15e601c269877cc51613a0adf85c0940"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6ea84b5b15e601c269877cc51613a0adf85c0940#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1267273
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
  call: "0x6ea84b5b15e601c269877cc51613a0adf85c0940"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x6ea84b5b15e601c269877cc51613a0adf85c0940"
  fn: "getOwners()(address[])"
  is: ["0x1758a49a4d4848a8aea4c606350a8c76320add12", "0x988b50e4efac63036aeaed13b3446edb7cb39e5f", "0x323e49f5ecd275948f05e507fe6d865a36eaed35", "0xfa69bc52337c7b9331f53349a8f71bd9e5acb315", "0x9caffe5415b1bb0112ed9b4d37ad043556f95b24", "0x5958fe6f1ac6217e7935e705ca27373cf9608aa8", "0xad0484af2222019c30ac0e1b81ed14bf6d3cab69", "0x6f6d4d2981a5aba91ade4d257ec1cc53193315c4", "0x75e465cfd55ac082ee608b4d61863b3619797e70"]
  says: "the nine owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x1758a49a4d4848a8aea4c606350a8c76320add12"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x988b50e4efac63036aeaed13b3446edb7cb39e5f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x323e49f5ecd275948f05e507fe6d865a36eaed35"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xfa69bc52337c7b9331f53349a8f71bd9e5acb315"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x9caffe5415b1bb0112ed9b4d37ad043556f95b24"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x5958fe6f1ac6217e7935e705ca27373cf9608aa8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xad0484af2222019c30ac0e1b81ed14bf6d3cab69"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x6f6d4d2981a5aba91ade4d257ec1cc53193315c4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0x75e465cfd55ac082ee608b4d61863b3619797e70"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x6ea84b5b15e601c269877cc51613a0adf85c0940"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x6ea84b5b15e601c269877cc51613a0adf85c0940"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x6ea84b5b15e601c269877cc51613a0adf85c0940"
  fn: "nonce()(uint256)"
  is: 25
  says: "the Safe has run 25 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x6ea84b5b15e601c269877cc51613a0adf85c0940"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x6ea84b5b15e601c269877cc51613a0adf85c0940"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6ea84b5b15e601c269877cc51613a0adf85c0940"]
  is: 1268528868504
  says: "the Safe holds 1,268,529 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0x6ea84b5b15e601c269877cc51613a0adf85c0940"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001275a366c980000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001045fa52a52704697c084f9607171552e46bd2951cfc8c92718a4c07cd70baaf87261ed4ad34e66b0ce003377298a43c1a6b49578a2acbded35a5a0db7e3e9555bd1b11ae10138913c6c4f43f5205c01acf64088821b3e309971028c1f11b0b69cf945222db39553d87a2da3fc3b143e77ca801e1f8be316a738e22e1550c8875dc591b83ac7268e2d3970c0a7b6c83dfcf60724cebd4f8c4a9bf1a651443dcb37e3180120645986fe81524461e18b2eb6c1fec8ba6cdf65cbb6496095795461e8834801bf549ecea813a52663c8d6a4e54b8d7b466f8edab13aa39a10e0cd8ee1475fd6f4e9d2339847b1d402309c1c1571007c8d2925309667df95739a40d9033b05be91c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6ea84b5b15e601c269877cc51613a0adf85c0940":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x6ea84b5b15e601c269877cc51613a0adf85c0940"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001275a366c980000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001045fa52a52704697c084f9607171552e46bd2951cfc8c92718a4c07cd70baaf87261ed4ad34e66b0ce003377298a43c1a6b49578a2acbded35a5a0db7e3e9555bd1b11ae10138913c6c4f43f5205c01acf64088821b3e309971028c1f11b0b69cf945222db39553d87a2da3fc3b143e77ca801e1f8be316a738e22e1550c8875dc591b83ac7268e2d3970c0a7b6c83dfcf60724cebd4f8c4a9bf1a651443dcb37e3180120645986fe81524461e18b2eb6c1fec8ba6cdf65cbb6496095795461e8834801bf549ecea813a52663c8d6a4e54b8d7b466f8edab13aa39a10e0cd8ee1475fd6f4e9d2339847b1d402309c1c1571007c8d2925309667df95739a40d9033b05be91c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x6ea84b5b15e601c269877cc51613a0adf85c0940"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001275a366c980000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001045fa52a52704697c084f9607171552e46bd2951cfc8c92718a4c07cd70baaf87261ed4ad34e66b0ce003377298a43c1a6b49578a2acbded35a5a0db7e3e9555bd1b11ae10138913c6c4f43f5205c01acf64088821b3e309971028c1f11b0b69cf945222db39553d87a2da3fc3b143e77ca801e1f8be316a738e22e1550c8875dc591b83ac7268e2d3970c0a7b6c83dfcf60724cebd4f8c4a9bf1a651443dcb37e3180120645986fe81524461e18b2eb6c1fec8ba6cdf65cbb6496095795461e8834801bf549ecea813a52663c8d6a4e54b8d7b466f8edab13aa39a10e0cd8ee1475fd6f4e9d2339847b1d402309c1c1571007c8d2925309667df95739a40d9033b05be91c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6ea84b5b15e601c269877cc51613a0adf85c0940":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x6ea84b5b15e601c269877cc51613a0adf85c0940"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001758a49a4d4848a8aea4c606350a8c76320add12000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x6ea84b5b15e601c269877cc51613a0adf85c0940"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x6ea84b5b15e601c269877cc51613a0adf85c0940"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001758a49a4d4848a8aea4c606350a8c76320add12000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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

This Safe runs any transaction that four of its nine owners sign. All nine owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 1,268,529 USDT.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x6ea84b5b15e601c269877cc51613a0adf85c0940#readProxyContract) needs four of its nine owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x6ea84b5b15e601c269877cc51613a0adf85c0940) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify and Etherscan (a Similar Match only) for 0x6ea84b5b15e601c269877cc51613a0adf85c0940: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $1,267,273
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDT $1.3M; $1.3M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
