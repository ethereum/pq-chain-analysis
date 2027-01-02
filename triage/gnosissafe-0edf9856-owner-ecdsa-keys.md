---
id: gnosissafe-0edf9856-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can take the money of this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x0edf985677a7208785ba4dead98bd2253f1324ec"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0edf985677a7208785ba4dead98bd2253f1324ec#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1711498
  whose:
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
  call: "0x0edf985677a7208785ba4dead98bd2253f1324ec"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x0edf985677a7208785ba4dead98bd2253f1324ec"
  fn: "getOwners()(address[])"
  is: ["0x81e6ad095293ed98bb4523aa438562b602ae71cd", "0x058d99e2306296977cb2f62bc9806666841cc276", "0xf840a566599bf405e7e85044a8f667d081aa7368", "0x662cdbc9f695140ac6fa82a8999d14c73d01cb65", "0x57e443a216371756515269fcb8b2cd447c47da57"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x81e6ad095293ed98bb4523aa438562b602ae71cd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x058d99e2306296977cb2f62bc9806666841cc276"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xf840a566599bf405e7e85044a8f667d081aa7368"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x662cdbc9f695140ac6fa82a8999d14c73d01cb65"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x57e443a216371756515269fcb8b2cd447c47da57"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x0edf985677a7208785ba4dead98bd2253f1324ec"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x0edf985677a7208785ba4dead98bd2253f1324ec"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x0edf985677a7208785ba4dead98bd2253f1324ec"
  fn: "nonce()(uint256)"
  is: 84
  says: "the Safe has run 84 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x0edf985677a7208785ba4dead98bd2253f1324ec"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xe8d5655a26445447e282a51a54e703d8c8598b23"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: Cobo's CoboSafeAccount"
  for: [what, action, notes]
- id: cobo-none
  call: "0xe8d5655a26445447e282a51a54e703d8c8598b23"
  fn: "getAllDelegates()(address[])"
  is: []
  says: "nobody is a delegate of the module, so it obeys no other key now"
  for: [what, action, notes]
- id: cobo-owner
  call: "0xe8d5655a26445447e282a51a54e703d8c8598b23"
  fn: "owner()(address)"
  is: "0x0edf985677a7208785ba4dead98bd2253f1324ec"
  says: "its owner is this Safe"
  for: [notes]
- id: module-off
  call: "0x0edf985677a7208785ba4dead98bd2253f1324ec"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e8d5655a26445447e282a51a54e703d8c8598b23"
  from: "0x0edf985677a7208785ba4dead98bd2253f1324ec"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x0edf985677a7208785ba4dead98bd2253f1324ec"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0edf985677a7208785ba4dead98bd2253f1324ec"]
  is: 5544158773
  says: "the Safe holds 55.44 aEthWBTC"
  for: [what, evidence-3]
