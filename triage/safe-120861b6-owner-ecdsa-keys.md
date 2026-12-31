---
id: safe-120861b6-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-7 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x120861b67b8a8e2f737d58922e04440f51e53c84"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x120861b67b8a8e2f737d58922e04440f51e53c84#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 392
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
  says: owner changes need a Safe transaction, so three owners approve them
  for: [action, justification]
- id: threshold
  call: "0x120861b67b8a8e2f737d58922e04440f51e53c84"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x120861b67b8a8e2f737d58922e04440f51e53c84"
  fn: "getOwners()(address[])"
  is: ["0x1f05480fab2cd3b54229e196a966125dba5d2eb8", "0x603c53e191c035d1a29696f31870dec924e384eb", "0xd11362e062312e18aa9359c70d0c99e1ec16d213", "0x7738668d7d75f1335298a4814d8106e12c702870", "0xb21354871a0c974aa04e837a7a92321b11b26d4f", "0xd1a42db8d5c35efe0caa6ea9bd54330460ca3962", "0xeca7590a603a79364f1283e474c65cbc4a24bc2a"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x1f05480fab2cd3b54229e196a966125dba5d2eb8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x603c53e191c035d1a29696f31870dec924e384eb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xd11362e062312e18aa9359c70d0c99e1ec16d213"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x7738668d7d75f1335298a4814d8106e12c702870"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xb21354871a0c974aa04e837a7a92321b11b26d4f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xd1a42db8d5c35efe0caa6ea9bd54330460ca3962"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xeca7590a603a79364f1283e474c65cbc4a24bc2a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6-need
  call: "0xd1a42db8d5c35efe0caa6ea9bd54330460ca3962"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: version
  call: "0x120861b67b8a8e2f737d58922e04440f51e53c84"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x120861b67b8a8e2f737d58922e04440f51e53c84"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x120861b67b8a8e2f737d58922e04440f51e53c84"
  fn: "nonce()(uint256)"
  is: 40
  says: "the Safe has run 40 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x120861b67b8a8e2f737d58922e04440f51e53c84"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x120861b67b8a8e2f737d58922e04440f51e53c84"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x35fa164735182de50811e8e2e824cfb9b6118ac2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x120861b67b8a8e2f737d58922e04440f51e53c84"]
  is: 6190596205989483958954
  says: "the Safe holds 6,191 eETH"
  for: [what, evidence-3]
- id: taken
  call: "0x120861b67b8a8e2f737d58922e04440f51e53c84"
  data: "0x6a76120200000000000000000000000035fa164735182de50811e8e2e824cfb9b6118ac20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000014f97c7d229bc1ed2aa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c343653101ed46a4c3a01bdc7e221249bbd16356db20a8c2d04960a103e43845491dd02ce5b0f0c8f6eb26ac10f7583cacc88bcb6c1dcb359fd079faab4bb087d81c879dc4120156284e230c12ef6bcbca3d5c62f2548c09f7d8a1dbf3b1bbc45c6359f4a5031e89a0c4cb1eeadc84fc0322bbc747940586e99cec9592cbfae669381bf2e0490d569fd9ffc7f98b651badfd7d67161c8d0ca981e5f129b564b6fbb87900cefd644d9bc2d90f572f574b3cee57a3ced31f00b5299a07bda117baa79af71b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x120861b67b8a8e2f737d58922e04440f51e53c84":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the eETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x120861b67b8a8e2f737d58922e04440f51e53c84"
  data: "0x6a76120200000000000000000000000035fa164735182de50811e8e2e824cfb9b6118ac20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000014f97c7d229bc1ed2aa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c343653101ed46a4c3a01bdc7e221249bbd16356db20a8c2d04960a103e43845491dd02ce5b0f0c8f6eb26ac10f7583cacc88bcb6c1dcb359fd079faab4bb087d81c879dc4120156284e230c12ef6bcbca3d5c62f2548c09f7d8a1dbf3b1bbc45c6359f4a5031e89a0c4cb1eeadc84fc0322bbc747940586e99cec9592cbfae669381bf2e0490d569fd9ffc7f98b651badfd7d67161c8d0ca981e5f129b564b6fbb87900cefd644d9bc2d90f572f574b3cee57a3ced31f00b5299a07bda117baa79af71b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x120861b67b8a8e2f737d58922e04440f51e53c84"
  data: "0x6a76120200000000000000000000000035fa164735182de50811e8e2e824cfb9b6118ac20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000014f97c7d229bc1ed2aa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c343653101ed46a4c3a01bdc7e221249bbd16356db20a8c2d04960a103e43845491dd02ce5b0f0c8f6eb26ac10f7583cacc88bcb6c1dcb359fd079faab4bb087d81c879dc4120156284e230c12ef6bcbca3d5c62f2548c09f7d8a1dbf3b1bbc45c6359f4a5031e89a0c4cb1eeadc84fc0322bbc747940586e99cec9592cbfae669381bf2e0490d569fd9ffc7f98b651badfd7d67161c8d0ca981e5f129b564b6fbb87900cefd644d9bc2d90f572f574b3cee57a3ced31f00b5299a07bda117baa79af71b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x120861b67b8a8e2f737d58922e04440f51e53c84":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x120861b67b8a8e2f737d58922e04440f51e53c84"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001f05480fab2cd3b54229e196a966125dba5d2eb8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x120861b67b8a8e2f737d58922e04440f51e53c84"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x120861b67b8a8e2f737d58922e04440f51e53c84"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001f05480fab2cd3b54229e196a966125dba5d2eb8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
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

This Safe runs any transaction that three of its seven owners sign. Six owners are ECDSA keys, and one is itself a Safe. A quantum attacker who derives three of them can take all it holds, above all 6,191 eETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x120861b67b8a8e2f737d58922e04440f51e53c84#readProxyContract) needs three of its seven owners; six are keys and one is itself a Safe.
- In a simulation, three test keys in the owners' places make the Safe send all its [eETH](https://etherscan.io/address/0x35fa164735182de50811e8e2e824cfb9b6118ac2?a=0x120861b67b8a8e2f737d58922e04440f51e53c84) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x120861b67b8a8e2f737d58922e04440f51e53c84: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.26 ETH + 1 priced token = $392
- An owner that is itself a Safe is not needed for the attack: the plain keys are enough. Its own owners have to swap their keys too, or the owners replace it.
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $9,496,375 at the block, by those protocols' own prices.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
