---
id: safe-32013a1c-owner-ecdsa-keys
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
  address: "0x32013a1c66516139f89234cc859ca15fe10a7da2"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x32013a1c66516139f89234cc859ca15fe10a7da2#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2481493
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
  call: "0x32013a1c66516139f89234cc859ca15fe10a7da2"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x32013a1c66516139f89234cc859ca15fe10a7da2"
  fn: "getOwners()(address[])"
  is: ["0x9ee79b30cc711ff89b33bb5307ab40f16c311e86", "0xfaab3238f2eaac4d25a2180fa84d3c181140fbf4"]
  says: "the two owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x9ee79b30cc711ff89b33bb5307ab40f16c311e86"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xfaab3238f2eaac4d25a2180fa84d3c181140fbf4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x32013a1c66516139f89234cc859ca15fe10a7da2"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x32013a1c66516139f89234cc859ca15fe10a7da2"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x32013a1c66516139f89234cc859ca15fe10a7da2"
  fn: "nonce()(uint256)"
  is: 60
  says: "the Safe has run 60 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x32013a1c66516139f89234cc859ca15fe10a7da2"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x32013a1c66516139f89234cc859ca15fe10a7da2"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x32013a1c66516139f89234cc859ca15fe10a7da2"]
  is: 5878972899
  says: "the Safe holds 58.79 aEthWBTC"
  for: [what, evidence-3]
- id: taken
  call: "0x32013a1c66516139f89234cc859ca15fe10a7da2"
  data: "0x6a7612020000000000000000000000005ee5bf7ae06d1be5997a1a72006fe6c607ec6de80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000af3500f10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000823283faa141fc0002c0b6a85faf8741a3d1d332468ecb989accb4f8e0d5ee70654a2c189a56ceabc9976be5e5a3c27e4f95665eacd88e70aa26cce0b53285e45b1b05d341d7b1634de89cff58b032755005001537f80f0f74b710f2c0a5b7c72fca6c1f7e7ef0cd560172e8e89ac81000766dfad8ab7ad2bd62c14ff84877c093351c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x32013a1c66516139f89234cc859ca15fe10a7da2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 29.39 of the aEthWBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x32013a1c66516139f89234cc859ca15fe10a7da2"
  data: "0x6a7612020000000000000000000000005ee5bf7ae06d1be5997a1a72006fe6c607ec6de80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000af3500f10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000823283faa141fc0002c0b6a85faf8741a3d1d332468ecb989accb4f8e0d5ee70654a2c189a56ceabc9976be5e5a3c27e4f95665eacd88e70aa26cce0b53285e45b1b05d341d7b1634de89cff58b032755005001537f80f0f74b710f2c0a5b7c72fca6c1f7e7ef0cd560172e8e89ac81000766dfad8ab7ad2bd62c14ff84877c093351c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x32013a1c66516139f89234cc859ca15fe10a7da2"
  data: "0x6a7612020000000000000000000000005ee5bf7ae06d1be5997a1a72006fe6c607ec6de80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000af3500f10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000823283faa141fc0002c0b6a85faf8741a3d1d332468ecb989accb4f8e0d5ee70654a2c189a56ceabc9976be5e5a3c27e4f95665eacd88e70aa26cce0b53285e45b1b05d341d7b1634de89cff58b032755005001537f80f0f74b710f2c0a5b7c72fca6c1f7e7ef0cd560172e8e89ac81000766dfad8ab7ad2bd62c14ff84877c093351c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x32013a1c66516139f89234cc859ca15fe10a7da2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x32013a1c66516139f89234cc859ca15fe10a7da2"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009ee79b30cc711ff89b33bb5307ab40f16c311e86000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x32013a1c66516139f89234cc859ca15fe10a7da2"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x32013a1c66516139f89234cc859ca15fe10a7da2"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009ee79b30cc711ff89b33bb5307ab40f16c311e86000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x32013a1c66516139f89234cc859ca15fe10a7da2"]
  is: [538233640350171, 292385238350805, 143584010332833, 8499, 8100, 1564603779603651710]
  says: "Aave counts $5.4M of this Safe's deposits and $2.9M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0x5c647ce0ae10658ec44fa4e11a51c96e94efd1dd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x32013a1c66516139f89234cc859ca15fe10a7da2"]
  is: 5302372396
  says: "the Safe holds 53.02 aEthcbBTC"
  for: [what, notes]
- id: taken-2
  call: "0x32013a1c66516139f89234cc859ca15fe10a7da2"
  data: "0x6a7612020000000000000000000000005c647ce0ae10658ec44fa4e11a51c96e94efd1dd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000000000000000009e05e4160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821ad817655884a77a49afeb7c58f3e3835544d1abca94fda07b057a697f0a8c2c7f51e17f6d5ec745b3b5ccbde256c322dfa6738b45ebb60e838dcdde4eaf47a61cfd0c3e1cbfbc4cd36800e8a377e18727ecc4c36f9c4df22423387938da8bfb61582d870b37ebb0b1c1103fab81d9f8aee355d0d093315418fa392ddbdf9eb54e1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x32013a1c66516139f89234cc859ca15fe10a7da2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send 26.51 aEthcbBTC to a stranger"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Two test owner keys send half the aEthWBTC at the block and the real Safe refuses it; the payer of 99% first funded an owner, 510 blocks before that owner ran the Safe."
  claims: "d2e667cfe949b75d915bd28e36b9e072828534156e050adff09a21ad38418a54"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: aEthWBTC 58.79 ($2.82M) and aEthcbBTC 53.02 ($2.54M) match the node at BTC $47,919; Aave debt $2.92M and collateral $5.38M agree; the run moves 26.51 aEthcbBTC; checks hold."
  claims: "b841c92698e3f313bc0213d1dd1da071725b158e8c0500b8a069cb50a3317a4c"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $2,481,493 equals the tool's figure (deposits net of debt); 58.79 aEthWBTC and 53.02 aEthcbBTC ($5.3M) less $2.9M Aave debt is about $2.4M; changed text matches; nothing else changed."
  claims: "907eea08a3b15dfe37a679b5f5f0e45c550ba3d89f3f915b95d73a6d0972df36"
related: []
---

## What happens

This Safe runs any transaction that both its owners sign. Both are ECDSA keys. A quantum attacker who derives both can take what it holds, above all 58.79 aEthWBTC and 53.02 aEthcbBTC, less the $2.9M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x32013a1c66516139f89234cc859ca15fe10a7da2#readProxyContract) needs both its owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 29.39 [aEthWBTC](https://etherscan.io/address/0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8?a=0x32013a1c66516139f89234cc859ca15fe10a7da2) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x32013a1c66516139f89234cc859ca15fe10a7da2: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.05 ETH + 3 priced tokens = $2,481,493, of it $2,481,423 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 58.79 aEthWBTC ($2.8M), 53.02 aEthcbBTC ($2.5M), 20.57 aEthWETH ($32k). It owes $2.9M to Aave. `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $5.4M of deposits against $2.9M of debt, so $2.5M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read for #6709 from Etherscan's full lists of the Safe's transfers up to block 26,738,500, by full address and with every payment counted, not re-run here. It covers ETH, the tokens Aave's oracle prices and their Aave deposits, at that block's prices. 0x5f7076fb paid in $5.9M and took out $2.4M, and it first gave ETH to an account that then ran the Safe. The only other payer of note put in $31,000, less than 1% of what came in. So the money is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-30: read and confirmed for #6709; the amounts under Checks recounted.
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
