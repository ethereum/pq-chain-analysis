---
id: safe-bf87d924-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xbf87d9244cd8e4d9f49d3b6016f784493b199b36"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbf87d9244cd8e4d9f49d3b6016f784493b199b36#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 15456700
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes32,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 147
  has: checkSignatures(msg.sender, txHash, signatures);
  says: execTransaction checks the owners' signatures over the transaction hash
  for: [what, justification]
- id: exec-call
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 180
  has: success = execute(to, value, data, operation,
  says: then it executes whatever call or delegatecall the owners signed
  for: [what, justification]
- id: ecdsa
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 336
  has: currentOwner = ecrecover(dataHash, uint8(v), r, s);
  says: an owner's signature is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ethsign
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 332
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign signature is recovered with ECDSA too
  for: [evidence-1, notes]
- id: isowner
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 338
  has: owners[currentOwner] == address(0)
  says: each recovered or named address must be an owner
  for: [what, evidence-1, justification]
- id: approve
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 328
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0)
  says: an owner also counts if it sends the transaction or approved the hash on-chain
  for: [notes]
- id: erc1271
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 270
  has: ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes32,bytes) with the full signature
  for: [action, justification, notes]
- id: magic
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 7
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x1626ba7e;
  says: the answer it wants is the final ERC-1271 magic value
  for: [action, notes]
- id: magic-code
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 631626ba7e
  says: the singleton's code holds the final ERC-1271 selector
  for: [action, notes]
- id: legacy-absent
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 20c13b0b
  absent: true
  says: the singleton's code does not hold the legacy isValidSignature(bytes,bytes) value
  for: [action, notes]
- id: swap
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  lines:
  - 90
  - 102
  has: owners[newOwner] = owners[oldOwner]; owners[prevOwner] = newOwner; owners[oldOwner] = address(0);
  says: swapOwner puts a new owner in place of an old one
  for: [action, justification]
- id: swap-auth
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  line: 90
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized
  says: swapOwner is authorized only
  for: [action]
- id: self
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/common/SelfAuthorized.sol
  line: 12
  has: if (msg.sender != address(this)) revertWithError("GS031");
  says: authorized functions run only when the Safe calls itself, that is through an owner-approved transaction
  for: [action, justification]
- id: threshold
  call: "0xbf87d9244cd8e4d9f49d3b6016f784493b199b36"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xbf87d9244cd8e4d9f49d3b6016f784493b199b36"
  fn: "getOwners()(address[])"
  is: ["0xbb793089e953bce7cb7028263a73fdbdfb26f009", "0x948bb396d24b0ec4bb9aa2247a0d5feac9c41a91", "0xc74f13825203ad797ad5c0caddb5a10c3e30b34d", "0xefa9c131ea03db9d9cc3681e809d66507d8ae39c"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xbb793089e953bce7cb7028263a73fdbdfb26f009"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x948bb396d24b0ec4bb9aa2247a0d5feac9c41a91"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xc74f13825203ad797ad5c0caddb5a10c3e30b34d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xefa9c131ea03db9d9cc3681e809d66507d8ae39c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-1-need
  call: "0xbb793089e953bce7cb7028263a73fdbdfb26f009"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: version
  call: "0xbf87d9244cd8e4d9f49d3b6016f784493b199b36"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0xbf87d9244cd8e4d9f49d3b6016f784493b199b36"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xbf87d9244cd8e4d9f49d3b6016f784493b199b36"
  fn: "nonce()(uint256)"
  is: 281
  says: "the Safe has run 281 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xbf87d9244cd8e4d9f49d3b6016f784493b199b36"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xbf87d9244cd8e4d9f49d3b6016f784493b199b36"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xb576765fb15505433af24fee2c0325895c559fb2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbf87d9244cd8e4d9f49d3b6016f784493b199b36"]
  is: 4980481742324845994277363
  says: "the Safe holds 4,980,482 senPYUSDmain"
  for: [what, evidence-3]
