---
id: safeproxy-10ea844d-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 5048786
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
  call: "0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219"
  fn: "getOwners()(address[])"
  is: ["0x5b65eda12e5a9060a63e0a3ba3534af875a7bc33", "0x42666c3fc057371d4b59b2e3fe920be7f57f4ade", "0xc5c87d2595c8530838e8e5de6a0b06fde0c49642", "0x8e41079346bfe5c3c7a73555ec2301af5bff4af1", "0x9a851b98ccc0b3883425cc49a26aaaed98db12e0"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x5b65eda12e5a9060a63e0a3ba3534af875a7bc33"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x42666c3fc057371d4b59b2e3fe920be7f57f4ade"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xc5c87d2595c8530838e8e5de6a0b06fde0c49642"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x8e41079346bfe5c3c7a73555ec2301af5bff4af1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x9a851b98ccc0b3883425cc49a26aaaed98db12e0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219"
  fn: "nonce()(uint256)"
  is: 24
  says: "the Safe has run 24 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x23878914efe38d27c4d67ab83ed1b93a74d4086a"
  fn: "balanceOf(address)(uint256)"
  args: ["0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219"]
  is: 3037040066766
  says: "the Safe holds 3,037,040 aEthUSDT"
  for: [what, evidence-3]
- id: taken
  call: "0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219"
  data: "0x6a76120200000000000000000000000023878914efe38d27c4d67ab83ed1b93a74d4086a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002c31db1c0ce0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3b142b37c09f43042943ef8d351eea5e812296c9de1ec993b91c0d5716a6af2e46ac0f2b40fdaef42feeed5ca8ef9ff1f3bccd7b88d26735d60d4da6902919df71c9d09baf60788451901d874650f587867d823941c69c8d1ae20bdd1d5b7e9aba822b8006159de244aff0f06e31aacf89fba693f3477848b9f3b6e455bde4890a51c13f15cc88dc531696f3891a91f583aad165280f0aa9ffe4c39256be3be0ebad10dbc8e8fa65f15a11997203dad3f2d86f19ee9d2f6760856d55e30fd1abf963c1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the aEthUSDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219"
  data: "0x6a76120200000000000000000000000023878914efe38d27c4d67ab83ed1b93a74d4086a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002c31db1c0ce0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3b142b37c09f43042943ef8d351eea5e812296c9de1ec993b91c0d5716a6af2e46ac0f2b40fdaef42feeed5ca8ef9ff1f3bccd7b88d26735d60d4da6902919df71c9d09baf60788451901d874650f587867d823941c69c8d1ae20bdd1d5b7e9aba822b8006159de244aff0f06e31aacf89fba693f3477848b9f3b6e455bde4890a51c13f15cc88dc531696f3891a91f583aad165280f0aa9ffe4c39256be3be0ebad10dbc8e8fa65f15a11997203dad3f2d86f19ee9d2f6760856d55e30fd1abf963c1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219"
  data: "0x6a76120200000000000000000000000023878914efe38d27c4d67ab83ed1b93a74d4086a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002c31db1c0ce0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3b142b37c09f43042943ef8d351eea5e812296c9de1ec993b91c0d5716a6af2e46ac0f2b40fdaef42feeed5ca8ef9ff1f3bccd7b88d26735d60d4da6902919df71c9d09baf60788451901d874650f587867d823941c69c8d1ae20bdd1d5b7e9aba822b8006159de244aff0f06e31aacf89fba693f3477848b9f3b6e455bde4890a51c13f15cc88dc531696f3891a91f583aad165280f0aa9ffe4c39256be3be0ebad10dbc8e8fa65f15a11997203dad3f2d86f19ee9d2f6760856d55e30fd1abf963c1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005b65eda12e5a9060a63e0a3ba3534af875a7bc33000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005b65eda12e5a9060a63e0a3ba3534af875a7bc33000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219"]
  is: 2015275076335
  says: "the Safe holds 2,015,275 aEthUSDC"
  for: [what, notes]
- id: taken-2
  call: "0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000000000000001d537c14aef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3a9d36b1368c4d8c80e1f1c4b551d0acb7c06d68b966fc16736ce38692926a68537a140d8332eb8accdc5e4664dae4f400171a9d1697fcdfc3d08b553acccfb481c2d61c6ce48bc53d08fa15076d9126a2c980262d64347538f0563e0c538af723401b1c08a1c8234629cd798d894f52bad787b83466ca85c359d27b72eabd1de421cf4af6fea87835583049413947d384442f666c9493ec621dd7d7e80360c4aa93a320d3fbd921864bcbb746ad89089aa284d60472f59cdae0327058757c5f693fa1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 2,015,275 aEthUSDC to a stranger"
  for: [what, notes]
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

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 3,037,040 aEthUSDT and 2,015,275 aEthUSDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [aEthUSDT](https://etherscan.io/address/0x23878914efe38d27c4d67ab83ed1b93a74d4086a?a=0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x10ea844d1e8d484b066bd2fd7e6c5973ff76b219: verified, name SafeProxy
- value at block 26,738,500: 0.00 ETH + 1 priced token = $5,048,786, of it $5,048,786 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 3,037,040 aEthUSDT ($3.0M), 2,015,275 aEthUSDC ($2.0M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
