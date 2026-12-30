---
id: gnosissafe-dab45322-owner-ecdsa-keys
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
  address: "0xdab45322d6407d174807bb7d8340e9c6093442ea"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdab45322d6407d174807bb7d8340e9c6093442ea#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2627610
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
  call: "0xdab45322d6407d174807bb7d8340e9c6093442ea"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xdab45322d6407d174807bb7d8340e9c6093442ea"
  fn: "getOwners()(address[])"
  is: ["0x163e94be5801147bd47ea4e56e6a781f833cd384", "0x125127199904d3a3984c1fd4d1f9d29ff3c9b62b", "0x887d2227aa2489ad989f05a0cef79805c931df1f", "0x3dfa420bdb21f3225283d1576ed9399adc79a249", "0xaa025d09bb2baec379e6f1e0de1ccb7b6406b19d"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x163e94be5801147bd47ea4e56e6a781f833cd384"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x125127199904d3a3984c1fd4d1f9d29ff3c9b62b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x887d2227aa2489ad989f05a0cef79805c931df1f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x3dfa420bdb21f3225283d1576ed9399adc79a249"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xaa025d09bb2baec379e6f1e0de1ccb7b6406b19d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xdab45322d6407d174807bb7d8340e9c6093442ea"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xdab45322d6407d174807bb7d8340e9c6093442ea"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xdab45322d6407d174807bb7d8340e9c6093442ea"
  fn: "nonce()(uint256)"
  is: 16
  says: "the Safe has run 16 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xdab45322d6407d174807bb7d8340e9c6093442ea"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xdab45322d6407d174807bb7d8340e9c6093442ea"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x96f6ef951840721adbf46ac996b59e0235cb985c"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdab45322d6407d174807bb7d8340e9c6093442ea"]
  is: 1761171620061672766847543
  says: "the Safe holds 1,761,172 USDY"
  for: [what, evidence-3]
- id: taken
  call: "0xdab45322d6407d174807bb7d8340e9c6093442ea"
  data: "0x6a76120200000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000174f14e094eef9a863a370000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c39645ba0c1af3afe5445a07613d3e62df2afe3d64517507ce0c54abd544bc87b02eaae050e411bad3ad381244bac4734e53f0f555171a492b140c6ba0175dfb521c2f00e54f9579a2b2ba3165da9d9b4296647484f75f93f56b1d5e7fc6e549a301418445cde39759f413c983bb8e57a10f9d9823889ea4d1551beffb7fd12533751b65c75b3479ec8fe48660ea443941546ec87c779c7056eef3a9a127c7d35f2af470c0bf0e2050761481de679a5d28534e31e561e0a5a0f17bec4b40c43a167c751c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdab45322d6407d174807bb7d8340e9c6093442ea":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDY to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xdab45322d6407d174807bb7d8340e9c6093442ea"
  data: "0x6a76120200000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000174f14e094eef9a863a370000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c39645ba0c1af3afe5445a07613d3e62df2afe3d64517507ce0c54abd544bc87b02eaae050e411bad3ad381244bac4734e53f0f555171a492b140c6ba0175dfb521c2f00e54f9579a2b2ba3165da9d9b4296647484f75f93f56b1d5e7fc6e549a301418445cde39759f413c983bb8e57a10f9d9823889ea4d1551beffb7fd12533751b65c75b3479ec8fe48660ea443941546ec87c779c7056eef3a9a127c7d35f2af470c0bf0e2050761481de679a5d28534e31e561e0a5a0f17bec4b40c43a167c751c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xdab45322d6407d174807bb7d8340e9c6093442ea"
  data: "0x6a76120200000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000174f14e094eef9a863a370000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c39645ba0c1af3afe5445a07613d3e62df2afe3d64517507ce0c54abd544bc87b02eaae050e411bad3ad381244bac4734e53f0f555171a492b140c6ba0175dfb521c2f00e54f9579a2b2ba3165da9d9b4296647484f75f93f56b1d5e7fc6e549a301418445cde39759f413c983bb8e57a10f9d9823889ea4d1551beffb7fd12533751b65c75b3479ec8fe48660ea443941546ec87c779c7056eef3a9a127c7d35f2af470c0bf0e2050761481de679a5d28534e31e561e0a5a0f17bec4b40c43a167c751c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdab45322d6407d174807bb7d8340e9c6093442ea":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xdab45322d6407d174807bb7d8340e9c6093442ea"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000163e94be5801147bd47ea4e56e6a781f833cd384000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xdab45322d6407d174807bb7d8340e9c6093442ea"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xdab45322d6407d174807bb7d8340e9c6093442ea"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000163e94be5801147bd47ea4e56e6a781f833cd384000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: paid-by-owner-1
  logs: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000887d2227aa2489ad989f05a0cef79805c931df1f", "0x000000000000000000000000dab45322d6407d174807bb7d8340e9c6093442ea"]
  from: 20422615
  to: 20422615
  min: 1
  has: "00000000000000000000000000000000000000000000003bdb8ec652e2ae058b"
  says: "owner 0x887d2227 paid 1,104 stETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-2
  logs: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000aa025d09bb2baec379e6f1e0de1ccb7b6406b19d", "0x000000000000000000000000dab45322d6407d174807bb7d8340e9c6093442ea"]
  from: 23520372
  to: 23520372
  min: 1
  has: "00000000000000000000000000000000000000000000000000000000bee9b483"
  says: "owner 0xaa025d09 paid 32.03 WBTC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-3
  logs: "0x83f20f44975d03b1b09e64809b757c47f942beea"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000003dfa420bdb21f3225283d1576ed9399adc79a249", "0x000000000000000000000000dab45322d6407d174807bb7d8340e9c6093442ea"]
  from: 20423124
  to: 20423124
  min: 1
  has: "00000000000000000000000000000000000000000000c74687c21add63f46c8e"
  says: "owner 0x3dfa420b paid 941,052 sDAI into the Safe"
  for: [whose, notes]
- id: paid-by-owner-4
  logs: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000003dfa420bdb21f3225283d1576ed9399adc79a249", "0x000000000000000000000000dab45322d6407d174807bb7d8340e9c6093442ea"]
  from: 23147414
  to: 23147414
  min: 1
  has: "000000000000000000000000000000000000000000000000000000f40e807428"
  says: "owner 0x3dfa420b paid 1,048,215 aEthUSDC into the Safe"
  for: [whose, notes]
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

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,761,172 USDY.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xdab45322d6407d174807bb7d8340e9c6093442ea#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDY](https://etherscan.io/address/0x96f6ef951840721adbf46ac996b59e0235cb985c?a=0xdab45322d6407d174807bb7d8340e9c6093442ea) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xdab45322d6407d174807bb7d8340e9c6093442ea: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 4 priced tokens = $2,627,610
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $1,972,512 at the block, by those protocols' own prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: owner 0x887d2227 paid in 1,104 stETH, owner 0xaa025d09 paid in 32.03 WBTC and owner 0x3dfa420b paid in 941,052 sDAI and 1,048,215 aEthUSDC (checks paid-by-owner). At the block's prices that is worth about $5.4M, more than the $4.6M the Safe holds. So the balance is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
