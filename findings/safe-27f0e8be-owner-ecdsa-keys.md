---
id: safe-27f0e8be-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-4 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x27f0e8beccfa594f4b08c24226ce75c535b900ea"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x27f0e8beccfa594f4b08c24226ce75c535b900ea#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2492747
  whose: mixed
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
  call: "0x27f0e8beccfa594f4b08c24226ce75c535b900ea"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x27f0e8beccfa594f4b08c24226ce75c535b900ea"
  fn: "getOwners()(address[])"
  is: ["0x317990f7cf2d9b18b54428c510988e50164396a5", "0x8ef3c7d27031d469e2fa3345817d4adc91cbabf2", "0xb9fc7a5e4147e013e20348d94ad2badadf4d2045", "0x4db68b7b3b548888e145c501b75df4aefa91ba18"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x317990f7cf2d9b18b54428c510988e50164396a5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x8ef3c7d27031d469e2fa3345817d4adc91cbabf2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xb9fc7a5e4147e013e20348d94ad2badadf4d2045"
  is: contract
  says: "this owner is itself a contract wallet"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x4db68b7b3b548888e145c501b75df4aefa91ba18"
  is: contract
  says: "this owner is itself a contract wallet"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x27f0e8beccfa594f4b08c24226ce75c535b900ea"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x27f0e8beccfa594f4b08c24226ce75c535b900ea"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x27f0e8beccfa594f4b08c24226ce75c535b900ea"
  fn: "nonce()(uint256)"
  is: 280
  says: "the Safe has run 280 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x27f0e8beccfa594f4b08c24226ce75c535b900ea"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x27f0e8beccfa594f4b08c24226ce75c535b900ea"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0x27f0e8beccfa594f4b08c24226ce75c535b900ea"]
  is: 1772757985981635461182
  says: "the Safe holds 1,773 aEthwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0x27f0e8beccfa594f4b08c24226ce75c535b900ea"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000300cfac5e35225c01f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082cdd259f43f988a0a4aff26de657fd4e1c5464d5e52b3aef8e97c0cad156774560605ba8f738bdaa1a891f0e5ee34399e0759469a624fc6ef957ced7d696d9ea11cfa6aefde35f49a032e26787ad2bcc7cf7cadf865488f9398e90f8057d5c7e82875beb9116799261d1248146ae2109050683016040cbb621527c75ad6da149d751c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x27f0e8beccfa594f4b08c24226ce75c535b900ea":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 886 of the aEthwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x27f0e8beccfa594f4b08c24226ce75c535b900ea"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000300cfac5e35225c01f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082cdd259f43f988a0a4aff26de657fd4e1c5464d5e52b3aef8e97c0cad156774560605ba8f738bdaa1a891f0e5ee34399e0759469a624fc6ef957ced7d696d9ea11cfa6aefde35f49a032e26787ad2bcc7cf7cadf865488f9398e90f8057d5c7e82875beb9116799261d1248146ae2109050683016040cbb621527c75ad6da149d751c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x27f0e8beccfa594f4b08c24226ce75c535b900ea"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000300cfac5e35225c01f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082cdd259f43f988a0a4aff26de657fd4e1c5464d5e52b3aef8e97c0cad156774560605ba8f738bdaa1a891f0e5ee34399e0759469a624fc6ef957ced7d696d9ea11cfa6aefde35f49a032e26787ad2bcc7cf7cadf865488f9398e90f8057d5c7e82875beb9116799261d1248146ae2109050683016040cbb621527c75ad6da149d751c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x27f0e8beccfa594f4b08c24226ce75c535b900ea":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x27f0e8beccfa594f4b08c24226ce75c535b900ea"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000317990f7cf2d9b18b54428c510988e50164396a5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x27f0e8beccfa594f4b08c24226ce75c535b900ea"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x27f0e8beccfa594f4b08c24226ce75c535b900ea"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000317990f7cf2d9b18b54428c510988e50164396a5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x27f0e8beccfa594f4b08c24226ce75c535b900ea"]
  is: [340759593405905, 103714902005238, 165485176785426, 8200, 7900, 2694143861590209808]
  says: "Aave counts $3.4M of this Safe's deposits and $1.0M of its debt"
  for: [what, justification, notes]
