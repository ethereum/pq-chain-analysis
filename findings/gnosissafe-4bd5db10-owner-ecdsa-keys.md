---
id: gnosissafe-4bd5db10-owner-ecdsa-keys
format: 2
title: "One forged owner key can take the money of this 1-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "One forged owner key moves what it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x4bd5db10b4188b484696833868b91713a8c5bcb9"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4bd5db10b4188b484696833868b91713a8c5bcb9#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 56
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the allowance module, or give it post-quantum delegates; then swap each owner for a post-quantum signer contract."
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
  call: "0x4bd5db10b4188b484696833868b91713a8c5bcb9"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x4bd5db10b4188b484696833868b91713a8c5bcb9"
  fn: "getOwners()(address[])"
  is: ["0x264fb7ad1b70d4f03aa538a9e8d6e56bfddf9a80", "0x5e1dc92da81bb01419dc0d9a4b3139aeab02d2fb", "0xe3f0e1c99f970f2a80b5be935d5770efa4984bcb"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x264fb7ad1b70d4f03aa538a9e8d6e56bfddf9a80"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x5e1dc92da81bb01419dc0d9a4b3139aeab02d2fb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xe3f0e1c99f970f2a80b5be935d5770efa4984bcb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x4bd5db10b4188b484696833868b91713a8c5bcb9"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x4bd5db10b4188b484696833868b91713a8c5bcb9"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x4bd5db10b4188b484696833868b91713a8c5bcb9"
  fn: "nonce()(uint256)"
  is: 653
  says: "the Safe has run 653 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x4bd5db10b4188b484696833868b91713a8c5bcb9"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: the Allowance Module"
  for: [what, action, notes]
- id: allow-delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getDelegates(address,uint48,uint8)(address[],uint48)"
  args: ["0x4bd5db10b4188b484696833868b91713a8c5bcb9", 0, 50]
  is: [["0x997f67ee0934db865b0101c597c16b8c30d0139f"], 0]
  says: "one account may send from it"
  for: [what, action, notes]
- id: allow-delegate-1
  code: "0x997f67ee0934db865b0101c597c16b8c30d0139f"
  is: delegation
  says: "0x997f67ee has only a delegation; an EIP-7702 delegation, its key still acts"
  for: [what, action, notes]
- id: allow-1-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x4bd5db10b4188b484696833868b91713a8c5bcb9", "0x997f67ee0934db865b0101c597c16b8c30d0139f", "0x0000000000000000000000000000000000000000"]
  is: [400000000000000000, 0, 1440, 29975366, 49]
  says: "0x997f67ee may send 0.4 ETH a day"
  for: [what, action, notes]
- id: allow-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0x4bd5db10b4188b484696833868b91713a8c5bcb9"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0x4bd5db10b4188b484696833868b91713a8c5bcb9"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x4bd5db10b4188b484696833868b91713a8c5bcb9"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4bd5db10b4188b484696833868b91713a8c5bcb9"]
  is: 812533815279963659629
  says: "the Safe holds 813 aEthWETH"
  for: [what, evidence-3]
- id: taken
  call: "0x4bd5db10b4188b484696833868b91713a8c5bcb9"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000004679e000037827c8a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d415a2df05e9b58a7d82d84f9dfd9f702756f4a36793e959bc4ef8009d391d37260c639310aae9db557e3046bca3b7cc052de083754465a482c4c58640f4ac621b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x4bd5db10b4188b484696833868b91713a8c5bcb9":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 81.25 of the aEthWETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x4bd5db10b4188b484696833868b91713a8c5bcb9"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000004679e000037827c8a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d415a2df05e9b58a7d82d84f9dfd9f702756f4a36793e959bc4ef8009d391d37260c639310aae9db557e3046bca3b7cc052de083754465a482c4c58640f4ac621b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x4bd5db10b4188b484696833868b91713a8c5bcb9"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000264fb7ad1b70d4f03aa538a9e8d6e56bfddf9a80000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x4bd5db10b4188b484696833868b91713a8c5bcb9"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x4bd5db10b4188b484696833868b91713a8c5bcb9"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000264fb7ad1b70d4f03aa538a9e8d6e56bfddf9a80000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x4bd5db10b4188b484696833868b91713a8c5bcb9"]
  is: [124621655198328, 83237289656852, 17693788888273, 8399, 8099, 1257633907399352382]
  says: "Aave counts $1.2M of this Safe's deposits and $0.8M of its debt"
  for: [what, justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the Safe's owners and threshold, each owner a plain key, the Allowance Module read as a side authority the Safe can disable, the forged-owner run and the debt against the deposits, all re-read; whose: mixed, read from the recount on #6709: the owners brought more than half, other accounts the rest, and nothing on the card or on chain contradicts it; MEDIUM: the owners can disable the module and swap in post-quantum contract owners"
  claims: "1ed249d23cb8fc64b0ab6253c623e7e46ce56d50e501b657ce783413835ce615"
related: []
---

## What happens

This Safe obeys one of its three owners, all ECDSA keys. A quantum attacker who derives one of them can take what it holds, above all 813 aEthWETH, less the $0.8M it owes Aave. One more key can send 0.4 ETH a day through its Allowance Module.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x4bd5db10b4188b484696833868b91713a8c5bcb9#readProxyContract) needs one of its three owners, none with code.
- In a simulation, one test key in the owner's place makes the Safe send 81.25 [aEthWETH](https://etherscan.io/address/0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8?a=0x4bd5db10b4188b484696833868b91713a8c5bcb9) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x4bd5db10b4188b484696833868b91713a8c5bcb9: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 5 priced tokens = $56
- Allowance Module: 0x997f67ee (a key) may send 0.4 ETH a day.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $1,246,197 at the block, by those protocols' own prices, before the debt against them.
- Aave counts $1.2M of deposits against $0.8M of debt, so $0.4M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. The owners' accounts paid in $512k and took out $365k. Other accounts left $387k, the largest 0x923f5426 with $247k, and nothing shows whose that is. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: #6716: confirmed by a second reader (not the finder): owners, threshold, the module and the forged-owner run re-read; whose read from the recount on #6709, nothing against it; MEDIUM stands.
