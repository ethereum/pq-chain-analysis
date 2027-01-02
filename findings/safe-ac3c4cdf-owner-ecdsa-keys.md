---
id: safe-ac3c4cdf-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-2 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xac3c4cdf93f922abb4ae6344d27c2b29b36e2b00"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xac3c4cdf93f922abb4ae6344d27c2b29b36e2b00#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1225834
  whose: operator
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
  call: "0xac3c4cdf93f922abb4ae6344d27c2b29b36e2b00"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xac3c4cdf93f922abb4ae6344d27c2b29b36e2b00"
  fn: "getOwners()(address[])"
  is: ["0xc839007bfbac26fadbb52546367bfb2c5bf3d830", "0xb0cfb88890c76697e669be230385dfdd6eccc894"]
  says: "the two owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc839007bfbac26fadbb52546367bfb2c5bf3d830"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xb0cfb88890c76697e669be230385dfdd6eccc894"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xac3c4cdf93f922abb4ae6344d27c2b29b36e2b00"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xac3c4cdf93f922abb4ae6344d27c2b29b36e2b00"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xac3c4cdf93f922abb4ae6344d27c2b29b36e2b00"
  fn: "nonce()(uint256)"
  is: 4
  says: "the Safe has run 4 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xac3c4cdf93f922abb4ae6344d27c2b29b36e2b00"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xac3c4cdf93f922abb4ae6344d27c2b29b36e2b00"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x23878914efe38d27c4d67ab83ed1b93a74d4086a"
  fn: "balanceOf(address)(uint256)"
  args: ["0xac3c4cdf93f922abb4ae6344d27c2b29b36e2b00"]
  is: 1227020734161
  says: "the Safe holds 1,227,021 aEthUSDT"
  for: [what, evidence-3]
- id: taken
  call: "0xac3c4cdf93f922abb4ae6344d27c2b29b36e2b00"
  data: "0x6a76120200000000000000000000000023878914efe38d27c4d67ab83ed1b93a74d4086a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000011db0228ed1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082d74db25c905fc59f50083bd91d68c11c317831a095ed228a56b931f7f913679453c88fa62f4db4ad0b5614312b2fae95cdc74782f19c1e005698464a6f3c08531c3b1a50a3b72f8096e5498da09e699c95d1ae2f4cf4d900f1501519635697b7b9772d5ab97cdef386274b26199fb35bdf013669445ea91ce53676a0dc9471c2ab1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xac3c4cdf93f922abb4ae6344d27c2b29b36e2b00":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the aEthUSDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xac3c4cdf93f922abb4ae6344d27c2b29b36e2b00"
  data: "0x6a76120200000000000000000000000023878914efe38d27c4d67ab83ed1b93a74d4086a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000011db0228ed1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082d74db25c905fc59f50083bd91d68c11c317831a095ed228a56b931f7f913679453c88fa62f4db4ad0b5614312b2fae95cdc74782f19c1e005698464a6f3c08531c3b1a50a3b72f8096e5498da09e699c95d1ae2f4cf4d900f1501519635697b7b9772d5ab97cdef386274b26199fb35bdf013669445ea91ce53676a0dc9471c2ab1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xac3c4cdf93f922abb4ae6344d27c2b29b36e2b00"
  data: "0x6a76120200000000000000000000000023878914efe38d27c4d67ab83ed1b93a74d4086a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000011db0228ed1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082d74db25c905fc59f50083bd91d68c11c317831a095ed228a56b931f7f913679453c88fa62f4db4ad0b5614312b2fae95cdc74782f19c1e005698464a6f3c08531c3b1a50a3b72f8096e5498da09e699c95d1ae2f4cf4d900f1501519635697b7b9772d5ab97cdef386274b26199fb35bdf013669445ea91ce53676a0dc9471c2ab1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xac3c4cdf93f922abb4ae6344d27c2b29b36e2b00":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xac3c4cdf93f922abb4ae6344d27c2b29b36e2b00"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c839007bfbac26fadbb52546367bfb2c5bf3d830000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xac3c4cdf93f922abb4ae6344d27c2b29b36e2b00"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xac3c4cdf93f922abb4ae6344d27c2b29b36e2b00"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c839007bfbac26fadbb52546367bfb2c5bf3d830000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: payer-funded-owner
  tx: "0xb0d07e84f96ccc5c0baae934cddd2ada33997cf17b8b69d0b5b98b97851fa014"
  to: "0xc839007bfbac26fadbb52546367bfb2c5bf3d830"
  ok: true
  says: "0x4c5db37c sent 0.01 ETH to owner 0xc839007b with this transaction"
  for: [whose, notes]
- id: owner-ran-safe
  tx: "0xd26c5987b633125fcce6e68f8906167bd78701aaf49abe99922ca87542417771"
  to: "0xac3c4cdf93f922abb4ae6344d27c2b29b36e2b00"
  ok: true
  says: "owner 0xc839007b ran a transaction of the Safe after that"
  for: [whose, notes]
- id: paid-by-funder-1
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000004c5db37ca231fa85ef87cdc21c5a17efb593bfdb", "0x000000000000000000000000ac3c4cdf93f922abb4ae6344d27c2b29b36e2b00"]
  from: 24370763
  to: 24370763
  min: 1
  has: "000000000000000000000000000000000000000000000000000000e8d4a51000"
  says: "0x4c5db37c paid 1,000,000 USDT into the Safe"
  for: [whose, notes]
- id: paid-by-funder-2
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000004c5db37ca231fa85ef87cdc21c5a17efb593bfdb", "0x000000000000000000000000ac3c4cdf93f922abb4ae6344d27c2b29b36e2b00"]
  from: 24370753
  to: 24370753
  min: 1
  has: "0000000000000000000000000000000000000000000000000000002e9cd99200"
  says: "0x4c5db37c paid 200,200 USDT into the Safe"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c9f8-16c3-73b2-89dd-15ecfb06dc61, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-2 Safe, two plain ECDSA owners; two test keys send all 1,227,021 aEthUSDT, refused with real owners and with one key short; no modules, no guard; swapOwner is a Safe self-call, so the owners can swap in post-quantum signer contracts in place; operator whose backed by the funder's USDT payments, owner funding and owner-run Safe transaction."
  claims: "f2b8291f3b7560a42dc906d8ecb2369d5d104d7fda59efe63c1096623cb6c71d"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify.py --value gives $1,225,834 (was $28), equal to the file; only value, its words and a History line changed; selector fits the singleton."
  claims: "de4a59892ee3d22dcd97cba66a0c01ec039465149029fe82fb7c49e36eb31f61"
related: []
---

## What happens

This Safe runs any transaction that both its owners sign. Both are ECDSA keys. A quantum attacker who derives both can take all it holds, above all 1,227,021 aEthUSDT.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xac3c4cdf93f922abb4ae6344d27c2b29b36e2b00#readProxyContract) needs both its owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [aEthUSDT](https://etherscan.io/address/0x23878914efe38d27c4d67ab83ed1b93a74d4086a?a=0xac3c4cdf93f922abb4ae6344d27c2b29b36e2b00) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xac3c4cdf93f922abb4ae6344d27c2b29b36e2b00: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.01 ETH + 1 priced token = $1,225,834, of it $1,225,806 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: 0x4c5db37c paid in 1,200,200 USDT (checks paid-by-funder). 0x4c5db37c also sent owner 0xc839007b ETH, and that owner runs the Safe. At the block's prices that is worth about $1.2M, about as much as the $1.2M the Safe holds. So the balance is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from payments by an account that funded an owner, by the census's test on #6632.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