- id: validators
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/validators/27f0e8be.tsv"
  says: "the Safe's 1 active validator at the block, with 300 ETH; the credentials name this Safe"
  for: [what, evidence-3, notes]
- id: beacon-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the chain names the same beacon block as the validators' record"
  for: [notes]
- id: exits-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/exits-all.txt"
  says: "two test keys order its validator to exit, then send away the ETH and the stake; with one key fewer it is refused"
  for: [what, evidence-3, notes]
- id: exits-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/All.t.sol"
  says: "the test behind that output"
  for: [notes]
- id: exit-queue
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/README.md"
  says: "how long exits and merges wait, by the consensus spec and the exits scheduled at the block"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-4 Safe; its two plain ECDSA keys alone meet threshold 2; two test keys send 886 aEthwstETH, refused with real owners; no module or guard; Aave debt $1.0M; mixed whose stated."
  claims: "245dd4efea6ee4ef01689aa491911dad1a71d42261ad0be2369c3b34164d4058"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 32 checks re-run ok: 2-of-4 Safe (two plain keys, two contract wallets), 1 validator (300.45 ETH) with credentials to the Safe, exit run, 1,773 aEthwstETH and Aave debt backed."
  claims: "d05fb43e596a3bfbe228423237541e9bc46885caacbdf111a51b63212c405746"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $2,492,747 equals the tool's figure (verify --value, deposits net of debt); Aave $3.4M of deposits less $1.0M debt is $2.4M, as the card says; changed text matches; nothing else changed."
  claims: "4d272351adc921edab0943e927f1b486dbd58c497ccd12783219ce68f2ac8edb"
related: []
---

## What happens

This Safe obeys two of its four owners: two ECDSA keys and two contract wallets. A quantum attacker who derives both keys takes what it holds, above all 1,773 aEthwstETH less the $1.0M it owes Aave. It can also order the Safe's validator to exit, and its 300 ETH arrives three to five weeks later.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x27f0e8beccfa594f4b08c24226ce75c535b900ea#readProxyContract) needs two of its four owners, two keys and two contract wallets. On a fork, two test keys also order [its validator](https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/exits-all.txt) to exit; [its withdrawals](https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/validators/27f0e8be.tsv) pay out to this Safe.
- In a simulation, two test keys in the owners' places make the Safe send 886 [aEthwstETH](https://etherscan.io/address/0x0b925ed163218f6662a35e0f0371ac234f9e9371?a=0x27f0e8beccfa594f4b08c24226ce75c535b900ea) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

The Safe is also the withdrawal address of a validator. A withdrawal address can order an exit without the validator's key (EIP-7002). The exits already scheduled fill about 20 days, then come a fixed delay of 1.1 days and up to about six days until the sweep pays it out. The wait is no defence: nothing in the spec undoes an accepted exit, and the attacker holds the Safe when the ETH arrives.

What the beacon chain does with the order follows from its spec and wasn't run.

### Checks

- `value.usd` doesn't count the 300.45 ETH in validators (census ruling on #209, 2026-12-31).
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xff51a5898e281db6dfc7855790607438df2ca44b
- Sourcify for 0xff51a5898e281db6dfc7855790607438df2ca44b: verified, name Safe
- value at block 26,738,500: 86.30 ETH + 3 priced tokens = $2,492,747, of it $2,360,438 on deposit, net of debt
- The owners that are contract wallets are not needed for the attack: the plain keys are enough. Who controls them was not read; they have to change their own keys too, or the owners replace them.
- No module and no guard at the block, so no other key set moves the money.
- Aave counts $3.4M of deposits against $1.0M of debt, so $2.4M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. The owners' accounts paid in $5.7M and took out $3.0M. 0x8c991297 left $138k, and it was an owner before. Other accounts left $14.7M, the largest 0xbb98f2a8 with $6.5M, and nothing shows whose that is. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: the validators' stake added (#6709).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
