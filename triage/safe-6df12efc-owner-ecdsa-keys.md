---
id: safe-6df12efc-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1092508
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
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  fn: "getOwners()(address[])"
  is: ["0xad8073a3dcdc2b14493983586499aba7f7a26380", "0xab4c2e687dd66d3b9d81efa4db900bcdd7b77b66", "0xddbdc4a3af9daa4005c039be8329c1f03f01edb9"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xad8073a3dcdc2b14493983586499aba7f7a26380"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xab4c2e687dd66d3b9d81efa4db900bcdd7b77b66"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xddbdc4a3af9daa4005c039be8329c1f03f01edb9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  fn: "nonce()(uint256)"
  is: 485
  says: "the Safe has run 485 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x12b54025c112aa61face2cdb7118740875a566e9"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"]
  is: 1599939770083422602781
  says: "the Safe holds 1,600 spwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000001720f7711440ae45e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082dbb06d8fb64c43dac199111004bf2a8b8bf3250c73a88eabcc45ffe894e7024d7736ae36c4d72de54036bde90380031bb09cdc2f878a0df0ee0faefc6d453e8b1c74933ea4c2403d4b200db31ed8c1e1ebb04b0941a1d67454a5699d478cb91f15490d7a4689865c0594a08ee00f970475fa5dce50fd147a34ce7f24ee9fc4ce3c1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 26.67 of the spwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000001720f7711440ae45e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082dbb06d8fb64c43dac199111004bf2a8b8bf3250c73a88eabcc45ffe894e7024d7736ae36c4d72de54036bde90380031bb09cdc2f878a0df0ee0faefc6d453e8b1c74933ea4c2403d4b200db31ed8c1e1ebb04b0941a1d67454a5699d478cb91f15490d7a4689865c0594a08ee00f970475fa5dce50fd147a34ce7f24ee9fc4ce3c1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000001720f7711440ae45e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082dbb06d8fb64c43dac199111004bf2a8b8bf3250c73a88eabcc45ffe894e7024d7736ae36c4d72de54036bde90380031bb09cdc2f878a0df0ee0faefc6d453e8b1c74933ea4c2403d4b200db31ed8c1e1ebb04b0941a1d67454a5699d478cb91f15490d7a4689865c0594a08ee00f970475fa5dce50fd147a34ce7f24ee9fc4ce3c1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ad8073a3dcdc2b14493983586499aba7f7a26380000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ad8073a3dcdc2b14493983586499aba7f7a26380000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-spark
  call: "0xc13e21b648a5ee794902342038ff3adab66be987"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"]
  is: [307419485305334, 276475423631644, 6350502849263, 9300, 9200, 1034088735911926083]
  says: "Spark counts $3.1M of this Safe's deposits and $2.8M of its debt"
  for: [what, justification, notes]
- id: signer-funded
  tx: "0x86202d80b95ef89229090d9fb63ef780660113b2019db43076407ae11107469b"
  to: "0xd09f16830172e6073e8e5ee5053f35010f1c7d7a"
  ok: true
  says: "Safe 0xd09f1683 sent signer 0xad8073a3 2 ETH, the first of eight such payments"
  for: [notes, whose]
- id: signer-funded-again
  tx: "0xc1eff427d5b53acb1b5f4eec55b878bd73e710d18645f6eadd8ccee59c333732"
  to: "0xd09f16830172e6073e8e5ee5053f35010f1c7d7a"
  ok: true
  says: "the last of them, 16 ETH in all"
  for: [notes, whose]
- id: signer-runs
  nonce: "0xad8073a3dcdc2b14493983586499aba7f7a26380"
  min: 470
  says: "that signer has sent 470 transactions or more"
  for: [notes, whose]
- id: payer-pays
  logs: "0xdc035d45d973e3ec169d2276ddab16f1e407384f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000d09f16830172e6073e8e5ee5053f35010f1c7d7a", "0x0000000000000000000000006df12efc08304fd9b0b727d0ab7b07c8a5ddac72"]
  from: 23136727
  to: 23136727
  has: "0000000000000000000000000000000000000000000423068976ec45e4e21c4e"
  says: "0xd09f1683 paid 5,001,107 USDS into this Safe, its largest payment"
  for: [notes, whose]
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

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take what it holds, above all 1,600 spwstETH, less the $2.8M it owes Spark.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 26.67 [spwstETH](https://etherscan.io/address/0x12b54025c112aa61face2cdb7118740875a566e9?a=0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.03 ETH + 10 priced tokens = $1,092,508
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $3,074,195 at the block, by those protocols' own prices, before the debt against them.
- Spark counts $3.1M of deposits against $2.8M of debt, so $0.3M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here beyond the checks. Others left $22.0M, the largest Safe 0xd09f1683 with $13.0M. That Safe also sent signer 0xad8073a3 16 ETH, nearly all it ever got, and the signer then ran this Safe 470 times. A payer that funded a signer who ran the Safe counts as an owner (census ruling on #6709). Nothing shows whose the other $9.0M is. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` changed from mixed to open: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: `whose` set to mixed: a payer funded a signer who then ran the Safe (#6753).
