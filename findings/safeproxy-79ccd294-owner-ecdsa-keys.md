---
id: safeproxy-79ccd294-owner-ecdsa-keys
format: 2
title: "Five forged owner keys can empty this 5-of-8 Safe"
status: confirmed
severity: MEDIUM
justification: "Five forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x79ccd29414de0649fdc3d19db6e9d58e96979507"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x79ccd29414de0649fdc3d19db6e9d58e96979507#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 9990100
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
  call: "0x79ccd29414de0649fdc3d19db6e9d58e96979507"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "five owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x79ccd29414de0649fdc3d19db6e9d58e96979507"
  fn: "getOwners()(address[])"
  is: ["0xc5919a5e46e22db1596dbeb5e60e4006997a08be", "0x3611ac6ad6dd77a7af832ed0c00d2a4f5907cf4f", "0x99099ca8501ca5159e2fd952de3e78359128e079", "0x101a7b7e6119a0c93dc5a0c04989e22c17dc25c1", "0x8d6acddcd20f53d114c0ea3e9c3d7cce23b9d76d", "0xfeabe1d3317784b9a6edc1a84b062654d4689499", "0xcc1e815fe96484849eb59c1fb1cf71caeaaabe7a", "0x8d34779e087ef37ef96e2726895e20621631d878"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc5919a5e46e22db1596dbeb5e60e4006997a08be"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x3611ac6ad6dd77a7af832ed0c00d2a4f5907cf4f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x99099ca8501ca5159e2fd952de3e78359128e079"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x101a7b7e6119a0c93dc5a0c04989e22c17dc25c1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x8d6acddcd20f53d114c0ea3e9c3d7cce23b9d76d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xfeabe1d3317784b9a6edc1a84b062654d4689499"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xcc1e815fe96484849eb59c1fb1cf71caeaaabe7a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x8d34779e087ef37ef96e2726895e20621631d878"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x79ccd29414de0649fdc3d19db6e9d58e96979507"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x79ccd29414de0649fdc3d19db6e9d58e96979507"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x79ccd29414de0649fdc3d19db6e9d58e96979507"
  fn: "nonce()(uint256)"
  is: 2
  says: "the Safe has run 2 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x79ccd29414de0649fdc3d19db6e9d58e96979507"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x79ccd29414de0649fdc3d19db6e9d58e96979507"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x79ccd29414de0649fdc3d19db6e9d58e96979507"]
  is: 10000000000000
  says: "the Safe holds 10,000,000 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0x79ccd29414de0649fdc3d19db6e9d58e96979507"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000009184e72a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001453532073bf9217712190859102f564e1467fa364b60be58163acf0c2219ad1dfa6461e7a16728c957599d8b2bac83c3ec2de3b8a21b26d52e89ab2a82545a55651bcd6edd19d4230163fad8c7d08c2d4720c858781ea3aff8407e0dc59c92f7ef5014bf50b9940a70c1b9168215441e768fc675831e6123ec16614bb05d132f732e1b3aae487992b09129ff63a68dd5d2ab23e6b11a3af1a2dbd45dee0d630171f018387daafae294d87bb735839cf8cd904cada199d3d27b444a783d4076720db05d1cedec5dc9b248f7e5ab1a79ac61194e1d19fe83c5048adf129bd2a5e935ce90d5198be580d2c54f4f2a7e3474b65e1c331cd961aec9635f39a405c4504c28aa621b728dda561d12662bd30c2fcf2115acde73e0723dc7dd644790b5400f8d55145d2fb0f859987e44499b7faffa2ab9b7a9397c7cdf7ea219ae162ca40a966604311b000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x79ccd29414de0649fdc3d19db6e9d58e96979507":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with five test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x79ccd29414de0649fdc3d19db6e9d58e96979507"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000009184e72a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001453532073bf9217712190859102f564e1467fa364b60be58163acf0c2219ad1dfa6461e7a16728c957599d8b2bac83c3ec2de3b8a21b26d52e89ab2a82545a55651bcd6edd19d4230163fad8c7d08c2d4720c858781ea3aff8407e0dc59c92f7ef5014bf50b9940a70c1b9168215441e768fc675831e6123ec16614bb05d132f732e1b3aae487992b09129ff63a68dd5d2ab23e6b11a3af1a2dbd45dee0d630171f018387daafae294d87bb735839cf8cd904cada199d3d27b444a783d4076720db05d1cedec5dc9b248f7e5ab1a79ac61194e1d19fe83c5048adf129bd2a5e935ce90d5198be580d2c54f4f2a7e3474b65e1c331cd961aec9635f39a405c4504c28aa621b728dda561d12662bd30c2fcf2115acde73e0723dc7dd644790b5400f8d55145d2fb0f859987e44499b7faffa2ab9b7a9397c7cdf7ea219ae162ca40a966604311b000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x79ccd29414de0649fdc3d19db6e9d58e96979507"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000009184e72a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001453532073bf9217712190859102f564e1467fa364b60be58163acf0c2219ad1dfa6461e7a16728c957599d8b2bac83c3ec2de3b8a21b26d52e89ab2a82545a55651bcd6edd19d4230163fad8c7d08c2d4720c858781ea3aff8407e0dc59c92f7ef5014bf50b9940a70c1b9168215441e768fc675831e6123ec16614bb05d132f732e1b3aae487992b09129ff63a68dd5d2ab23e6b11a3af1a2dbd45dee0d630171f018387daafae294d87bb735839cf8cd904cada199d3d27b444a783d4076720db05d1cedec5dc9b248f7e5ab1a79ac61194e1d19fe83c5048adf129bd2a5e935ce90d5198be580d2c54f4f2a7e3474b65e1c331cd961aec9635f39a405c4504c28aa621b728dda561d12662bd30c2fcf2115acde73e0723dc7dd644790b5400f8d55145d2fb0f859987e44499b7faffa2ab9b7a9397c7cdf7ea219ae162ca40a966604311b000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x79ccd29414de0649fdc3d19db6e9d58e96979507":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x79ccd29414de0649fdc3d19db6e9d58e96979507"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c5919a5e46e22db1596dbeb5e60e4006997a08be000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x79ccd29414de0649fdc3d19db6e9d58e96979507"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x79ccd29414de0649fdc3d19db6e9d58e96979507"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c5919a5e46e22db1596dbeb5e60e4006997a08be000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/ce106ba4ad818ff059c6b9b5db43e409f350e792/safe-cards/whose/group-46d3-1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d197-e013-7529-a849-5ecd784d9109, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 5-of-8 Safe 1.5.0, eight ECDSA owners, no module or guard; five test keys move the USDT; swapOwner and isValidSignature(bytes32,bytes) fit; whose operator (100%)."
  claims: "88b093ec8e6274ea0ec13aa1324ab1e15050f026182d976ca14617315244a7dd"
related: []
---

## What happens

This Safe runs any transaction that five of its eight owners sign. All eight owners are ECDSA keys. A quantum attacker who derives five of them can take all it holds, above all 10,000,000 USDT.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x79ccd29414de0649fdc3d19db6e9d58e96979507#readProxyContract) needs five of its eight owners, none with code.
- In a simulation, five test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x79ccd29414de0649fdc3d19db6e9d58e96979507) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 5 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- Sourcify for 0x79ccd29414de0649fdc3d19db6e9d58e96979507: verified, name SafeProxy
- value at block 26,740,000: 0.00 ETH + 1 priced token = $9,990,100
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDT $10.0M; $10.0M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x99099ca8 paid in $10.0M; the owners took out nothing. No owner was ever removed. No other account left money here. So the money is read as the owners' own.

### History

- 2027-01-01: filed for #6610, from the list of 95 Safes without a card.
