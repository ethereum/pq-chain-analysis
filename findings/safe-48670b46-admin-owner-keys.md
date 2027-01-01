---
id: safe-48670b46-admin-owner-keys
format: 2
title: "Three forged keys can empty M^0's hub portal at once"
status: confirmed
severity: MEDIUM
justification: "Three forged keys take all the portal holds at once; the owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x48670b46380fe1645f0e3e821a25162db2589d19"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x48670b46380fe1645f0e3e821a25162db2589d19#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 156248031
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  says: owner changes need a Safe transaction, so three owners approve them
  for: [action, justification]
- id: threshold
  call: "0x48670b46380fe1645f0e3e821a25162db2589d19"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x48670b46380fe1645f0e3e821a25162db2589d19"
  fn: "getOwners()(address[])"
  is: ["0x9ae9f1e2eb39604e77fc60b54646ab12b66b7fbb", "0xa00baef9adb918bf57a124ec0ca469b68362ee3a", "0xa10f81bcaa44135fd15f15446b4e7531b753e698", "0xcf4d90c0ce49e0db337b3bd8042916145d5387be", "0x9ced0724b8b93c2c7ce6c6c314d21cbf88d93687"]
  says: "the five owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x9ae9f1e2eb39604e77fc60b54646ab12b66b7fbb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xa00baef9adb918bf57a124ec0ca469b68362ee3a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0xa10f81bcaa44135fd15f15446b4e7531b753e698"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0xcf4d90c0ce49e0db337b3bd8042916145d5387be"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x9ced0724b8b93c2c7ce6c6c314d21cbf88d93687"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5-live
  nonce: "0x9ced0724b8b93c2c7ce6c6c314d21cbf88d93687"
  min: 5
  says: "this key has sent 5 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0x48670b46380fe1645f0e3e821a25162db2589d19"
  fn: "nonce()(uint256)"
  is: 17
  says: "the Safe has run 17 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x48670b46380fe1645f0e3e821a25162db2589d19"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0x48670b46380fe1645f0e3e821a25162db2589d19"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0x48670b46380fe1645f0e3e821a25162db2589d19"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: controls
  call: "0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x48670b46380fe1645f0e3e821a25162db2589d19"]
  is: true
  says: "this Safe holds the portal's admin role"
  for: [what, evidence-2, justification]
- id: portal-code
  storage: "0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000f1c63a35b68a5513b97e05fa2e111d7cc55beaee"
  says: "the code the portal runs, whose source is cited"
  for: [evidence-2, notes]
- id: upgrade
  source: "0xf1c63a35b68a5513b97e05fa2e111d7cc55beaee"
  file: "lib/m-portal-v2/evm/src/Portal.sol"
  line: 358
  has: "function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE)"
  says: "the admin role alone may replace the portal's code"
  for: [what, evidence-2, notes]
- id: holds
  call: "0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd"]
  is: 156248031234799
  says: "it holds 156,248,031.23 M"
  for: [what, evidence-3, whose, notes]
- id: order
  call: "0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd"
  data: "0x2f2ff15d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x48670b46380fe1645f0e3e821a25162db2589d19"
  is: "0x"
  says: "the Safe can give the admin role to any account"
  for: [what, evidence-2, notes]
