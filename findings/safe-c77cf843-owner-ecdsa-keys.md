---
id: safe-c77cf843-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can take the money of this 3-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xc77cf8439efe102148e5c6381b8a7199e78e5c76"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc77cf8439efe102148e5c6381b8a7199e78e5c76#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1604248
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
  call: "0xc77cf8439efe102148e5c6381b8a7199e78e5c76"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xc77cf8439efe102148e5c6381b8a7199e78e5c76"
  fn: "getOwners()(address[])"
  is: ["0xa1da06143906e4b1b1de510a19c756e6b4c8d621", "0x6bc6f4246c32f14a8607a72379ddfa372f5ff6cc", "0x1b2c401ef6073ec642ca916420517a89955dc1b2", "0x9e772d02f7f2189f7f57d981c42b2e3f6fcdd4cb", "0x8fd91c64bbc88f3d07ea86911b6200a2ddb6d0a7"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa1da06143906e4b1b1de510a19c756e6b4c8d621"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x6bc6f4246c32f14a8607a72379ddfa372f5ff6cc"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x1b2c401ef6073ec642ca916420517a89955dc1b2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x9e772d02f7f2189f7f57d981c42b2e3f6fcdd4cb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x8fd91c64bbc88f3d07ea86911b6200a2ddb6d0a7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xc77cf8439efe102148e5c6381b8a7199e78e5c76"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xc77cf8439efe102148e5c6381b8a7199e78e5c76"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xc77cf8439efe102148e5c6381b8a7199e78e5c76"
  fn: "nonce()(uint256)"
  is: 16
  says: "the Safe has run 16 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xc77cf8439efe102148e5c6381b8a7199e78e5c76"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xc77cf8439efe102148e5c6381b8a7199e78e5c76"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x5c647ce0ae10658ec44fa4e11a51c96e94efd1dd"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc77cf8439efe102148e5c6381b8a7199e78e5c76"]
  is: 4254058221
  says: "the Safe holds 42.54 aEthcbBTC"
  for: [what, evidence-3]
- id: taken
  call: "0xc77cf8439efe102148e5c6381b8a7199e78e5c76"
  data: "0x6a7612020000000000000000000000005c647ce0ae10658ec44fa4e11a51c96e94efd1dd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000007ec7e3760000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c385ac9b606883b76491192707c407ea44fb80763c8d3ab8d595fed7346d03328730ebfd877d948599c4d435c10798ea039ba2078d2aa3b75b33f28222092594ea1b312278d97b45f1c0faadf1271cb10327910089f771d3999b95f502fc79eefc733fcd3c0b30af71c301c1bac9666e6700d6c295512c2c411df652b2cecdf312441b680def3f311d7eca7d3d8514a1d6653059f8e98ee6bfd3357d90e34256f275a406e22c44ad66165063457830d81b28e50512c830f577d2cc2fcc12f4a14c7c411c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc77cf8439efe102148e5c6381b8a7199e78e5c76":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send 21.27 of the aEthcbBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xc77cf8439efe102148e5c6381b8a7199e78e5c76"
  data: "0x6a7612020000000000000000000000005c647ce0ae10658ec44fa4e11a51c96e94efd1dd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000007ec7e3760000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c385ac9b606883b76491192707c407ea44fb80763c8d3ab8d595fed7346d03328730ebfd877d948599c4d435c10798ea039ba2078d2aa3b75b33f28222092594ea1b312278d97b45f1c0faadf1271cb10327910089f771d3999b95f502fc79eefc733fcd3c0b30af71c301c1bac9666e6700d6c295512c2c411df652b2cecdf312441b680def3f311d7eca7d3d8514a1d6653059f8e98ee6bfd3357d90e34256f275a406e22c44ad66165063457830d81b28e50512c830f577d2cc2fcc12f4a14c7c411c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xc77cf8439efe102148e5c6381b8a7199e78e5c76"
  data: "0x6a7612020000000000000000000000005c647ce0ae10658ec44fa4e11a51c96e94efd1dd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000007ec7e3760000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c385ac9b606883b76491192707c407ea44fb80763c8d3ab8d595fed7346d03328730ebfd877d948599c4d435c10798ea039ba2078d2aa3b75b33f28222092594ea1b312278d97b45f1c0faadf1271cb10327910089f771d3999b95f502fc79eefc733fcd3c0b30af71c301c1bac9666e6700d6c295512c2c411df652b2cecdf312441b680def3f311d7eca7d3d8514a1d6653059f8e98ee6bfd3357d90e34256f275a406e22c44ad66165063457830d81b28e50512c830f577d2cc2fcc12f4a14c7c411c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc77cf8439efe102148e5c6381b8a7199e78e5c76":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xc77cf8439efe102148e5c6381b8a7199e78e5c76"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a1da06143906e4b1b1de510a19c756e6b4c8d621000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xc77cf8439efe102148e5c6381b8a7199e78e5c76"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xc77cf8439efe102148e5c6381b8a7199e78e5c76"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a1da06143906e4b1b1de510a19c756e6b4c8d621000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xc77cf8439efe102148e5c6381b8a7199e78e5c76"]
  is: [217713505767907, 88797118231392, 87550821440612, 8493, 8100, 2082441686734518830]
  says: "Aave counts $2.2M of this Safe's deposits and $0.9M of its debt"
  for: [what, justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: 3-of-5 plain-key owners, no module or guard, taken, refused with real owners and one short, swap-run works; Aave debt $0.89M matches the text; name and code settle."
  claims: "49022ed0bf043cf69d33eeb421c4f0804c3ae3ab367b42b64d0a00267e0ace22"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify.py --value gives $1,604,248 (was $300,066), equal to the file; only value, its words and a History line changed; selector fits the singleton."
  claims: "62cf86df68054e463e1775bb38279bd83d53b94cc53e5473bfc554bffbe0c486"
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take what it holds, above all 42.54 aEthcbBTC, less the $0.9M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xc77cf8439efe102148e5c6381b8a7199e78e5c76#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send 21.27 [aEthcbBTC](https://etherscan.io/address/0x5c647ce0ae10658ec44fa4e11a51c96e94efd1dd?a=0xc77cf8439efe102148e5c6381b8a7199e78e5c76) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xc77cf8439efe102148e5c6381b8a7199e78e5c76: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 2 priced tokens = $1,604,248, of it $1,304,182 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Aave counts $2.2M of deposits against $0.9M of debt, so $1.3M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. 0x86ea829d left $30k, and it had sent ETH to an owner who then ran the Safe. Other accounts left $2.4M, the largest 0xa9d1e08c with $2.1M, and nothing shows whose that is. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: `whose` changed from open to mixed: payers read again by full address, equal payments each counted (#6709).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
