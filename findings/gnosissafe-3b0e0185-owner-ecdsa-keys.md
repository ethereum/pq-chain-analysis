---
id: gnosissafe-3b0e0185-owner-ecdsa-keys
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
  address: "0x3b0e01854a746d0608f0137f68194e942249a0a6"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3b0e01854a746d0608f0137f68194e942249a0a6#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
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
  call: "0x3b0e01854a746d0608f0137f68194e942249a0a6"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x3b0e01854a746d0608f0137f68194e942249a0a6"
  fn: "getOwners()(address[])"
  is: ["0xc13e09c5baa0b807a0c03fa8f55b930265b30e86"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc13e09c5baa0b807a0c03fa8f55b930265b30e86"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x3b0e01854a746d0608f0137f68194e942249a0a6"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x3b0e01854a746d0608f0137f68194e942249a0a6"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x3b0e01854a746d0608f0137f68194e942249a0a6"
  fn: "nonce()(uint256)"
  is: 30
  says: "the Safe has run 30 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x3b0e01854a746d0608f0137f68194e942249a0a6"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x3b0e01854a746d0608f0137f68194e942249a0a6"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3b0e01854a746d0608f0137f68194e942249a0a6"]
  is: 949775115842992101532
  says: "the Safe holds 950 aEthwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0x3b0e01854a746d0608f0137f68194e942249a0a6"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000001b75bf7db9ae69c8d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041faebb77be5027fab6fda24cdd0a36a385fb4f4c56e624401df4b896e2e7cf4b702d0ddb2d0fa23d13fc592206cb3b35cedb73406d412dc526d26ac1f871083031b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3b0e01854a746d0608f0137f68194e942249a0a6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 31.66 of the aEthwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x3b0e01854a746d0608f0137f68194e942249a0a6"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000001b75bf7db9ae69c8d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041faebb77be5027fab6fda24cdd0a36a385fb4f4c56e624401df4b896e2e7cf4b702d0ddb2d0fa23d13fc592206cb3b35cedb73406d412dc526d26ac1f871083031b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x3b0e01854a746d0608f0137f68194e942249a0a6"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c13e09c5baa0b807a0c03fa8f55b930265b30e86000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x3b0e01854a746d0608f0137f68194e942249a0a6"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x3b0e01854a746d0608f0137f68194e942249a0a6"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c13e09c5baa0b807a0c03fa8f55b930265b30e86000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x3b0e01854a746d0608f0137f68194e942249a0a6"]
  is: [182565801345123, 164979990001111, 4806205249853, 9500, 9300, 1051263921622851933]
  says: "Aave counts $1.8M of this Safe's deposits and $1.6M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner
  logs: "0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000c13e09c5baa0b807a0c03fa8f55b930265b30e86", "0x0000000000000000000000003b0e01854a746d0608f0137f68194e942249a0a6"]
  from: 24371469
  to: 24371469
  min: 1
  has: "0000000000000000000000000000000000000000000000022b1c8c1227a00000"
  says: "owner 0xc13e09c5 paid 40 weETH into the Safe"
  for: [whose, notes]
- id: payer-funded
  logs: "0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000c13e09c5baa0b807a0c03fa8f55b930265b30e86", "0x0000000000000000000000003310d950c027c03bd2bb37f48b617aad773fa7fe"]
  from: 24371542
  to: 24371542
  min: 1
  has: "00000000000000000000000000000000000000000000000340130b00ae76b3cc"
  says: "the owner paid 59.96 weETH into Safe 0x3310d950"
  for: [whose, notes]
- id: paid-by-safe
  logs: "0x12b54025c112aa61face2cdb7118740875a566e9"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000003310d950c027c03bd2bb37f48b617aad773fa7fe", "0x0000000000000000000000003b0e01854a746d0608f0137f68194e942249a0a6"]
  from: 24921669
  to: 24921669
  min: 1
  has: "00000000000000000000000000000000000000000000000a8b4d58222b1bc0e0"
  says: "Safe 0x3310d950 paid 195 spwstETH into this Safe"
  for: [whose, notes]
- id: payer-owner
  call: "0x3310d950c027c03bd2bb37f48b617aad773fa7fe"
  fn: "getOwners()(address[])"
  is: ["0xc13e09c5baa0b807a0c03fa8f55b930265b30e86"]
  at: 24921669
  says: "that paying Safe had one owner then, 0xc13e09c5"
  for: [whose, notes]
- id: payer-need
  call: "0x3310d950c027c03bd2bb37f48b617aad773fa7fe"
  fn: "getThreshold()(uint256)"
  is: 1
  at: 24921669
  says: "and needed one signature"
  for: [whose, notes]
- id: same-owner
  call: "0x3b0e01854a746d0608f0137f68194e942249a0a6"
  fn: "getOwners()(address[])"
  is: ["0xc13e09c5baa0b807a0c03fa8f55b930265b30e86"]
  at: 24921669
  says: "this Safe had the same one owner then"
  for: [whose, notes]
- id: same-need
  call: "0x3b0e01854a746d0608f0137f68194e942249a0a6"
  fn: "getThreshold()(uint256)"
  is: 1
  at: 24921669
  says: "and needed one signature"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c8e7-1289-74e3-bb66-55157c0c84dd, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 1-of-1 Safe whose single owner is a plain ECDSA key, no module or guard; simulation sends 31.66 aEthwstETH with one test key and refuses with the real owner."
  claims: "1ad47941967006dc76d3b9e7fcb20f73e32d399945a88bc2db4e41c4458f504d"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Held-today shares are 100/100/100; payers are only the owner and his own Safe 0x3310d950 (same owner, funded only by him); his weETH was a swap of his own stETH; Aave debt $1.65M read; selector ok."
  claims: "9919b9e626fd27b2988da2995f07eeb1ea55e106fe6484147e8071d4f5b8f2c7"
related: []
---

## What happens

This Safe runs any transaction that its one owner signs, and that owner is an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 950 aEthwstETH, less the $1.6M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x3b0e01854a746d0608f0137f68194e942249a0a6#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 31.66 [aEthwstETH](https://etherscan.io/address/0x0b925ed163218f6662a35e0f0371ac234f9e9371?a=0x3b0e01854a746d0608f0137f68194e942249a0a6) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x3b0e01854a746d0608f0137f68194e942249a0a6: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $1,825,658 at the block, by those protocols' own prices, before the debt against them.
- Aave counts $1.8M of deposits against $1.6M of debt, so $0.2M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, not re-run here beyond the checks. Two accounts paid in, and none took anything out. The owner paid $85k (check paid-by-owner). Safe 0x3310d950 moved over a position: $374k of wstETH in Spark (paid-by-safe) with $275k of debt, so about $98k net. That Safe has the same one owner (payer-owner to same-need). He is the only account from outside that ever paid into it, $102k in all (payer-funded), and took out $6k. Nobody had sent him money in the week before either payment. So the money is read as the owner's own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: `whose` changed from open to mixed: payers read again by full address, equal payments each counted (#6709).
- 2027-01-01: `whose` from mixed to operator: the other payer is a Safe of the same owner, and only he paid into it (#6709).
