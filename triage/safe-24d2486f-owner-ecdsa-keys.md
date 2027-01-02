---
id: safe-24d2486f-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of a YieldNest strategy"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move a strategy's money; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458"
  name: "Safe"
  project: yieldnest
  label:
  code: verified
  code_url: https://etherscan.io/address/0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3312636
  whose: users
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
  call: "0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458"
  fn: "getOwners()(address[])"
  is: ["0x6b089833dfafde7243b419a80507c5e2f24082fb", "0xed586c388af867fa1062a8dff20c6606a72de7a5", "0x6a7ff17e8347e7ead5856c83299acb506cb878b3", "0xf522712ddab999493d716ed681d8a0fb5c5fdc90", "0x92cfff81bd9d3ca540d3ee7e7d26a67b47fdb7c8"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x6b089833dfafde7243b419a80507c5e2f24082fb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xed586c388af867fa1062a8dff20c6606a72de7a5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x6a7ff17e8347e7ead5856c83299acb506cb878b3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xf522712ddab999493d716ed681d8a0fb5c5fdc90"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x92cfff81bd9d3ca540d3ee7e7d26a67b47fdb7c8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458"
  fn: "nonce()(uint256)"
  is: 61
  says: "the Safe has run 61 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: guard
  storage: "0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0000000000000000000000005bc67ccfee16b268b9c3a56bf9919265ffd57488"
  says: "a transaction guard is set, YieldNest's SafeGuard"
  for: [what, notes]
- id: guard-is-off
  call: "0x5bc67ccfee16b268b9c3a56bf9919265ffd57488"
  fn: "checkTransactionEnabled()(bool)"
  is: false
  says: "the guard is switched off: it checks no transaction at the block"
  for: [what, notes]
- id: guard-admin
  call: "0x5bc67ccfee16b268b9c3a56bf9919265ffd57488"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x839211746851e794805f52097982ec1e4d77a31687f4b1f29ce32d75a83e1706", "0xfcad670592a3b24869c0b51a6c6fded4f95d6975"]
  is: true
  says: "0xfcad6705 can switch it on again"
  for: [notes]
- id: holds
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458"]
  is: 3366710572922741525400
  says: "the Safe holds 3,367 aEthwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002da09fad1e78f742e60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000825464164f812d75b8527ce551ceed10e3ce7943d6f5982a581a7c4c83cade40fb21ba38d2369861a7362aad557c5561b482013e8682a044f010d2ac63e0d55aca1bfa3037cd73c80e9fc6f74085e5c7529d2c8b72cd201f737139d6bcd74ff6644320ccbf57dddbe67c66c3f25ba216191110ae4249e70d6c8c24c8236ef2ff98311c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 842 of the aEthwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002da09fad1e78f742e60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000825464164f812d75b8527ce551ceed10e3ce7943d6f5982a581a7c4c83cade40fb21ba38d2369861a7362aad557c5561b482013e8682a044f010d2ac63e0d55aca1bfa3037cd73c80e9fc6f74085e5c7529d2c8b72cd201f737139d6bcd74ff6644320ccbf57dddbe67c66c3f25ba216191110ae4249e70d6c8c24c8236ef2ff98311c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002da09fad1e78f742e60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000825464164f812d75b8527ce551ceed10e3ce7943d6f5982a581a7c4c83cade40fb21ba38d2369861a7362aad557c5561b482013e8682a044f010d2ac63e0d55aca1bfa3037cd73c80e9fc6f74085e5c7529d2c8b72cd201f737139d6bcd74ff6644320ccbf57dddbe67c66c3f25ba216191110ae4249e70d6c8c24c8236ef2ff98311c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006b089833dfafde7243b419a80507c5e2f24082fb000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006b089833dfafde7243b419a80507c5e2f24082fb000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458"]
  is: [647149207628163, 313984746849772, 197263127176476, 8200, 7900, 1690089584221084593]
  says: "Aave counts $6.5M of this Safe's deposits and $3.1M of its debt"
  for: [what, justification, notes]
