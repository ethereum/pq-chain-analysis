---
id: gnosissafe-ffcec675-owner-ecdsa-keys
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
  address: "0xffcec675de3af138fc125737236f62200b668450"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xffcec675de3af138fc125737236f62200b668450#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 5689865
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
  call: "0xffcec675de3af138fc125737236f62200b668450"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xffcec675de3af138fc125737236f62200b668450"
  fn: "getOwners()(address[])"
  is: ["0x4c78f5df4707ab87e73ef12bce0a368016c8f24c"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x4c78f5df4707ab87e73ef12bce0a368016c8f24c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xffcec675de3af138fc125737236f62200b668450"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xffcec675de3af138fc125737236f62200b668450"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xffcec675de3af138fc125737236f62200b668450"
  fn: "nonce()(uint256)"
  is: 34
  says: "the Safe has run 34 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xffcec675de3af138fc125737236f62200b668450"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xffcec675de3af138fc125737236f62200b668450"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0xffcec675de3af138fc125737236f62200b668450"]
  is: 7244587825586024775874
  says: "the Safe holds 7,245 aEthwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0xffcec675de3af138fc125737236f62200b668450"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000622eb690f98ba52030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041fea89bbcd80eb202c4c8fc88116aec5fe380947bbf7083d326ad0e90373149dd08da8155bf9cde4e27c3f4d90e292da4d0d3502c07e865acadd0f915e3fd5a191c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xffcec675de3af138fc125737236f62200b668450":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 1,811 of the aEthwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xffcec675de3af138fc125737236f62200b668450"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000622eb690f98ba52030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041fea89bbcd80eb202c4c8fc88116aec5fe380947bbf7083d326ad0e90373149dd08da8155bf9cde4e27c3f4d90e292da4d0d3502c07e865acadd0f915e3fd5a191c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xffcec675de3af138fc125737236f62200b668450"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004c78f5df4707ab87e73ef12bce0a368016c8f24c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xffcec675de3af138fc125737236f62200b668450"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xffcec675de3af138fc125737236f62200b668450"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004c78f5df4707ab87e73ef12bce0a368016c8f24c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xffcec675de3af138fc125737236f62200b668450"]
  is: [1392554889816548, 819478079810495, 280640283144577, 8200, 7900, 1393441798850353078]
  says: "Aave counts $13.9M of this Safe's deposits and $8.2M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner-1
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000004c78f5df4707ab87e73ef12bce0a368016c8f24c", "0x000000000000000000000000ffcec675de3af138fc125737236f62200b668450"]
  from: 26563310
  to: 26563310
  min: 1
  has: "00000000000000000000000000000000000000000000004b201c49664cb64f4c"
  says: "owner 0x4c78f5df paid 1,386 wstETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-2
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000004c78f5df4707ab87e73ef12bce0a368016c8f24c", "0x000000000000000000000000ffcec675de3af138fc125737236f62200b668450"]
  from: 24378756
  to: 24378756
  min: 1
  has: "00000000000000000000000000000000000000000000001edb8262e9ea79a8ea"
  says: "owner 0x4c78f5df paid 569 wstETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-3
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000004c78f5df4707ab87e73ef12bce0a368016c8f24c", "0x000000000000000000000000ffcec675de3af138fc125737236f62200b668450"]
  from: 24396239
  to: 24396239
  min: 1
  has: "00000000000000000000000000000000000000000000001d2dc1bc36e2bbe453"
  says: "owner 0x4c78f5df paid 538 wstETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-4
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000004c78f5df4707ab87e73ef12bce0a368016c8f24c", "0x000000000000000000000000ffcec675de3af138fc125737236f62200b668450"]
  from: 24395495
  to: 24395495
  min: 1
  has: "00000000000000000000000000000000000000000000001c433d02e9eb3f39d1"
  says: "owner 0x4c78f5df paid 521 wstETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-5
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000004c78f5df4707ab87e73ef12bce0a368016c8f24c", "0x000000000000000000000000ffcec675de3af138fc125737236f62200b668450"]
  from: 24356438
  to: 24356438
  min: 1
  has: "00000000000000000000000000000000000000000000001a75797981893b3496"
  says: "owner 0x4c78f5df paid 488 wstETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-6
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000004c78f5df4707ab87e73ef12bce0a368016c8f24c", "0x000000000000000000000000ffcec675de3af138fc125737236f62200b668450"]
  from: 24364040
  to: 24364040
  min: 1
  has: "00000000000000000000000000000000000000000000001a7426a8eb09ceebbd"
  says: "owner 0x4c78f5df paid 488 wstETH into the Safe"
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
  claims: "4a308e94f65e3e3ab824f4cf5deb2749089d0ca344801ce580a10c5d34b1d9aa"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $5,689,865 equals the tool's figure (verify --value, deposits net of debt); Aave $13.9M of deposits less $8.2M debt is $5.7M; changed sentences match; nothing else changed."
  claims: "33cfc0d7a0bf3e4b2b326d34bda4a0d854805d886faa6c8f9ccfb6f23c6d6d80"
related: []
---

## What happens

This Safe runs any transaction that its one owner signs, and that owner is an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 7,245 aEthwstETH, less the $8.2M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xffcec675de3af138fc125737236f62200b668450#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 1,811 [aEthwstETH](https://etherscan.io/address/0x0b925ed163218f6662a35e0f0371ac234f9e9371?a=0xffcec675de3af138fc125737236f62200b668450) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xffcec675de3af138fc125737236f62200b668450: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $5,689,865, of it $5,689,865 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Aave counts $13.9M of deposits against $8.2M of debt, so $5.7M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: owner 0x4c78f5df paid in 3,991 wstETH (checks paid-by-owner). At the block's prices that is worth about $7.6M, more than the $5.7M the Safe holds, net of its debt. About $1.6M left again after the first of these payments, by a count of all its transfers; the rest covers 90% of the balance or more. So the balance is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: `whose` counted again: money that left later is taken off, and where the owner's payment came from is checked (#6709).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
