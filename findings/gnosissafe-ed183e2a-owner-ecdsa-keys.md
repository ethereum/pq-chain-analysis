---
id: gnosissafe-ed183e2a-owner-ecdsa-keys
format: 2
title: "One forged owner key can take the money of this 1-of-1 Safe"
status: confirmed
severity: MEDIUM
justification: "One forged owner key moves what it holds; its owner can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xed183e2a667e630781507e289a5050f86b2c8e6e"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xed183e2a667e630781507e289a5050f86b2c8e6e#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 8933197
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace the ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  call: "0xed183e2a667e630781507e289a5050f86b2c8e6e"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xed183e2a667e630781507e289a5050f86b2c8e6e"
  fn: "getOwners()(address[])"
  is: ["0x604949b53b1b3f3626b63b273411c8af4d3e95f0"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x604949b53b1b3f3626b63b273411c8af4d3e95f0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xed183e2a667e630781507e289a5050f86b2c8e6e"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xed183e2a667e630781507e289a5050f86b2c8e6e"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xed183e2a667e630781507e289a5050f86b2c8e6e"
  fn: "nonce()(uint256)"
  is: 5
  says: "the Safe has run 5 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xed183e2a667e630781507e289a5050f86b2c8e6e"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xed183e2a667e630781507e289a5050f86b2c8e6e"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0xed183e2a667e630781507e289a5050f86b2c8e6e"]
  is: 10007607879103999242130
  says: "the Safe holds 10,008 aEthWETH"
  for: [what, evidence-3]
- id: taken
  call: "0xed183e2a667e630781507e289a5050f86b2c8e6e"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000010f41bab3bba91ef7c900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004189b402acaaa6bf237132c908979bfba10b7b4a22ff87e0b5e020d7a62df54ae7367bc8bb16e2660caab7521c2c23e735e13e3d9308b343300d6dcd96ebc316541c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xed183e2a667e630781507e289a5050f86b2c8e6e":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 5,004 of the aEthWETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xed183e2a667e630781507e289a5050f86b2c8e6e"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000010f41bab3bba91ef7c900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004189b402acaaa6bf237132c908979bfba10b7b4a22ff87e0b5e020d7a62df54ae7367bc8bb16e2660caab7521c2c23e735e13e3d9308b343300d6dcd96ebc316541c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xed183e2a667e630781507e289a5050f86b2c8e6e"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000604949b53b1b3f3626b63b273411c8af4d3e95f0000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xed183e2a667e630781507e289a5050f86b2c8e6e"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xed183e2a667e630781507e289a5050f86b2c8e6e"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000604949b53b1b3f3626b63b273411c8af4d3e95f0000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xed183e2a667e630781507e289a5050f86b2c8e6e"]
  is: [1534884522645582, 640960965023233, 602295498319688, 8400, 8100, 2011515629466695116]
  says: "Aave counts $15.3M of this Safe's deposits and $6.4M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner-1
  tx: "0xdc4837199046fc394cf7e919396947ed239a8b334d07f158cef8e2813eac00c0"
  to: "0xed183e2a667e630781507e289a5050f86b2c8e6e"
  ok: true
  says: "owner 0x604949b5 paid 5,000 ETH into the Safe with this transaction"
  for: [whose, notes]
- id: paid-by-owner-2
  tx: "0x91f4aaab23db6fd1fc4a4e2668d2ba35c8f51d7456687519baa57c288470a6af"
  to: "0xed183e2a667e630781507e289a5050f86b2c8e6e"
  ok: true
  says: "owner 0x604949b5 paid 5,000 ETH into the Safe with this transaction"
  for: [whose, notes]
- id: payout-to-owner
  tx: "0xbd7b3868da3be034fd97ec387d7803b32213741b609aba7c8836aaada0d2dfa0"
  to: "0x604949b53b1b3f3626b63b273411c8af4d3e95f0"
  ok: true
  says: "0xf30ba13e sent 5,000 ETH to owner 0x604949b5 with this transaction"
  for: [whose, notes]
- id: payer-is-service
  nonce: "0xf30ba13e4b04ce5dc4d254ae5fa95477800f0eb0"
  min: 1000000
  says: "0xf30ba13e had sent more than a million transactions, as an exchange paying its customers does"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 1-of-1 Safe, plain-key owner, no module, no guard (read); `swap-run` works, a stranger is refused: in-place fix, MEDIUM holds. Forged-key take run; Aave figures match."
  claims: "c97b90f237ce04bdeb808371ffab88c431cc46923b4b07c5d402e8b946aff2ad"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $8,933,197 equals the tool's figure (verify --value, deposits net of debt); Aave $15.3M of deposits less $6.4M debt is $8.9M; changed sentences match; nothing else changed."
  claims: "a3def3c8c66af0ad15c70967091ba4081dd7dcefd67a6076eeaac051c259b921"
related: []
---

## What happens

This Safe runs any transaction that its one owner signs, and that owner is an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 10,008 aEthWETH, less the $6.4M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xed183e2a667e630781507e289a5050f86b2c8e6e#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 5,004 [aEthWETH](https://etherscan.io/address/0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8?a=0xed183e2a667e630781507e289a5050f86b2c8e6e) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xed183e2a667e630781507e289a5050f86b2c8e6e: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 2 priced tokens = $8,933,197, of it $8,933,197 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Aave counts $15.3M of deposits against $6.4M of debt, so $8.9M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: owner 0x604949b5 paid in 10,000 ETH (checks paid-by-owner). 5,000 ETH of it had just come to the owner from 0xf30ba13e (check payout-to-owner), an account that pays very many others (check payer-is-service), so it is the owner's own withdrawal. At the block's prices that is worth about $15.3M, more than the $8.9M the Safe holds, net of its debt. About $6.4M left again after the first of these payments, by a count of all its transfers; the rest covers 90% of the balance or more. So the balance is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: `whose` counted again: money that left later is taken off, and where the owner's payment came from is checked (#6709).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
