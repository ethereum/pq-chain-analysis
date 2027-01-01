---
id: safeproxy-3e4cf109-owner-ecdsa-keys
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
  address: "0x3e4cf109bc992dfab580efe3779709fcb73da55c"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3e4cf109bc992dfab580efe3779709fcb73da55c#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2009254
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
  call: "0x3e4cf109bc992dfab580efe3779709fcb73da55c"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x3e4cf109bc992dfab580efe3779709fcb73da55c"
  fn: "getOwners()(address[])"
  is: ["0x04a2684a46934504a62bdf9947af166f01bf14f8", "0x8e7c469746c638e3d622202c35f7d982c46ce12a", "0x624182a4c9e85ebd9292ecfd73ebc7afe0f33200", "0xd929ff540680f067b6724a9f93ef686cfac5b502", "0x91e2304f860914348d7b1b1a91cf1cc3d3cf3211", "0x78e490e94b9cbb4c36bbe5b23b1351986ae323e9", "0x79908116a1b1d5590bff1f8f66d1c4da70428870", "0xe5c807e6d1483ebd8ccd9bdf66c07a9ae9c1d501", "0xcf27de5faf930b9630962748bce10c343200e507"]
  says: "the nine owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x04a2684a46934504a62bdf9947af166f01bf14f8"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x8e7c469746c638e3d622202c35f7d982c46ce12a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x624182a4c9e85ebd9292ecfd73ebc7afe0f33200"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xd929ff540680f067b6724a9f93ef686cfac5b502"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x91e2304f860914348d7b1b1a91cf1cc3d3cf3211"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x78e490e94b9cbb4c36bbe5b23b1351986ae323e9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x79908116a1b1d5590bff1f8f66d1c4da70428870"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0xe5c807e6d1483ebd8ccd9bdf66c07a9ae9c1d501"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0xcf27de5faf930b9630962748bce10c343200e507"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x3e4cf109bc992dfab580efe3779709fcb73da55c"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x3e4cf109bc992dfab580efe3779709fcb73da55c"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x3e4cf109bc992dfab580efe3779709fcb73da55c"
  fn: "nonce()(uint256)"
  is: 4
  says: "the Safe has run 4 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x3e4cf109bc992dfab580efe3779709fcb73da55c"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x3e4cf109bc992dfab580efe3779709fcb73da55c"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3e4cf109bc992dfab580efe3779709fcb73da55c"]
  is: 1951479991383
  says: "the Safe holds 1,951,480 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x3e4cf109bc992dfab580efe3779709fcb73da55c"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001c65d458c570000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001043c2c134d5a97a4f125c69d02ac9d34333a8bc3388dfe5e35513593913534edea28f027b0ba724cc466cd97307deb8d7d963597960aa4787f9c68fabcbff21ce01c158ede28c63871f41eaa465da3e1e8061b570029accec44bce0af0118f4a339f5a2ec4487d0385534d26b1b20a53c1011f21aedbdb1ad948cb2dc3a594814b6c1c92ab2341c1d317fa8e2b62ed9799c8c996584ae18abc32c56cb1e8a0c91fa0973c10767cfb2c773a82f84f2ed670e8a3e51d0bfff801271fd3a8c953541de0701c1eed618ebf0f9e7ede9d0b8704ab31246950b1ce99d4c70fd39951ea6fc7a0e54cf02ebabc6891f3031813e7517214677fd30549d612b21cd376ef71cb6d61db1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3e4cf109bc992dfab580efe3779709fcb73da55c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x3e4cf109bc992dfab580efe3779709fcb73da55c"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001c65d458c570000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001043c2c134d5a97a4f125c69d02ac9d34333a8bc3388dfe5e35513593913534edea28f027b0ba724cc466cd97307deb8d7d963597960aa4787f9c68fabcbff21ce01c158ede28c63871f41eaa465da3e1e8061b570029accec44bce0af0118f4a339f5a2ec4487d0385534d26b1b20a53c1011f21aedbdb1ad948cb2dc3a594814b6c1c92ab2341c1d317fa8e2b62ed9799c8c996584ae18abc32c56cb1e8a0c91fa0973c10767cfb2c773a82f84f2ed670e8a3e51d0bfff801271fd3a8c953541de0701c1eed618ebf0f9e7ede9d0b8704ab31246950b1ce99d4c70fd39951ea6fc7a0e54cf02ebabc6891f3031813e7517214677fd30549d612b21cd376ef71cb6d61db1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x3e4cf109bc992dfab580efe3779709fcb73da55c"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001c65d458c570000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001043c2c134d5a97a4f125c69d02ac9d34333a8bc3388dfe5e35513593913534edea28f027b0ba724cc466cd97307deb8d7d963597960aa4787f9c68fabcbff21ce01c158ede28c63871f41eaa465da3e1e8061b570029accec44bce0af0118f4a339f5a2ec4487d0385534d26b1b20a53c1011f21aedbdb1ad948cb2dc3a594814b6c1c92ab2341c1d317fa8e2b62ed9799c8c996584ae18abc32c56cb1e8a0c91fa0973c10767cfb2c773a82f84f2ed670e8a3e51d0bfff801271fd3a8c953541de0701c1eed618ebf0f9e7ede9d0b8704ab31246950b1ce99d4c70fd39951ea6fc7a0e54cf02ebabc6891f3031813e7517214677fd30549d612b21cd376ef71cb6d61db1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3e4cf109bc992dfab580efe3779709fcb73da55c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x3e4cf109bc992dfab580efe3779709fcb73da55c"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000004a2684a46934504a62bdf9947af166f01bf14f8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x3e4cf109bc992dfab580efe3779709fcb73da55c"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x3e4cf109bc992dfab580efe3779709fcb73da55c"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000004a2684a46934504a62bdf9947af166f01bf14f8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0x075a40ed069763a1f7cfaac646b96b2c14f8037a"
  fn: "getOwners()(address[])"
  is: ["0xd929ff540680f067b6724a9f93ef686cfac5b502", "0x624182a4c9e85ebd9292ecfd73ebc7afe0f33200", "0x8e7c469746c638e3d622202c35f7d982c46ce12a", "0x3558e39c0f5b570d37dc323080cfa219148baf18", "0xa860079df3d99fefae9be96e479973cca54ec5ed", "0x91e2304f860914348d7b1b1a91cf1cc3d3cf3211", "0x10b070b01284a1405faa3a633697547d3db2b38d", "0x22b6eb86dc704e34b4c729cfeab6caa4f57efee7", "0xd7dd9b2af7eacb2db2b62d12da17bea9ff07770b", "0xcf27de5faf930b9630962748bce10c343200e507", "0x43d74e7abcb65d69a1308e60fe7a1df909b6a762", "0x540a75bb12460a9d0db19e22df3f18a44d35c379", "0x04a2684a46934504a62bdf9947af166f01bf14f8", "0xe5c807e6d1483ebd8ccd9bdf66c07a9ae9c1d501"]
  says: "Safe 0x075a40ed has 7 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x075a40ed069763a1f7cfaac646b96b2c14f8037a"
  fn: "getThreshold()(uint256)"
  is: 7
  says: "and needs 7 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x075a40ed069763a1f7cfaac646b96b2c14f8037a"]
  is: 103631671672
  says: "what 0x075a40ed holds in USDC, the group's largest holding"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b43e62dd3c09942968a171383f9fbfe648720a85/safe-cards/whose/group-46d3-6.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafel2-075a40ed-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that four of its nine owners sign. All nine owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 1,951,480 USDC. Seven of the same keys also open one more Safe; the two hold about $4 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x3e4cf109bc992dfab580efe3779709fcb73da55c#readProxyContract) needs four of its nine owners; one of them carries an EIP-7702 delegation.
- In a simulation, four test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x3e4cf109bc992dfab580efe3779709fcb73da55c) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- Sourcify for 0x3e4cf109bc992dfab580efe3779709fcb73da55c: verified, name SafeProxy
- value at block 26,740,000: 4.25 ETH + 3 priced tokens = $2,009,254
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDC $2.0M, USDT $43k, WETH $9k, ETH $7k, FUEL $2k; $2.0M in all. `value.usd` counts only ETH and the tokens our tool prices.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0x075a40ed $2.1M. With this one's $2.0M, $4.2M in all.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0xd929ff54 paid in $1.9M; the owners took out nothing. No owner was ever removed. $1.9M of the $1.9M that the owners' side paid in had reached the payer from other accounts in the week before, the most from 0x95af9331, so it doesn't count as the owners'. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0xcb1ab583 ($29k), 0x04fe5b6e ($27k), 0x4f70c8ff ($19k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