- id: taken
  call: "0xbf87d9244cd8e4d9f49d3b6016f784493b199b36"
  data: "0x6a761202000000000000000000000000b576765fb15505433af24fee2c0325895c559fb20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000041ea874ccf93ff4d379f30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38c0d94736580ed0a4d84a5b0f5bae17c729c9ccc76703409ad7ab98edafbb53f38d1b328ab1d4ed09261bc6907fa161803956750aea8189e3f6ddbbfd4bc1d851be9666df88d0de44bd1ac6cd53e6afb07090bbef2de85dec4bf135710288aa96e295027a481e13decd85a4f86ba3ef8b526852ecaa4aa8a3d416d00e3a8e9e6121c784d9f7af455c3fe0415ac002e2fab2453d82c9c594c83ed30e382cf9595fe2b25872e4eb4bfce8443ad1acb93588813a944d10f360059fda550cf54d491c83e1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbf87d9244cd8e4d9f49d3b6016f784493b199b36":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the senPYUSDmain to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xbf87d9244cd8e4d9f49d3b6016f784493b199b36"
  data: "0x6a761202000000000000000000000000b576765fb15505433af24fee2c0325895c559fb20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000041ea874ccf93ff4d379f30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38c0d94736580ed0a4d84a5b0f5bae17c729c9ccc76703409ad7ab98edafbb53f38d1b328ab1d4ed09261bc6907fa161803956750aea8189e3f6ddbbfd4bc1d851be9666df88d0de44bd1ac6cd53e6afb07090bbef2de85dec4bf135710288aa96e295027a481e13decd85a4f86ba3ef8b526852ecaa4aa8a3d416d00e3a8e9e6121c784d9f7af455c3fe0415ac002e2fab2453d82c9c594c83ed30e382cf9595fe2b25872e4eb4bfce8443ad1acb93588813a944d10f360059fda550cf54d491c83e1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xbf87d9244cd8e4d9f49d3b6016f784493b199b36"
  data: "0x6a761202000000000000000000000000b576765fb15505433af24fee2c0325895c559fb20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000041ea874ccf93ff4d379f30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38c0d94736580ed0a4d84a5b0f5bae17c729c9ccc76703409ad7ab98edafbb53f38d1b328ab1d4ed09261bc6907fa161803956750aea8189e3f6ddbbfd4bc1d851be9666df88d0de44bd1ac6cd53e6afb07090bbef2de85dec4bf135710288aa96e295027a481e13decd85a4f86ba3ef8b526852ecaa4aa8a3d416d00e3a8e9e6121c784d9f7af455c3fe0415ac002e2fab2453d82c9c594c83ed30e382cf9595fe2b25872e4eb4bfce8443ad1acb93588813a944d10f360059fda550cf54d491c83e1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbf87d9244cd8e4d9f49d3b6016f784493b199b36":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xbf87d9244cd8e4d9f49d3b6016f784493b199b36"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bb793089e953bce7cb7028263a73fdbdfb26f009000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xbf87d9244cd8e4d9f49d3b6016f784493b199b36"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xbf87d9244cd8e4d9f49d3b6016f784493b199b36"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bb793089e953bce7cb7028263a73fdbdfb26f009000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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

This Safe runs any transaction that three of its four owners sign. Three owners are ECDSA keys, and one is itself a Safe. A quantum attacker who derives three of them can take all it holds, above all 4,980,482 senPYUSDmain.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xbf87d9244cd8e4d9f49d3b6016f784493b199b36#readProxyContract) needs three of its four owners; three are keys and one is itself a Safe.
- In a simulation, three test keys in the owners' places make the Safe send all its [senPYUSDmain](https://etherscan.io/address/0xb576765fb15505433af24fee2c0325895c559fb2?a=0xbf87d9244cd8e4d9f49d3b6016f784493b199b36) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xff51a5898e281db6dfc7855790607438df2ca44b
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xbf87d9244cd8e4d9f49d3b6016f784493b199b36: verified, name SafeProxy
- Sourcify for 0xff51a5898e281db6dfc7855790607438df2ca44b: verified, name Safe
- value at block 26,738,500: 0.02 ETH + 3 priced tokens = $15,456,700
- An owner that is itself a Safe is not needed for the attack: the plain keys are enough. Its own owners have to swap their keys too, or the owners replace it.
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $10,128,426 at the block, by those protocols' own prices.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
