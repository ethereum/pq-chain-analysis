---
id: gnosissafe-edf9e7dd-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-7 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xedf9e7dd50eac44000d0768de934b5c14962402a"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xedf9e7dd50eac44000d0768de934b5c14962402a#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 5229497
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0xedf9e7dd50eac44000d0768de934b5c14962402a"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xedf9e7dd50eac44000d0768de934b5c14962402a"
  fn: "getOwners()(address[])"
  is: ["0x9005653ebcf4f3e6cf61389e1c937254d1e19ae8", "0x8c301c2c07d83f091ca1c5938d438697f0fed66a", "0x2183ba544c6b7a0321a5d8b0b221a480d77d2bca", "0x39f962b2868ba89a00bdae6054b06188ec391ef4", "0x25f3cc8f53469c42f63ac21e1b1f74c1ae3e8dc9", "0x9db1b7a36a3a4fcd893088a6aef49bd0be108687", "0x84e93b39e81110d9fd6d8122eade84451515b26b"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x9005653ebcf4f3e6cf61389e1c937254d1e19ae8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x8c301c2c07d83f091ca1c5938d438697f0fed66a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x2183ba544c6b7a0321a5d8b0b221a480d77d2bca"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x39f962b2868ba89a00bdae6054b06188ec391ef4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x25f3cc8f53469c42f63ac21e1b1f74c1ae3e8dc9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x9db1b7a36a3a4fcd893088a6aef49bd0be108687"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x84e93b39e81110d9fd6d8122eade84451515b26b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xedf9e7dd50eac44000d0768de934b5c14962402a"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xedf9e7dd50eac44000d0768de934b5c14962402a"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xedf9e7dd50eac44000d0768de934b5c14962402a"
  fn: "nonce()(uint256)"
  is: 2
  says: "the Safe has run 2 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xedf9e7dd50eac44000d0768de934b5c14962402a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xedf9e7dd50eac44000d0768de934b5c14962402a"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0xedf9e7dd50eac44000d0768de934b5c14962402a"]
  is: 2250570015277242138688
  says: "the Safe holds 2,251 stETH"
  for: [what, evidence-3]
- id: taken
  call: "0xedf9e7dd50eac44000d0768de934b5c14962402a"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000007a00eee0dd197840400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c34cd776565250d27af8f3e15610dbe597ff0a990e9bc6318d454ff635ce08f65d5972837950e3ed76af4750dd89418c581cb824f2075ebd01cc36601db302572c1b0431ed7159e766a07da7abf73f2c48816d5bf470cb50441f299ef28f4c0e1e630650c928585f8b4d02a66b25b501289a4a6b346157ebe10b02699763fb6a634e1c8061c3bb37ebfc106eb94ba743da878f9a2d360bd80b5d7def7a492b9aa4c0fc729db55748a1078ec59c4d6e880c65153b0a69af8992faeb281f63e01cbd627d1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xedf9e7dd50eac44000d0768de934b5c14962402a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the stETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xedf9e7dd50eac44000d0768de934b5c14962402a"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000007a00eee0dd197840400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c34cd776565250d27af8f3e15610dbe597ff0a990e9bc6318d454ff635ce08f65d5972837950e3ed76af4750dd89418c581cb824f2075ebd01cc36601db302572c1b0431ed7159e766a07da7abf73f2c48816d5bf470cb50441f299ef28f4c0e1e630650c928585f8b4d02a66b25b501289a4a6b346157ebe10b02699763fb6a634e1c8061c3bb37ebfc106eb94ba743da878f9a2d360bd80b5d7def7a492b9aa4c0fc729db55748a1078ec59c4d6e880c65153b0a69af8992faeb281f63e01cbd627d1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xedf9e7dd50eac44000d0768de934b5c14962402a"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000007a00eee0dd197840400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c34cd776565250d27af8f3e15610dbe597ff0a990e9bc6318d454ff635ce08f65d5972837950e3ed76af4750dd89418c581cb824f2075ebd01cc36601db302572c1b0431ed7159e766a07da7abf73f2c48816d5bf470cb50441f299ef28f4c0e1e630650c928585f8b4d02a66b25b501289a4a6b346157ebe10b02699763fb6a634e1c8061c3bb37ebfc106eb94ba743da878f9a2d360bd80b5d7def7a492b9aa4c0fc729db55748a1078ec59c4d6e880c65153b0a69af8992faeb281f63e01cbd627d1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xedf9e7dd50eac44000d0768de934b5c14962402a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xedf9e7dd50eac44000d0768de934b5c14962402a"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009005653ebcf4f3e6cf61389e1c937254d1e19ae8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xedf9e7dd50eac44000d0768de934b5c14962402a"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xedf9e7dd50eac44000d0768de934b5c14962402a"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009005653ebcf4f3e6cf61389e1c937254d1e19ae8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/12eb63b50c413315df3859f93c50e025d6c28290/safe-cards/whose/group-5.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
- id: shared-1
  call: "0x514e51c4fa258bd7f88d146c4a87fd4d2a32796f"
  fn: "getOwners()(address[])"
  is: ["0x84e93b39e81110d9fd6d8122eade84451515b26b", "0x9db1b7a36a3a4fcd893088a6aef49bd0be108687", "0x25f3cc8f53469c42f63ac21e1b1f74c1ae3e8dc9", "0x8c301c2c07d83f091ca1c5938d438697f0fed66a", "0x9005653ebcf4f3e6cf61389e1c937254d1e19ae8", "0x2183ba544c6b7a0321a5d8b0b221a480d77d2bca", "0x39f962b2868ba89a00bdae6054b06188ec391ef4"]
  says: "Safe 0x514e51c4 has seven of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x514e51c4fa258bd7f88d146c4a87fd4d2a32796f"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d2a9-d9f5-70a6-beeb-e66bd5454798, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A 3-of-7 GnosisSafe 1.3.0 proxy with seven plain ECDSA owners, no modules or guard; swapOwner and the simulation checks all ran."
  claims: "f7f75f935b557fc00f1ac2a031756ca0b21064eb4fd519d7b4303b2cb2d36a5b"
related: []
---

## What happens

This Safe runs any transaction that three of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 2,251 stETH. Three of the same keys also open one more Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xedf9e7dd50eac44000d0768de934b5c14962402a#readProxyContract) needs three of its seven owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [stETH](https://etherscan.io/address/0xae7ab96520de3a18e5e111b5eaab095312d7fe84?a=0xedf9e7dd50eac44000d0768de934b5c14962402a) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xedf9e7dd50eac44000d0768de934b5c14962402a: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.05 ETH + 2 priced tokens = $5,229,497
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: stETH $3.45M, rETH $1.78M.
- Shared keys: one forgery of three keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x514e51c4, $1.6M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x8c301c2c paid in $1.6M; the owners took out $1k. 0xb5f13886 paid in $3.3M, and gave an owner most of its ETH before that owner ran the Safe. No owner was ever removed. No other account left money here. So the money is read as the owners' own.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
