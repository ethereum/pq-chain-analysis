---
id: gnosissafe-c3fe8b63-owner-ecdsa-keys
format: 2
title: "One forged owner key can take the money of this 1-of-1 Safe"
status: candidate
severity: MEDIUM
justification: "One forged owner key moves what it holds; its owner can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xc3fe8b63ea05e8e27b3f3358d646915d7ed931e4"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc3fe8b63ea05e8e27b3f3358d646915d7ed931e4#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3926454
  whose:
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
  call: "0xc3fe8b63ea05e8e27b3f3358d646915d7ed931e4"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xc3fe8b63ea05e8e27b3f3358d646915d7ed931e4"
  fn: "getOwners()(address[])"
  is: ["0x0b4c841f973549188c2ea380a0baf899a781a202"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x0b4c841f973549188c2ea380a0baf899a781a202"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xc3fe8b63ea05e8e27b3f3358d646915d7ed931e4"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xc3fe8b63ea05e8e27b3f3358d646915d7ed931e4"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xc3fe8b63ea05e8e27b3f3358d646915d7ed931e4"
  fn: "nonce()(uint256)"
  is: 67
  says: "the Safe has run 67 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xc3fe8b63ea05e8e27b3f3358d646915d7ed931e4"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xc3fe8b63ea05e8e27b3f3358d646915d7ed931e4"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc3fe8b63ea05e8e27b3f3358d646915d7ed931e4"]
  is: 12244819163076666475897
  says: "the Safe holds 12,245 aEthWETH"
  for: [what, evidence-3]
- id: taken
  call: "0xc3fe8b63ea05e8e27b3f3358d646915d7ed931e4"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000016205de26ed00568b7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041fbadfb4ee4ced73c122e66a2211bc92567a5d8565fd6ea8dc0db0c77ea30824d2884c65e45de3b8ab93c4f5a312a553166bf54692493acd5bfc4e038d88999451b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc3fe8b63ea05e8e27b3f3358d646915d7ed931e4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 408 of the aEthWETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xc3fe8b63ea05e8e27b3f3358d646915d7ed931e4"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000016205de26ed00568b7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041fbadfb4ee4ced73c122e66a2211bc92567a5d8565fd6ea8dc0db0c77ea30824d2884c65e45de3b8ab93c4f5a312a553166bf54692493acd5bfc4e038d88999451b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xc3fe8b63ea05e8e27b3f3358d646915d7ed931e4"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000b4c841f973549188c2ea380a0baf899a781a202000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xc3fe8b63ea05e8e27b3f3358d646915d7ed931e4"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xc3fe8b63ea05e8e27b3f3358d646915d7ed931e4"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000b4c841f973549188c2ea380a0baf899a781a202000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xc3fe8b63ea05e8e27b3f3358d646915d7ed931e4"]
  is: [1878009574620055, 1484625400750344, 36562354691900, 8400, 8100, 1062576486892618372]
  says: "Aave counts $18.8M of this Safe's deposits and $14.8M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner
  tx: "0xc6657c187a4b7a32245363d9e61a4bb2ce2a5bd10a8d084a97722bda1a4b4e67"
  to: "0xc3fe8b63ea05e8e27b3f3358d646915d7ed931e4"
  ok: true
  says: "owner 0x0b4c841f paid 24,500 ETH into the Safe with this transaction"
  for: [notes]
- id: money-came-from
  tx: "0xc32516ce3ffe85b22ab4305254aeee26cf4969acaf0875d3f7681840fb77c2db"
  to: "0x0b4c841f973549188c2ea380a0baf899a781a202"
  ok: true
  says: "0x8c11bda6 sent 1,000 ETH to owner 0x0b4c841f with this transaction"
  for: [notes]
- id: money-came-from-2
  tx: "0x727ee54e6f4da3924d5376129d8922b0cdd6b603f9c3e1cd50e58b18c96b2f0a"
  to: "0x0b4c841f973549188c2ea380a0baf899a781a202"
  ok: true
  says: "0x8c11bda6 sent 24,000 ETH to owner 0x0b4c841f with this transaction"
  for: [notes]
- id: ran-after
  tx: "0x5cd75b6b5b1eedf7023d6b034d2ecbb4a2513fad62de8a7922329aaa4a2fa3dc"
  to: "0xc3fe8b63ea05e8e27b3f3358d646915d7ed931e4"
  ok: true
  says: "owner 0x0b4c841f ran a transaction of the Safe after that"
  for: [notes]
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
  claims: "a29bd1560305b16df131c7a4893167b46992991447a933dea956a20a6d8c0496"
related: []
---

## What happens

This Safe runs any transaction that its one owner signs, and that owner is an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 12,245 aEthWETH, less the $14.8M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xc3fe8b63ea05e8e27b3f3358d646915d7ed931e4#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 408 [aEthWETH](https://etherscan.io/address/0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8?a=0xc3fe8b63ea05e8e27b3f3358d646915d7ed931e4) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xc3fe8b63ea05e8e27b3f3358d646915d7ed931e4: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $3,926,454, of it $3,926,454 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Aave counts $18.8M of deposits against $14.8M of debt, so $3.9M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: only owner 0x0b4c841f paid in, 24,500 ETH (check paid-by-owner) and later 490. Forty blocks before, 0x8c11bda6 had sent it 25,000 ETH (checks money-came-from), the only ETH it ever received beside dust. So the owner passed on another account's money, and nothing shows whose it is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: `whose` counted again: money that left later is taken off, and where the owner's payment came from is checked (#6709).
- 2026-12-31: back to a candidate with whose empty (operator before): the owner only passed the money on, by the census's rulings on #6709 and #6921.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
