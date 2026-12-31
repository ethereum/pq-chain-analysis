---
id: safe-51ee2a17-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-2 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x51ee2a17d0edad210b9bf1f15e42eb8c113a4572"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x51ee2a17d0edad210b9bf1f15e42eb8c113a4572#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 153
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
  call: "0x51ee2a17d0edad210b9bf1f15e42eb8c113a4572"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x51ee2a17d0edad210b9bf1f15e42eb8c113a4572"
  fn: "getOwners()(address[])"
  is: ["0x140c361749ce5878684d310bc7b7db4db10ab148", "0xddd7c8400eaf58fa6dc23ca8eda176b75566eae1"]
  says: "the two owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x140c361749ce5878684d310bc7b7db4db10ab148"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xddd7c8400eaf58fa6dc23ca8eda176b75566eae1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x51ee2a17d0edad210b9bf1f15e42eb8c113a4572"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x51ee2a17d0edad210b9bf1f15e42eb8c113a4572"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x51ee2a17d0edad210b9bf1f15e42eb8c113a4572"
  fn: "nonce()(uint256)"
  is: 57
  says: "the Safe has run 57 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x51ee2a17d0edad210b9bf1f15e42eb8c113a4572"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x51ee2a17d0edad210b9bf1f15e42eb8c113a4572"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xb3973d459df38ae57797811f2a1fd061da1bc123"
  fn: "balanceOf(address)(uint256)"
  args: ["0x51ee2a17d0edad210b9bf1f15e42eb8c113a4572"]
  is: 4926670021
  says: "the Safe holds 49.27 spcbBTC"
  for: [what, evidence-3]
- id: taken
  call: "0x51ee2a17d0edad210b9bf1f15e42eb8c113a4572"
  data: "0x6a761202000000000000000000000000b3973d459df38ae57797811f2a1fd061da1bc1230000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000004969c1310000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000826a8b34f15212ca6125a25f92c8cd01721aae1cec332de952affcf1206bc2693d6d94717d78f9d0c07ea06bbe42ce16f31a63ced390d7dbde51a815048872041b1c53b93d8f0c3a5367350413bc0bc4e5fd422a46b640eaaf14556e58811e182c3b6f552459abb6fc2914a52977f2e0633323eb1d1975ed51f47a9f6bb9122519ac1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x51ee2a17d0edad210b9bf1f15e42eb8c113a4572":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 12.32 of the spcbBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x51ee2a17d0edad210b9bf1f15e42eb8c113a4572"
  data: "0x6a761202000000000000000000000000b3973d459df38ae57797811f2a1fd061da1bc1230000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000004969c1310000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000826a8b34f15212ca6125a25f92c8cd01721aae1cec332de952affcf1206bc2693d6d94717d78f9d0c07ea06bbe42ce16f31a63ced390d7dbde51a815048872041b1c53b93d8f0c3a5367350413bc0bc4e5fd422a46b640eaaf14556e58811e182c3b6f552459abb6fc2914a52977f2e0633323eb1d1975ed51f47a9f6bb9122519ac1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x51ee2a17d0edad210b9bf1f15e42eb8c113a4572"
  data: "0x6a761202000000000000000000000000b3973d459df38ae57797811f2a1fd061da1bc1230000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000004969c1310000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000826a8b34f15212ca6125a25f92c8cd01721aae1cec332de952affcf1206bc2693d6d94717d78f9d0c07ea06bbe42ce16f31a63ced390d7dbde51a815048872041b1c53b93d8f0c3a5367350413bc0bc4e5fd422a46b640eaaf14556e58811e182c3b6f552459abb6fc2914a52977f2e0633323eb1d1975ed51f47a9f6bb9122519ac1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x51ee2a17d0edad210b9bf1f15e42eb8c113a4572":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x51ee2a17d0edad210b9bf1f15e42eb8c113a4572"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000140c361749ce5878684d310bc7b7db4db10ab148000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x51ee2a17d0edad210b9bf1f15e42eb8c113a4572"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x51ee2a17d0edad210b9bf1f15e42eb8c113a4572"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000140c361749ce5878684d310bc7b7db4db10ab148000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-spark
  call: "0xc13e21b648a5ee794902342038ff3adab66be987"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x51ee2a17d0edad210b9bf1f15e42eb8c113a4572"]
  is: [236025232298260, 142533211039290, 48647227122301, 8200, 8100, 1357863820462323904]
  says: "Spark counts $2.4M of this Safe's deposits and $1.4M of its debt"
  for: [what, justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: 2-of-2 Safe, two plain-key owners; two test keys send 12.32 of 49.27 spcbBTC, refused with real owners and one key short; no module or guard; Spark debt $1.4M; operator whose stated."
  claims: "b9096ef18dc6462712767290e676ca4034909ffff0101295b30cd98e1a07cc06"
related: []
---

## What happens

This Safe runs any transaction that both its owners sign. Both are ECDSA keys. A quantum attacker who derives both can take what it holds, above all 49.27 spcbBTC, less the $1.4M it owes Spark.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x51ee2a17d0edad210b9bf1f15e42eb8c113a4572#readProxyContract) needs both its owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 12.32 [spcbBTC](https://etherscan.io/address/0xb3973d459df38ae57797811f2a1fd061da1bc123?a=0x51ee2a17d0edad210b9bf1f15e42eb8c113a4572) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x51ee2a17d0edad210b9bf1f15e42eb8c113a4572: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.10 ETH + 1 priced token = $153
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $2,360,252 at the block, by those protocols' own prices, before the debt against them.
- Spark counts $2.4M of deposits against $1.4M of debt, so $0.9M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. The owners' accounts paid in $2.4M and took out $1.4M. No other account paid in. So the money is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