- id: taken
  call: "0x0edf985677a7208785ba4dead98bd2253f1324ec"
  data: "0x6a7612020000000000000000000000005ee5bf7ae06d1be5997a1a72006fe6c607ec6de80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000a53a931a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3b0ee1ccb78d988b5e106c9d61f37bc1b685a0e332bd3d95b58c5515c4c1450c07451984eca815eda25fde7459cd748642b40ea0fded5e6e7aa551c183e8572741b299a8a95df9690b8538e6a94886ef7500d67217870fd0c37f6f3822fb7d4f7fa7b91e2193c1932f1062682314fc7f70bf3336b7280b292d2776f6a6a0a08d6491c32f76fd5168eff888eb6357528612a5175530d8edc5e24a967a15292af76f2035d1715250334aa4f078764c5e38473929228282fdb38066cdef3491bafc354821b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x0edf985677a7208785ba4dead98bd2253f1324ec":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send 27.72 of the aEthWBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x0edf985677a7208785ba4dead98bd2253f1324ec"
  data: "0x6a7612020000000000000000000000005ee5bf7ae06d1be5997a1a72006fe6c607ec6de80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000a53a931a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3b0ee1ccb78d988b5e106c9d61f37bc1b685a0e332bd3d95b58c5515c4c1450c07451984eca815eda25fde7459cd748642b40ea0fded5e6e7aa551c183e8572741b299a8a95df9690b8538e6a94886ef7500d67217870fd0c37f6f3822fb7d4f7fa7b91e2193c1932f1062682314fc7f70bf3336b7280b292d2776f6a6a0a08d6491c32f76fd5168eff888eb6357528612a5175530d8edc5e24a967a15292af76f2035d1715250334aa4f078764c5e38473929228282fdb38066cdef3491bafc354821b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x0edf985677a7208785ba4dead98bd2253f1324ec"
  data: "0x6a7612020000000000000000000000005ee5bf7ae06d1be5997a1a72006fe6c607ec6de80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000a53a931a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3b0ee1ccb78d988b5e106c9d61f37bc1b685a0e332bd3d95b58c5515c4c1450c07451984eca815eda25fde7459cd748642b40ea0fded5e6e7aa551c183e8572741b299a8a95df9690b8538e6a94886ef7500d67217870fd0c37f6f3822fb7d4f7fa7b91e2193c1932f1062682314fc7f70bf3336b7280b292d2776f6a6a0a08d6491c32f76fd5168eff888eb6357528612a5175530d8edc5e24a967a15292af76f2035d1715250334aa4f078764c5e38473929228282fdb38066cdef3491bafc354821b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x0edf985677a7208785ba4dead98bd2253f1324ec":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x0edf985677a7208785ba4dead98bd2253f1324ec"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000081e6ad095293ed98bb4523aa438562b602ae71cd000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x0edf985677a7208785ba4dead98bd2253f1324ec"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x0edf985677a7208785ba4dead98bd2253f1324ec"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000081e6ad095293ed98bb4523aa438562b602ae71cd000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x0edf985677a7208785ba4dead98bd2253f1324ec"]
  is: [349938127204334, 180435521621990, 101019714088455, 8419, 8043, 1632852199344583822]
  says: "Aave counts $3.5M of this Safe's deposits and $1.8M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0edf985677a7208785ba4dead98bd2253f1324ec"]
  is: 291725894467713548893
  says: "the Safe holds 292 aEthwstETH"
  for: [what, notes]
- id: taken-2
  call: "0x0edf985677a7208785ba4dead98bd2253f1324ec"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000000000fd08293636b28c25d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3fba2680fcac067b2b268bef9bc8ddcc27bdd9e9a9d3d882b479aae77ee934f211a7cb0562ed52fafaf8a925ace067df1259631de26a5220a040388bba7ca69041cbb1357d786e635fd6c84e867c02ee02c086fc17af12996311c25f03d4cfbb59a2333d7b8674feb292b81858ffc3839e03cdeae0ace8ab9c5637b88304528a6fd1c83f03e004ee102c7a67ef13673bc518c0222cdc052344230a0bf4d19e900b9225a34f749e567bf03127757987b527ad5e038d5f03a1b93aa795c3b61cff3fcdf1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x0edf985677a7208785ba4dead98bd2253f1324ec":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 292 aEthwstETH to a stranger"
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

This Safe obeys three of its five owners, all ECDSA keys. A quantum attacker who derives three of them can take what it holds, above all 55.44 aEthWBTC and 292 aEthwstETH, less the $1.8M it owes Aave. Its Cobo module has no delegate, so no other key can act for it now.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x0edf985677a7208785ba4dead98bd2253f1324ec#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send 27.72 [aEthWBTC](https://etherscan.io/address/0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8?a=0x0edf985677a7208785ba4dead98bd2253f1324ec) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x0edf985677a7208785ba4dead98bd2253f1324ec: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.12 ETH + 2 priced tokens = $1,711,498, of it $1,696,902 on deposit, net of debt
- Cobo's module 0xe8d5655a has no delegate at the block, so it adds no key.
- No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 55.44 aEthWBTC ($2.7M), 292 aEthwstETH ($0.6M), 167 aEthweETH ($0.3M). It owes $1.8M to Aave. `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $3.5M of deposits against $1.8M of debt, so $1.7M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
