---
id: safe-14bcd9da-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 35631646
  whose:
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
  call: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
  fn: "getOwners()(address[])"
  is: ["0xf57fdac97d50d58d092fca367e710a5c50d65146", "0x8336f299a91a453b970e92a626ef89dd4d627c92", "0x53d10544b04b6860e7f15e806f8d915e4cb92de6", "0x40e6f00b065ac26288870fb24e8a82f3c0ad2c56", "0x2278a9463774fc0b538b7d52087a00405ca9e1ac"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xf57fdac97d50d58d092fca367e710a5c50d65146"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x8336f299a91a453b970e92a626ef89dd4d627c92"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x53d10544b04b6860e7f15e806f8d915e4cb92de6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x40e6f00b065ac26288870fb24e8a82f3c0ad2c56"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x2278a9463774fc0b538b7d52087a00405ca9e1ac"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
  fn: "nonce()(uint256)"
  is: 186
  says: "the Safe has run 186 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"]
  is: 35299974668251
  says: "the Safe holds 35,299,975 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000201aea735fdb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c310907bf3804ab03387251ae1d56e0be3210cf8f2ed044e2bb50c93efa5c8b28f7f0875b5e778d1cda3aa9f083b23f46e4cebb8ed00725504f3b830e74c6ed3941cb5691b8a9653969b45cfa252738146c1433df7212169ea3fadc7c3355b85f2357813a2b8dd49ea5eeb0a20b0dff26eed6071aa28a6a0d3a4099b722d1ba63c501ca2a6e1a544d626a3d2b9d3db10576eae7ed839f1d08338db0ff1ec430e92ff3f7e15f36a523676e47372f30e6fed66347956ca962afacdd970400dd0553922fd1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000201aea735fdb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c310907bf3804ab03387251ae1d56e0be3210cf8f2ed044e2bb50c93efa5c8b28f7f0875b5e778d1cda3aa9f083b23f46e4cebb8ed00725504f3b830e74c6ed3941cb5691b8a9653969b45cfa252738146c1433df7212169ea3fadc7c3355b85f2357813a2b8dd49ea5eeb0a20b0dff26eed6071aa28a6a0d3a4099b722d1ba63c501ca2a6e1a544d626a3d2b9d3db10576eae7ed839f1d08338db0ff1ec430e92ff3f7e15f36a523676e47372f30e6fed66347956ca962afacdd970400dd0553922fd1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000201aea735fdb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c310907bf3804ab03387251ae1d56e0be3210cf8f2ed044e2bb50c93efa5c8b28f7f0875b5e778d1cda3aa9f083b23f46e4cebb8ed00725504f3b830e74c6ed3941cb5691b8a9653969b45cfa252738146c1433df7212169ea3fadc7c3355b85f2357813a2b8dd49ea5eeb0a20b0dff26eed6071aa28a6a0d3a4099b722d1ba63c501ca2a6e1a544d626a3d2b9d3db10576eae7ed839f1d08338db0ff1ec430e92ff3f7e15f36a523676e47372f30e6fed66347956ca962afacdd970400dd0553922fd1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f57fdac97d50d58d092fca367e710a5c50d65146000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f57fdac97d50d58d092fca367e710a5c50d65146000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 35,299,975 USDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.56 ETH + 4 priced tokens = $35,631,646
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: USDC worth $35,290,830, USDT worth $339,957, ETH worth $858.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. No owner paid in. Other accounts left $136.7M, the largest 0x6be2f558 with $81.1M. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
