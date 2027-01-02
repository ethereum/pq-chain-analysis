---
id: safe-03962e77-owner-ecdsa-keys
format: 2
title: "One forged owner key can empty this 1-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "One forged owner key moves all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x03962e77414724b9799285216c5036c614f08c72"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x03962e77414724b9799285216c5036c614f08c72#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1015128
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: checked
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: exec
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 203
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes any call with any value
  for: [what, justification]
- id: ecdsa
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary signature slot is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: owner-match
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be a current owner; the owner's account is not asked
  for: [what, evidence-1, justification]
- id: legacy-1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: legacy-magic
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the answer expected is the legacy magic 0x20c13b0b
  for: [action, notes]
- id: legacy-bytecode
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 6320c13b0b
  says: the singleton pushes the legacy selector 0x20c13b0b
  for: [action, notes]
- id: no-final-1271
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for: [action, notes]
- id: swap
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification]
- id: swap-set
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for: [action]
- id: self-call
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner changes need a Safe transaction, so one owner approves them
  for: [action, justification]
- id: threshold
  call: "0x03962e77414724b9799285216c5036c614f08c72"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x03962e77414724b9799285216c5036c614f08c72"
  fn: "getOwners()(address[])"
  is: ["0x7dbb1ec9ff789ab95d52d6ad8a78205f54e78015", "0x831260f9c0709e1e4d883f8efc7bcbab7ac8bd28", "0xde52f4f761f2978d9fbd1fb14fe7eecd0450455b"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x7dbb1ec9ff789ab95d52d6ad8a78205f54e78015"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x831260f9c0709e1e4d883f8efc7bcbab7ac8bd28"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xde52f4f761f2978d9fbd1fb14fe7eecd0450455b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x03962e77414724b9799285216c5036c614f08c72"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x03962e77414724b9799285216c5036c614f08c72"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x03962e77414724b9799285216c5036c614f08c72"
  fn: "nonce()(uint256)"
  is: 6
  says: "the Safe has run 6 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x03962e77414724b9799285216c5036c614f08c72"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x03962e77414724b9799285216c5036c614f08c72"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x23878914efe38d27c4d67ab83ed1b93a74d4086a"
  fn: "balanceOf(address)(uint256)"
  args: ["0x03962e77414724b9799285216c5036c614f08c72"]
  is: 711817610524
  says: "the Safe holds 711,818 aEthUSDT"
  for: [what, evidence-3]
- id: taken
  call: "0x03962e77414724b9799285216c5036c614f08c72"
  data: "0x6a76120200000000000000000000000023878914efe38d27c4d67ab83ed1b93a74d4086a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000a5bba2c51c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410f57550c974b47208861b1b93396aa8870f0784d1c8704ed4a58d4bbedf36ef613f058ffa0d856c546fc80347bd503348e01b93171182fcb72d55bdf9dcefb6f1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x03962e77414724b9799285216c5036c614f08c72":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends all of the aEthUSDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x03962e77414724b9799285216c5036c614f08c72"
  data: "0x6a76120200000000000000000000000023878914efe38d27c4d67ab83ed1b93a74d4086a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000a5bba2c51c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410f57550c974b47208861b1b93396aa8870f0784d1c8704ed4a58d4bbedf36ef613f058ffa0d856c546fc80347bd503348e01b93171182fcb72d55bdf9dcefb6f1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x03962e77414724b9799285216c5036c614f08c72"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007dbb1ec9ff789ab95d52d6ad8a78205f54e78015000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x03962e77414724b9799285216c5036c614f08c72"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x03962e77414724b9799285216c5036c614f08c72"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007dbb1ec9ff789ab95d52d6ad8a78205f54e78015000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x68215b6533c47ff9f7125ac95adf00fe4a62f79e"
  fn: "balanceOf(address)(uint256)"
  args: ["0x03962e77414724b9799285216c5036c614f08c72"]
  is: 252056098922
  says: "the Safe holds 252,056 aHorRwaUSDC"
  for: [what, notes]
- id: taken-2
  call: "0x03962e77414724b9799285216c5036c614f08c72"
  data: "0x6a76120200000000000000000000000068215b6533c47ff9f7125ac95adf00fe4a62f79e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000000000000000003aafb6d86a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004107aabc18042f6551243a09639ed4de81c6e98e74472aaf54dd9192bfe9dc08075ccef91405d2f01e7449f16a39f55dde5c9cd900b372cf7f803d4f8269160b991c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x03962e77414724b9799285216c5036c614f08c72":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 252,056 aHorRwaUSDC to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0x2a1fbcb52ed4d9b23dad17e1e8aed4bb0e6079b8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x03962e77414724b9799285216c5036c614f08c72"]
  is: 225300603711
  says: "the Safe holds 225,301 aEthLidoUSDC"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 1-of-3 Safe, no module or guard, one owner 7702-delegated; taken, refused and swap-run ok; name and code settle; usd 0 with whose=operator is explained and has no contradiction; MEDIUM holds."
  claims: "48e6de33d85b4995ae1e5b46360db9c6371a5337b9202f8140b1901102941400"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: holds-2/holds-3 (252,056 aHorRwaUSDC, 225,301 aEthLidoUSDC) pass with taken-2; the front names the three largest; no Aave debt (read zero); self-call wording fixed to one owner; MEDIUM unchanged."
  claims: "da98ba9c708248cbbf943f45848b749751e96f6277c0e834b5a601476f81211f"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mixed follows: payers 0xe295d4eb ($730k) and 0xb3004cd9 ($486k) sent the signer 0x31b08ba1 only 0.0054 and 0.0078 ETH, far below half; its share left $44k (3.5%, over 1%); the rest unshown."
  claims: "649b17285b41e244b8b3a47324fa627cd97f8700ea726b3352cd51e474d39ba9"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $1,015,128 equals the tool's figure (verify --value, deposits net of debt); aEthUSDT, aEthLidoUSDC, aEthWETH and aEthUSDC sum to $1.02M; changed text matches; nothing else changed."
  claims: "add075c96a59d8ed2b918d69be17375a404c4c02dc71563e88b9eed6c6a3ad05"
related: []
---

## What happens

This Safe runs any transaction that one of its three owners signs. All three owners are ECDSA keys. A quantum attacker who derives one of them can take all it holds, above all 711,818 aEthUSDT, 252,056 aHorRwaUSDC and 225,301 aEthLidoUSDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x03962e77414724b9799285216c5036c614f08c72#readProxyContract) needs one of its three owners; one of them carries an EIP-7702 delegation.
- In a simulation, one test key in the owner's place makes the Safe send all its [aEthUSDT](https://etherscan.io/address/0x23878914efe38d27c4d67ab83ed1b93a74d4086a?a=0x03962e77414724b9799285216c5036c614f08c72) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x03962e77414724b9799285216c5036c614f08c72: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $1,015,128, of it $1,015,128 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 711,818 aEthUSDT ($0.7M), 252,056 aHorRwaUSDC ($0.3M), 225,301 aEthLidoUSDC ($0.2M), 34.99 aEthWETH ($54k), 25,136 aEthUSDC ($25k). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. 0x31b08ba1 left $44k, and it was an owner before. 0xe295d4eb left $730k and 0xb3004cd9 left $486k. Each had sent that former owner a little ETH, a small part of what it ran the Safe with, so nothing shows whose that money is. No other account paid in. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: `whose` changed from open to operator: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: `whose` operator to mixed: two payers aren't tied to an owner by the census's ruling on #6753 (#6921).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
