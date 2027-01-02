---
id: safe-89ab9241-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can mint BTW without limit"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys give any order, minting too; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  name: "Safe"
  project: bitway
  label:
  code: verified
  code_url: https://etherscan.io/address/0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Replace each ECDSA owner with a post-quantum signer contract (swapOwner), and put a delay before minting."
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
  call: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  fn: "getOwners()(address[])"
  is: ["0x87dc0e03e7ac509cd4500b18a3d104be1c9b1383", "0x7c86f7fe5843c226b7c7878656ea70d34ba8e37c", "0x7d455713a6e14967fa145c7f5204122aebfd9256"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x87dc0e03e7ac509cd4500b18a3d104be1c9b1383"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x7c86f7fe5843c226b7c7878656ea70d34ba8e37c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x7d455713a6e14967fa145c7f5204122aebfd9256"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-1-sent
  nonce: "0x87dc0e03e7ac509cd4500b18a3d104be1c9b1383"
  is: 8
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: owner-2-sent
  nonce: "0x7c86f7fe5843c226b7c7878656ea70d34ba8e37c"
  is: 8
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: owner-3-sent
  nonce: "0x7d455713a6e14967fa145c7f5204122aebfd9256"
  is: 37
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: version
  call: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  fn: "nonce()(uint256)"
  is: 5
  says: "the Safe has run 5 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"]
  is: 1000100000000000
  says: "the Safe holds 0.001 ETH"
  for: [notes]
- id: taken
  call: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000038d95ed3d680000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000828703adb5c82509f2946eba6c0064173710f577f6e1fece49a7d0c9d13ff023bc646801676363487d443b74e1d0c5ed564287a5a02c118ab561d7bde6b1c953951cc79a4a8fdae8b50a501b4aa643be1001c9c94630d4dc799246f37d506e99525e242a826212d3891cba6c5064541d874337ddf70ec231f787c23475374739cd651c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [notes]
- id: refused
  call: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000038d95ed3d680000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000828703adb5c82509f2946eba6c0064173710f577f6e1fece49a7d0c9d13ff023bc646801676363487d443b74e1d0c5ed564287a5a02c118ab561d7bde6b1c953951cc79a4a8fdae8b50a501b4aa643be1001c9c94630d4dc799246f37d506e99525e242a826212d3891cba6c5064541d874337ddf70ec231f787c23475374739cd651c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [notes]
- id: one-short
  call: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000038d95ed3d680000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000828703adb5c82509f2946eba6c0064173710f577f6e1fece49a7d0c9d13ff023bc646801676363487d443b74e1d0c5ed564287a5a02c118ab561d7bde6b1c953951cc79a4a8fdae8b50a501b4aa643be1001c9c94630d4dc799246f37d506e99525e242a826212d3891cba6c5064541d874337ddf70ec231f787c23475374739cd651c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [notes]
- id: swap-run
  call: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000087dc0e03e7ac509cd4500b18a3d104be1c9b1383000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000087dc0e03e7ac509cd4500b18a3d104be1c9b1383000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: token-owner
  call: "0x3a63de3572c69a1307ff08394f3ee7702c16d25d"
  fn: "owner()(address)"
  is: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  says: "the Safe owns BTW"
  for: [what, evidence-2, project, justification, notes]
- id: token-name
  call: "0x3a63de3572c69a1307ff08394f3ee7702c16d25d"
  fn: "name()(string)"
  is: "Bitway Token"
  says: "the token is Bitway's"
  for: [what, project]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x3a63de3572c69a1307ff08394f3ee7702c16d25d"]
  is: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  says: "LayerZero lets this Safe set BTW's verifiers"
  for: [what, evidence-2, notes]
- id: supply
  call: "0x3a63de3572c69a1307ff08394f3ee7702c16d25d"
  fn: "totalSupply()(uint256)"
  is: 7291863941502932000000000000
  says: "there are 7,291,863,942 BTW"
  for: [notes]
- id: eth-from
  tx: "0xc9e5a279e5b84762a1f7a0752d83a4bb641bc52472283f43b053547e098519be"
  to: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  ok: true
  says: "where the 0.001 ETH came from"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0edc5d8519df4f0545be6c000c0485d469494a6f/token-controllers/five/run.txt"
  says: "the run on a fork: the forged keys mint 1 billion BTW, and one key fewer does nothing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0edc5d8519df4f0545be6c000c0485d469494a6f/token-controllers/five/Ctrl.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0edc5d8519df4f0545be6c000c0485d469494a6f/token-controllers/five/README.md"
  says: "the supply, its price or why there is none, and the path step by step"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [bitwayoft-3a63de35-dvn-mint]
---

## What happens

This Safe owns the token BTW and obeys two of its three owners, all ECDSA keys. BTW is minted when LayerZero's verifiers approve a message from another chain. A quantum attacker who derives two of the keys can at once make himself the only verifier, and then mint any amount of BTW.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f#readProxyContract) needs two of its three owners, none with code. [BTW](https://etherscan.io/address/0x3a63de3572c69a1307ff08394f3ee7702c16d25d#readContract) names it as its owner, and [LayerZero](https://etherscan.io/address/0x1a44076050125825900e736c501f859c50fe728c#readContract) lets it choose the verifiers.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/0edc5d8519df4f0545be6c000c0485d469494a6f/token-controllers/five/run.txt), two test keys in the owners' places switch the verifiers, and one message mints 1 billion BTW. With the real owners, or one key fewer, the Safe refuses.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- `value.usd` is $2: the Safe itself holds 0.001 ETH. 99.99% of it came from the account that also funded the one that created BTW, so `whose` is `operator`. **The tokens it can mint are not held and not counted.** Holders could lose up to the token's supply, 7,291,863,942 BTW. No price is given: the liquidity found on BTW's home chain was about $89,000, so a market price says little.
- The same way is named on bitwayoft-3a63de35-dvn-mint, together with what made-up BTW redeem on BNB Chain, where 7.29 billion are locked. That money is on that card only.
- No timelock and no second account on the path, and the Safe has no module and no guard.
- All three owners have sent transactions, so their public keys are known.
- The run sets test keys in the owners' places and changes nothing else; the message itself needs no other key, because the attacker is then the only verifier.

### History

- 2027-01-02: written from the run on the token it controls (#7194).
