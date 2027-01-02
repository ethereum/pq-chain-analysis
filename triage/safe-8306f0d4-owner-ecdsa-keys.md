---
id: safe-8306f0d4-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys, the sender's among them, move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x8306f0d46db5cc6e8a2fc983fd048feed65040a2"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8306f0d46db5cc6e8a2fc983fd048feed65040a2#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1998020
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner for a post-quantum signer contract, and list a post-quantum account as the sender in the guard."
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
  call: "0x8306f0d46db5cc6e8a2fc983fd048feed65040a2"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x8306f0d46db5cc6e8a2fc983fd048feed65040a2"
  fn: "getOwners()(address[])"
  is: ["0x99b179139a30fc95d844b2c652c373237a636f2e", "0x0f8c9129686d92cff67a21f76bb0fc7d072b7c58", "0x200542073c955c455c800233f65282428b2e9fd7", "0xf9354ebddbcd644822035554733b5410474b5a88", "0xfa078f503a046d53c223305d4c2f698deadd048f"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x99b179139a30fc95d844b2c652c373237a636f2e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x0f8c9129686d92cff67a21f76bb0fc7d072b7c58"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x200542073c955c455c800233f65282428b2e9fd7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xf9354ebddbcd644822035554733b5410474b5a88"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xfa078f503a046d53c223305d4c2f698deadd048f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x8306f0d46db5cc6e8a2fc983fd048feed65040a2"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x8306f0d46db5cc6e8a2fc983fd048feed65040a2"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x8306f0d46db5cc6e8a2fc983fd048feed65040a2"
  fn: "nonce()(uint256)"
  is: 2
  says: "the Safe has run 2 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x8306f0d46db5cc6e8a2fc983fd048feed65040a2"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: guard
  storage: "0x8306f0d46db5cc6e8a2fc983fd048feed65040a2"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x000000000000000000000000a1dab7a6bf45a71f8814f4c789be796dd970c089"
  says: "a transaction guard is set, ExecutorsGuard"
  for: [what, action, notes]
- id: guard-sender
  call: "0xa1dab7a6bf45a71f8814f4c789be796dd970c089"
  fn: "executors(address)(address[])"
  args: ["0x8306f0d46db5cc6e8a2fc983fd048feed65040a2"]
  is: ["0x200542073c955c455c800233f65282428b2e9fd7"]
  says: "the guard lets only the owner 0x20054207 send transactions"
  for: [what, evidence-2, notes]
- id: guard-rule
  source: "0xa1dab7a6bf45a71f8814f4c789be796dd970c089"
  file: ExecutorsGuard.sol
  line: 942
  has: "require(_executors[msg.sender].contains(msgSender), \"SafeGuard: NotExecutor\");"
  says: "the guard refuses every other sender"
  for: [what, evidence-2, notes]
- id: other-sender
  call: "0x8306f0d46db5cc6e8a2fc983fd048feed65040a2"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001d1a94a20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000824a0fea8827a13b4b6c16a708cb1b24f66f3810a575b716ecd1e7c67e237ce39d0670217572934fc3b21afcaa08c00a6927ba9580927f9547b43817332768cff51b7172a675c6c65553cef1ba4321ea7ec76c27ebae8d8e6382afe41e8efe78c5ed19d6b4b08781484dc079ae75ba8b7d4e908ee474b82a94310f58447dd96037461b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8306f0d46db5cc6e8a2fc983fd048feed65040a2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "SafeGuard: NotExecutor"
  says: "the same signatures sent by another account are refused"
  for: [what, evidence-3, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8306f0d46db5cc6e8a2fc983fd048feed65040a2"]
  is: 2000000000000
  says: "the Safe holds 2,000,000 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0x8306f0d46db5cc6e8a2fc983fd048feed65040a2"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001d1a94a20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000824a0fea8827a13b4b6c16a708cb1b24f66f3810a575b716ecd1e7c67e237ce39d0670217572934fc3b21afcaa08c00a6927ba9580927f9547b43817332768cff51b7172a675c6c65553cef1ba4321ea7ec76c27ebae8d8e6382afe41e8efe78c5ed19d6b4b08781484dc079ae75ba8b7d4e908ee474b82a94310f58447dd96037461b000000000000000000000000000000000000000000000000000000000000"
  from: "0x200542073c955c455c800233f65282428b2e9fd7"
  override:
    "0x8306f0d46db5cc6e8a2fc983fd048feed65040a2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x8306f0d46db5cc6e8a2fc983fd048feed65040a2"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001d1a94a20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000824a0fea8827a13b4b6c16a708cb1b24f66f3810a575b716ecd1e7c67e237ce39d0670217572934fc3b21afcaa08c00a6927ba9580927f9547b43817332768cff51b7172a675c6c65553cef1ba4321ea7ec76c27ebae8d8e6382afe41e8efe78c5ed19d6b4b08781484dc079ae75ba8b7d4e908ee474b82a94310f58447dd96037461b000000000000000000000000000000000000000000000000000000000000"
  from: "0x200542073c955c455c800233f65282428b2e9fd7"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x8306f0d46db5cc6e8a2fc983fd048feed65040a2"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001d1a94a20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000824a0fea8827a13b4b6c16a708cb1b24f66f3810a575b716ecd1e7c67e237ce39d0670217572934fc3b21afcaa08c00a6927ba9580927f9547b43817332768cff51b7172a675c6c65553cef1ba4321ea7ec76c27ebae8d8e6382afe41e8efe78c5ed19d6b4b08781484dc079ae75ba8b7d4e908ee474b82a94310f58447dd96037461b000000000000000000000000000000000000000000000000000000000000"
  from: "0x200542073c955c455c800233f65282428b2e9fd7"
  override:
    "0x8306f0d46db5cc6e8a2fc983fd048feed65040a2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x8306f0d46db5cc6e8a2fc983fd048feed65040a2"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000099b179139a30fc95d844b2c652c373237a636f2e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x8306f0d46db5cc6e8a2fc983fd048feed65040a2"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x8306f0d46db5cc6e8a2fc983fd048feed65040a2"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000099b179139a30fc95d844b2c652c373237a636f2e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/051de587b0ab9f9f1426e62d636b087b163929cf/safe-cards/whose/group-b1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that two of its five owners sign and the owner 0x20054207 sends. All owners are ECDSA keys. A quantum attacker who derives that owner's key and one more can take all it holds, above all 2,000,000 USDT.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x8306f0d46db5cc6e8a2fc983fd048feed65040a2#readProxyContract) needs two of its five owners; its [guard](https://etherscan.io/address/0xa1dab7a6bf45a71f8814f4c789be796dd970c089#code) also wants one owner, 0x20054207, to send it. All are ECDSA keys.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x8306f0d46db5cc6e8a2fc983fd048feed65040a2) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x8306f0d46db5cc6e8a2fc983fd048feed65040a2: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $1,998,020
- No module is enabled. The guard only asks who sends the transaction: the owner 0x20054207. The run sends it from there. The owners can change the list, and the sender is one of the two keys.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: USDT $2.00M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x9158e39d ($2.0M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