- id: order-stranger
  call: "0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd"
  data: "0x2f2ff15d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: taken-over
  call: "0x48670b46380fe1645f0e3e821a25162db2589d19"
  data: "0x6a761202000000000000000000000000d925c84b55e4e44a53749ff5f2a5a13f63d128fd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000442f2ff15d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3861b1729d08957f8d8194b69b55a08de442c02da910f4208c8a0ed7743f895ee71fa59c47dd3cf9a5db0c953021b8314e6fd1cd5ada98ef617b68a02f1bb3d231c17453d212e3a6c2a0c8afb2b1180fd9704301ff845629ddbfac217a417f192b6278e2565d9b5b79c8b6d539884785d1666fc30d49bc8b2d2c2ad6fe6535e60241c54e379e8c12a33fd62f201d0c79d24780d43c351e8df0c62bd66e3c1a6a18642257c0aca50762e7c64aa5fe4ee2ca95356ac899183b34e4d0299d51d433eda811c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x48670b46380fe1645f0e3e821a25162db2589d19":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys as owners, the Safe gives the order"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x48670b46380fe1645f0e3e821a25162db2589d19"
  data: "0x6a761202000000000000000000000000d925c84b55e4e44a53749ff5f2a5a13f63d128fd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000442f2ff15d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3861b1729d08957f8d8194b69b55a08de442c02da910f4208c8a0ed7743f895ee71fa59c47dd3cf9a5db0c953021b8314e6fd1cd5ada98ef617b68a02f1bb3d231c17453d212e3a6c2a0c8afb2b1180fd9704301ff845629ddbfac217a417f192b6278e2565d9b5b79c8b6d539884785d1666fc30d49bc8b2d2c2ad6fe6535e60241c54e379e8c12a33fd62f201d0c79d24780d43c351e8df0c62bd66e3c1a6a18642257c0aca50762e7c64aa5fe4ee2ca95356ac899183b34e4d0299d51d433eda811c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0x48670b46380fe1645f0e3e821a25162db2589d19"
  data: "0x6a761202000000000000000000000000d925c84b55e4e44a53749ff5f2a5a13f63d128fd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000442f2ff15d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3861b1729d08957f8d8194b69b55a08de442c02da910f4208c8a0ed7743f895ee71fa59c47dd3cf9a5db0c953021b8314e6fd1cd5ada98ef617b68a02f1bb3d231c17453d212e3a6c2a0c8afb2b1180fd9704301ff845629ddbfac217a417f192b6278e2565d9b5b79c8b6d539884785d1666fc30d49bc8b2d2c2ad6fe6535e60241c54e379e8c12a33fd62f201d0c79d24780d43c351e8df0c62bd66e3c1a6a18642257c0aca50762e7c64aa5fe4ee2ca95356ac899183b34e4d0299d51d433eda811c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x48670b46380fe1645f0e3e821a25162db2589d19":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/output-admin-safes.txt"
  says: "the run on a fork: three test keys, and what they take"
  for: [what, evidence-3, justification, whose, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/AdminSafes.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0x48670b46380fe1645f0e3e821a25162db2589d19"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009ae9f1e2eb39604e77fc60b54646ab12b66b7fbb000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x48670b46380fe1645f0e3e821a25162db2589d19"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x48670b46380fe1645f0e3e821a25162db2589d19"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009ae9f1e2eb39604e77fc60b54646ab12b66b7fbb000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2caef-535e-74f2-9bd3-064745bed36a, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Three of five ECDSA owners sign; the Safe is admin of M^0's hub portal, whose _authorizeUpgrade asks only for the admin role, so the run takes all 156,248,031.23 M at once."
  claims: "933a44144ed288edc8efe9e1f28d9263436a55df777fb28817dd4b099a815e20"
- who: "skylenet:T-01a2caef-535e-74f2-9bd3-064745bed36a, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Three of five ECDSA owners sign; the Safe is admin of M^0's hub portal, whose _authorizeUpgrade asks only for the admin role, so the run takes all 156,248,031.23 M at once."
  claims: "cd0345e26496d140a5a4b50fa8bace753d136496e16f9c3a22dd4279f125bf88"
related: [wormholebridgeadapter-acffec28-guardian-signatures, hubportal-83ae82bd-guardian-signatures]
---

## What happens

This Safe is the admin of M^0's hub portal, which holds the M that users have sent to other chains, about $156 million. It obeys three of its five ECDSA keys. A quantum attacker who derives them replaces the portal's code and takes everything at once.

## Evidence

- [This Safe](https://etherscan.io/address/0x48670b46380fe1645f0e3e821a25162db2589d19#readProxyContract) needs three of its five owners, all ECDSA keys.
- It holds the admin role of [the portal](https://etherscan.io/address/0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd#readProxyContract), whose [code](https://etherscan.io/address/0xf1c63a35b68a5513b97e05fa2e111d7cc55beaee#code) lets that role alone replace it.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/output-admin-safes.txt), three test keys take all 156,248,031 M; with two the Safe refuses.

## Reviewer notes

### Mechanism

The portal is upgradeable, and _authorizeUpgrade asks only for the admin role. The forged owners install code of their own and have it send every M away in the same call.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x48670b46380fe1645f0e3e821a25162db2589d19: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $2
- `value.usd` is what the run took, all the portal holds, with M at $1. The cards of the bridge adapters in front of this portal count the same money.
- No wait: it's one transaction, and nobody can cancel.
- Nothing stands between the owners and the fix: no module, no guard, no owner that is a contract, and swap-run shows the swap. One of the five owners has sent transactions of their own, which shows their public keys.

### History

- 2026-12-31: found by reading who controls the contracts of the cards on main (#209).

- 2026-12-31: read and confirmed for #6922.