- id: strategy-safe
  call: "0xb98f2313f280576ef4aa0ccae36093386c600355"
  fn: "safe()(address)"
  is: "0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458"
  says: "the strategy's accounting contract names this Safe as where its money is"
  for: [what, whose, notes]
- id: strategy
  call: "0xb98f2313f280576ef4aa0ccae36093386c600355"
  fn: "strategy()(address)"
  is: "0x115b50649e50c2b36b3d2ec0928e72492c85da7d"
  says: "and the strategy it accounts for"
  for: [what, whose, notes]
- id: strategy-module
  call: "0x115b50649e50c2b36b3d2ec0928e72492c85da7d"
  fn: "accountingModule()(address)"
  is: "0xb98f2313f280576ef4aa0ccae36093386c600355"
  says: "the strategy names that accounting contract back"
  for: [whose, notes]
- id: strategy-name
  call: "0x115b50649e50c2b36b3d2ec0928e72492c85da7d"
  fn: "name()(string)"
  is: "YieldNest wstETH Flex Strategy - ynETHx - LVG1"
  says: "the strategy calls itself YieldNest"
  for: [what, project, notes]
- id: strategy-assets
  call: "0x115b50649e50c2b36b3d2ec0928e72492c85da7d"
  fn: "totalAssets()(uint256)"
  is: 3366702845668958276923
  says: "it counts 3,366.7 wstETH of depositors"
  for: [whose, notes]
- id: strategy-supply
  call: "0x115b50649e50c2b36b3d2ec0928e72492c85da7d"
  fn: "totalSupply()(uint256)"
  is: 3317605418983827053546
  says: "its shares"
  for: [whose, notes]
- id: strategy-holder
  call: "0x115b50649e50c2b36b3d2ec0928e72492c85da7d"
  fn: "balanceOf(address)(uint256)"
  args: ["0x657d9aba1dbb59e53f9f3ecaa878447dcfc96dcb"]
  is: 3316847218983827053546
  says: "99.98% of them are YieldNest's vault ynETHx's"
  for: [whose, notes]
- id: strategy-holder-name
  call: "0x657d9aba1dbb59e53f9f3ecaa878447dcfc96dcb"
  fn: "name()(string)"
  is: "ynETH MAX"
  says: "that vault is ynETHx, whose shares people hold"
  for: [whose, notes]
- id: holder-owners
  call: "0x44ac1031d245d965fe5f016da9ba643cd79f95f3"
  fn: "getOwners()(address[])"
  is: ["0x90e29ad2b060df04f281a3d919f18c57fcc7d471", "0xcc771952fde840e30c6802734e5ad20479c2959f", "0x387cde8598e1cbb297fdc5baeba5e5c5c2735344", "0x0d61c8b6ca9669a36f351de3ae335e9689dd9c5b"]
  says: "the owners of the Safe with the most ynETHx: none of them is an owner here"
  for: [whose, notes]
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

This Safe holds the money of a YieldNest strategy. It runs any transaction that two of its five owners sign, all ECDSA keys. A quantum attacker who derives two takes what it holds, above all 3,367 aEthwstETH, less the $3.1M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458#readProxyContract) needs two of its five owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 842 [aEthwstETH](https://etherscan.io/address/0x0b925ed163218f6662a35e0f0371ac234f9e9371?a=0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $3,312,636, of it $3,312,636 on deposit, net of debt
- No module is enabled. A guard is set, YieldNest's SafeGuard, but it is switched off at the block. When it is on, it lets only listed calls through. It adds no key that moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Aave counts $6.5M of deposits against $3.1M of debt, so $3.3M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: users'. The Safe is the custody of the strategy 0x115b5064, which counts 3,366.7 wstETH, as much as the Safe has at Aave. YieldNest's vault ynETHx, 0x657d9aba, holds 99.98% of the strategy's shares. By Etherscan's list of its transfers, ynETHx's largest holders are a Safe, 0x44ac1031, with 43% and the lender Morpho with 26%. The four owners of 0x44ac1031 are none of this Safe's five (holder-owners), and none of the five holds a share of ynETHx.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2027-01-01: a YieldNest strategy names this Safe as its custody, so `whose` is the users; the title and the front say it (#6610).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
