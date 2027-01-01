---
id: safeproxy-7231eaee-owner-ecdsa-keys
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
  address: "0x7231eaeea108e3ea05c993cbee21f23ddd7a44bf"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7231eaeea108e3ea05c993cbee21f23ddd7a44bf#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace the ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes32,bytes)."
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
  call: "0x7231eaeea108e3ea05c993cbee21f23ddd7a44bf"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x7231eaeea108e3ea05c993cbee21f23ddd7a44bf"
  fn: "getOwners()(address[])"
  is: ["0xc98b5ef1ab3587e2c53013c822252578b9a056e2"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc98b5ef1ab3587e2c53013c822252578b9a056e2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x7231eaeea108e3ea05c993cbee21f23ddd7a44bf"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x7231eaeea108e3ea05c993cbee21f23ddd7a44bf"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x7231eaeea108e3ea05c993cbee21f23ddd7a44bf"
  fn: "nonce()(uint256)"
  is: 63
  says: "the Safe has run 63 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x7231eaeea108e3ea05c993cbee21f23ddd7a44bf"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x7231eaeea108e3ea05c993cbee21f23ddd7a44bf"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xbdfa7b7893081b35fb54027489e2bc7a38275129"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7231eaeea108e3ea05c993cbee21f23ddd7a44bf"]
  is: 1233520580719812959743
  says: "the Safe holds 1,234 aEthweETH"
  for: [what, evidence-3]
- id: taken
  call: "0x7231eaeea108e3ea05c993cbee21f23ddd7a44bf"
  data: "0x6a761202000000000000000000000000bdfa7b7893081b35fb54027489e2bc7a382751290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000088f2c37627810af000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041befbde5774519da2b7cc3407495aa33f5ae62f4d56c0726569dc143b7bf310ec5c27cccb5913d9ce5291f34ceaa6b6cd08740e92da830faf7a2330c2b8dcbcbe1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7231eaeea108e3ea05c993cbee21f23ddd7a44bf":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 0.62 of the aEthweETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x7231eaeea108e3ea05c993cbee21f23ddd7a44bf"
  data: "0x6a761202000000000000000000000000bdfa7b7893081b35fb54027489e2bc7a382751290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000088f2c37627810af000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041befbde5774519da2b7cc3407495aa33f5ae62f4d56c0726569dc143b7bf310ec5c27cccb5913d9ce5291f34ceaa6b6cd08740e92da830faf7a2330c2b8dcbcbe1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x7231eaeea108e3ea05c993cbee21f23ddd7a44bf"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c98b5ef1ab3587e2c53013c822252578b9a056e2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x7231eaeea108e3ea05c993cbee21f23ddd7a44bf"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x7231eaeea108e3ea05c993cbee21f23ddd7a44bf"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c98b5ef1ab3587e2c53013c822252578b9a056e2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x7231eaeea108e3ea05c993cbee21f23ddd7a44bf"]
  is: [210320247931208, 199607283268790, 0, 9500, 9300, 1000986698794915139]
  says: "Aave counts $2.1M of this Safe's deposits and $2.0M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0xbf10bdfe177de0336afd7fccf80a904e15386219"
  fn: "getUserSuppliedAssets(uint256,address)(uint256)"
  args: [0, "0x7231eaeea108e3ea05c993cbee21f23ddd7a44bf"]
  is: 456772447354778876187
  says: "the Safe has 457 weETH in Aave v4"
  for: [what, notes]
- id: debt-aave4
  call: "0xbf10bdfe177de0336afd7fccf80a904e15386219"
  fn: "getUserTotalDebt(uint256,address)(uint256)"
  args: [1, "0x7231eaeea108e3ea05c993cbee21f23ddd7a44bf"]
  is: 484123038781117706409
  says: "the Safe owes 484.12 WETH on Aave v4"
  for: [what, justification, notes]
- id: debt-aave4-asset
  call: "0xbf10bdfe177de0336afd7fccf80a904e15386219"
  data: "0x77778db30000000000000000000000000000000000000000000000000000000000000001"
  is: "0x000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000cca852bc40e560adc3b1cc58ca5b55638ce826c9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000"
  says: "that debt is in WETH: the reserve's first word names it"
  for: [notes]
- id: paid-by-owner
  logs: "0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000c98b5ef1ab3587e2c53013c822252578b9a056e2", "0x0000000000000000000000007231eaeea108e3ea05c993cbee21f23ddd7a44bf"]
  from: 26095702
  to: 26095702
  min: 1
  has: "00000000000000000000000000000000000000000000000f498941e664280000"
  says: "owner 0xc98b5ef1 paid 282 weETH into the Safe"
  for: [whose, notes]
- id: came-from-outside
  tx: "0x76747d7e77bfe3c586e5d2724c346fa81d29657cb212b73ee4804409335311b6"
  to: "0xc98b5ef1ab3587e2c53013c822252578b9a056e2"
  ok: true
  says: "0x20811867 paid owner 0xc98b5ef1 345 ETH"
  for: [whose, notes]
- id: passed-on
  tx: "0x4b854d8a49cd60f9378c47f2b61ea1c691071134015e5d9e0c0d27c5351282e2"
  to: "0x7231eaeea108e3ea05c993cbee21f23ddd7a44bf"
  ok: true
  says: "78 blocks later the owner paid 200 ETH into the Safe"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c8e7-026d-729e-9161-e7b375f65507, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds at block 26,738,500: one forged owner key meets the 1-of-1 threshold, the owners can swap in signer contracts, and whose is operator from the corrected whole-life reading."
  claims: "cb423f4cf9a22f11b8b6412cb22a4b6b9617ec1f48824d4dbb2dd28297775cdf"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mixed holds: the card's checks show the owner's 200 ETH payment followed 78 blocks after 345 ETH from 0x20811867; facts, 1.5.0 selector, holdings and Aave debts verified."
  claims: "dc33330770cb27d60ea7b566fb2f2b15a38a1fe399052f0d0af9584bef1dcac3"
related: []
---

## What happens

This Safe runs any transaction that its one owner signs, and that owner is an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 1,234 aEthweETH and 457 weETH in Aave v4, less the $2.7M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x7231eaeea108e3ea05c993cbee21f23ddd7a44bf#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 0.62 [aEthweETH](https://etherscan.io/address/0xbdfa7b7893081b35fb54027489e2bc7a38275129?a=0x7231eaeea108e3ea05c993cbee21f23ddd7a44bf) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- Sourcify for 0x7231eaeea108e3ea05c993cbee21f23ddd7a44bf: verified, name SafeProxy
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 1,234 aEthweETH ($2.1M), 457 weETH in Aave v4 ($0.8M). It owes $2.7M to Aave, $2.0M on version 3 and 484.12 WETH ($0.7M) on version 4. `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $2.1M of deposits against $2.0M of debt, so $0.1M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. The amount in it is what passed, not the most that can leave.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. The owners' accounts, with their own smart accounts, paid in $9.5M and took out $6.4M. $1.1M of what they paid in had come to an owner within a week before from 0x20811867, which gave no owner most of its ETH apart from that money, so nothing shows whose that part is (checks came-from-outside, passed-on). Other accounts left $1k. So part is the owners' own (check paid-by-owner) and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2026-12-31: a check of the debt on Aave v4 added (#6934).
- 2026-12-31: `whose` from operator to mixed: part of what an owner paid in was others' money passing through (#6921).
- 2027-01-01: a line taken out that no check backed, on how much of a deposit can leave before the debt is repaid (#7096).
