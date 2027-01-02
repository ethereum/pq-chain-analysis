---
id: safe-26118efc-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x26118efcb65565f4f92ad4b3ea303ecf52fba4fd"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x26118efcb65565f4f92ad4b3ea303ecf52fba4fd#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1653237
  whose: operator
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
  call: "0x26118efcb65565f4f92ad4b3ea303ecf52fba4fd"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x26118efcb65565f4f92ad4b3ea303ecf52fba4fd"
  fn: "getOwners()(address[])"
  is: ["0x5831c75cf24d6b5c8f9c02d6c181b3545d932996", "0xdd00270d347ea0fc0fdd82e9385fbef0682c24f8", "0x8766a317956b1bbfd620d27c803a0c702e535384", "0x117c2b4cf8d270222173b63863120496e29abaff", "0xec79cfd83785a05201a675a84f3f32595e4957ee"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x5831c75cf24d6b5c8f9c02d6c181b3545d932996"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xdd00270d347ea0fc0fdd82e9385fbef0682c24f8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x8766a317956b1bbfd620d27c803a0c702e535384"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x117c2b4cf8d270222173b63863120496e29abaff"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xec79cfd83785a05201a675a84f3f32595e4957ee"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x26118efcb65565f4f92ad4b3ea303ecf52fba4fd"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x26118efcb65565f4f92ad4b3ea303ecf52fba4fd"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x26118efcb65565f4f92ad4b3ea303ecf52fba4fd"
  fn: "nonce()(uint256)"
  is: 14
  says: "the Safe has run 14 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x26118efcb65565f4f92ad4b3ea303ecf52fba4fd"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x26118efcb65565f4f92ad4b3ea303ecf52fba4fd"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x26118efcb65565f4f92ad4b3ea303ecf52fba4fd"]
  is: 1037031682215804007525
  says: "the Safe holds 1,037 stETH"
  for: [what, evidence-3]
- id: taken
  call: "0x26118efcb65565f4f92ad4b3ea303ecf52fba4fd"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000003837b4a48bc2c5f465000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104c7515354b5202cbaba30797cd8cb56aa46a4ea669908a1c9d89a5da3e027026636d1b45d3c0d0c85554f8f1f67d8bcb4e3b04a1e746b3ccb6e804bfdb1aabd9f1cd911f4ec520d6efdbedd900b485a03cb159ce776a9acb8bc4659fc316ea656aa6f7a094b997f732c439ba93018d501e9966f327b5e2548c3fb84fe2f985458e01b1192a9e8a31deb282798255ff174633515b5f5ab6d9e8e4ffc644085e006fbcb379c8d4084d923587fc780244bf181b6759ded1dc3bec6b739b1bfd3f98741161c2d840e00186a4e12c907c802dc483b050dbf8df4c5f1e67dc8208f8e042cbcdb79df8c9b30e2ba5d9d5ccf1c9b4ddee04c9a998fdac8c075ebdfd70c334e80ae1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x26118efcb65565f4f92ad4b3ea303ecf52fba4fd":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the stETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x26118efcb65565f4f92ad4b3ea303ecf52fba4fd"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000003837b4a48bc2c5f465000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104c7515354b5202cbaba30797cd8cb56aa46a4ea669908a1c9d89a5da3e027026636d1b45d3c0d0c85554f8f1f67d8bcb4e3b04a1e746b3ccb6e804bfdb1aabd9f1cd911f4ec520d6efdbedd900b485a03cb159ce776a9acb8bc4659fc316ea656aa6f7a094b997f732c439ba93018d501e9966f327b5e2548c3fb84fe2f985458e01b1192a9e8a31deb282798255ff174633515b5f5ab6d9e8e4ffc644085e006fbcb379c8d4084d923587fc780244bf181b6759ded1dc3bec6b739b1bfd3f98741161c2d840e00186a4e12c907c802dc483b050dbf8df4c5f1e67dc8208f8e042cbcdb79df8c9b30e2ba5d9d5ccf1c9b4ddee04c9a998fdac8c075ebdfd70c334e80ae1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x26118efcb65565f4f92ad4b3ea303ecf52fba4fd"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000003837b4a48bc2c5f465000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104c7515354b5202cbaba30797cd8cb56aa46a4ea669908a1c9d89a5da3e027026636d1b45d3c0d0c85554f8f1f67d8bcb4e3b04a1e746b3ccb6e804bfdb1aabd9f1cd911f4ec520d6efdbedd900b485a03cb159ce776a9acb8bc4659fc316ea656aa6f7a094b997f732c439ba93018d501e9966f327b5e2548c3fb84fe2f985458e01b1192a9e8a31deb282798255ff174633515b5f5ab6d9e8e4ffc644085e006fbcb379c8d4084d923587fc780244bf181b6759ded1dc3bec6b739b1bfd3f98741161c2d840e00186a4e12c907c802dc483b050dbf8df4c5f1e67dc8208f8e042cbcdb79df8c9b30e2ba5d9d5ccf1c9b4ddee04c9a998fdac8c075ebdfd70c334e80ae1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x26118efcb65565f4f92ad4b3ea303ecf52fba4fd":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x26118efcb65565f4f92ad4b3ea303ecf52fba4fd"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005831c75cf24d6b5c8f9c02d6c181b3545d932996000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x26118efcb65565f4f92ad4b3ea303ecf52fba4fd"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x26118efcb65565f4f92ad4b3ea303ecf52fba4fd"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005831c75cf24d6b5c8f9c02d6c181b3545d932996000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/368c9a00388d6734fc673bd23859b54980a4a1e4/safe-cards/whose/group-b2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d5ac-5df6-745c-addc-55cae3f229e9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getThreshold 4 and five code-less owners, checkNSignatures' ecrecover at Safe.sol:336 and the override run that moves all 1,037 stETH settle it; reading gives owners 100%"
  claims: "685c57db3cab0640c3c63e0a15be7f7a5d1031304308183816688bafd5acbb6a"
related: []
---

## What happens

This Safe runs any transaction that four of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 1,037 stETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x26118efcb65565f4f92ad4b3ea303ecf52fba4fd#readProxyContract) needs four of its five owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [stETH](https://etherscan.io/address/0xae7ab96520de3a18e5e111b5eaab095312d7fe84?a=0x26118efcb65565f4f92ad4b3ea303ecf52fba4fd) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xff51a5898e281db6dfc7855790607438df2ca44b
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x26118efcb65565f4f92ad4b3ea303ecf52fba4fd: verified, name GnosisSafeProxy
- Sourcify for 0xff51a5898e281db6dfc7855790607438df2ca44b: verified, name Safe
- value at block 26,740,000: 41.80 ETH + 3 priced tokens = $1,653,237
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: stETH $1.59M, ETH $64k.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). Four owners paid in $2.6M and took out $680k, 0xdd00270d the most. No owner was ever removed. No other account left money here. So the money is read as the owners' own.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
