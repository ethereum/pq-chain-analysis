---
id: safe-b8fc4940-vault-owner-keys
format: 2
title: "Three forged keys can empty the cap USDC vault at once"
status: confirmed
severity: MEDIUM
justification: "Three forged keys take all the vault holds at once; the owners can swap their keys for post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xb8fc49402df3ee4f8587268fb89fda4d621a8793"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb8fc49402df3ee4f8587268fb89fda4d621a8793#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 34826296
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
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0xb8fc49402df3ee4f8587268fb89fda4d621a8793"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xb8fc49402df3ee4f8587268fb89fda4d621a8793"
  fn: "getOwners()(address[])"
  is: ["0xdd30a4712e6b34926d4f5aa99c1881573407538c", "0xdf466fa3ddd0042d990fa9a023e040884cbad439", "0x7c29f6a93df60bcd3b20f03b57a2f9e698fd4128", "0x62d0b3c0a77be77eab2060266a95ffad9e6a3f51", "0xa62f87a9d4b5ee1f83cb644ea076832a396101b8"]
  says: "the five owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xdd30a4712e6b34926d4f5aa99c1881573407538c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xdf466fa3ddd0042d990fa9a023e040884cbad439"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x7c29f6a93df60bcd3b20f03b57a2f9e698fd4128"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x62d0b3c0a77be77eab2060266a95ffad9e6a3f51"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0xa62f87a9d4b5ee1f83cb644ea076832a396101b8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-1-live
  nonce: "0xdd30a4712e6b34926d4f5aa99c1881573407538c"
  min: 24
  says: "this key has sent 24 transactions, so it is live"
  for: [action, notes]
- id: owner-3-live
  nonce: "0x7c29f6a93df60bcd3b20f03b57a2f9e698fd4128"
  min: 4
  says: "this key has sent 4 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0xb8fc49402df3ee4f8587268fb89fda4d621a8793"
  fn: "nonce()(uint256)"
  is: 281
  says: "the Safe has run 281 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xb8fc49402df3ee4f8587268fb89fda4d621a8793"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0xb8fc49402df3ee4f8587268fb89fda4d621a8793"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0xb8fc49402df3ee4f8587268fb89fda4d621a8793"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: manager
  call: "0x3ed6aa32c930253fc990de58ff882b9186cd0072"
  fn: "role_manager()(address)"
  is: "0xb8fc49402df3ee4f8587268fb89fda4d621a8793"
  says: "this Safe is the role manager of the vault"
  for: [what, evidence-2, justification]
- id: vault-name
  call: "0x3ed6aa32c930253fc990de58ff882b9186cd0072"
  fn: "name()(string)"
  is: "cap USDC"
  says: "the vault calls itself cap USDC"
  for: [what]
- id: deposits
  call: "0x3ed6aa32c930253fc990de58ff882b9186cd0072"
  fn: "totalAssets()(uint256)"
  is: 34826296242511
  says: "the vault counts 34,826,296 USDC of deposits"
  for: [what, whose, notes]
- id: give-role
  call: "0x3ed6aa32c930253fc990de58ff882b9186cd0072"
  data: "0x2cf7fd85000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000003fff"
  from: "0xb8fc49402df3ee4f8587268fb89fda4d621a8793"
  is: "0x"
  says: "the Safe can give any account all fourteen roles at once"
  for: [what, evidence-2, notes]
- id: role-stranger
  call: "0x3ed6aa32c930253fc990de58ff882b9186cd0072"
  data: "0x2cf7fd85000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000003fff"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: queue
  call: "0x3ed6aa32c930253fc990de58ff882b9186cd0072"
  fn: "get_default_queue()(address[])"
  is: ["0x7d7f72d393f242da6e22d3b970491c06742984ff", "0x9939009295ead3c67259af3b93c284079ffe931e"]
  says: "the strategies the vault lends through"
  for: [notes]
- id: taken-over
  call: "0xb8fc49402df3ee4f8587268fb89fda4d621a8793"
  data: "0x6a7612020000000000000000000000003ed6aa32c930253fc990de58ff882b9186cd00720000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000442cf7fd85000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000003fff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3a040535a26d121219f5a8c8bbb830d888cfe95f84b40ccf7faf35e8827f51b6f321ad5ddd811cd8ad68b9fa6eb2ed3a66884e4075c813e64c35611e29e0566201c0a11cbaf42772667dea51fc5e88e82b2cd964005948c12e80d4cd7e62095bc9144a5bc866a54efaeefb59b591bd6536f7cbd5025b187bf95e74845f3b4d9d7941b8dca4228014a424809d0dc18387bdcbc106df0b9e823f6e7a74865855fab05ca3703a59d30993269e750a98627eb276003b9a16df9f7fa89687633b728ec75b31b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb8fc49402df3ee4f8587268fb89fda4d621a8793":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys as owners, it gives a stranger every role in the vault"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xb8fc49402df3ee4f8587268fb89fda4d621a8793"
  data: "0x6a7612020000000000000000000000003ed6aa32c930253fc990de58ff882b9186cd00720000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000442cf7fd85000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000003fff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3a040535a26d121219f5a8c8bbb830d888cfe95f84b40ccf7faf35e8827f51b6f321ad5ddd811cd8ad68b9fa6eb2ed3a66884e4075c813e64c35611e29e0566201c0a11cbaf42772667dea51fc5e88e82b2cd964005948c12e80d4cd7e62095bc9144a5bc866a54efaeefb59b591bd6536f7cbd5025b187bf95e74845f3b4d9d7941b8dca4228014a424809d0dc18387bdcbc106df0b9e823f6e7a74865855fab05ca3703a59d30993269e750a98627eb276003b9a16df9f7fa89687633b728ec75b31b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0xb8fc49402df3ee4f8587268fb89fda4d621a8793"
  data: "0x6a7612020000000000000000000000003ed6aa32c930253fc990de58ff882b9186cd00720000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000442cf7fd85000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000003fff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3a040535a26d121219f5a8c8bbb830d888cfe95f84b40ccf7faf35e8827f51b6f321ad5ddd811cd8ad68b9fa6eb2ed3a66884e4075c813e64c35611e29e0566201c0a11cbaf42772667dea51fc5e88e82b2cd964005948c12e80d4cd7e62095bc9144a5bc866a54efaeefb59b591bd6536f7cbd5025b187bf95e74845f3b4d9d7941b8dca4228014a424809d0dc18387bdcbc106df0b9e823f6e7a74865855fab05ca3703a59d30993269e750a98627eb276003b9a16df9f7fa89687633b728ec75b31b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb8fc49402df3ee4f8587268fb89fda4d621a8793":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dadbb052c327e3fd33870e5dd0a1e9002201675e/vault-owners/run-yearn-cap.txt"
  says: "the run on a fork: three test keys, and what leaves the vaults"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dadbb052c327e3fd33870e5dd0a1e9002201675e/vault-owners/YearnV3.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0xb8fc49402df3ee4f8587268fb89fda4d621a8793"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dd30a4712e6b34926d4f5aa99c1881573407538c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xb8fc49402df3ee4f8587268fb89fda4d621a8793"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xb8fc49402df3ee4f8587268fb89fda4d621a8793"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dd30a4712e6b34926d4f5aa99c1881573407538c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM holds: 3-of-5 plain-key Safe, no module, no guard (read), the vault's role manager; taken-over passes, real owners and one short refused (GS026); swap-run + GS031 show in-place swap."
  claims: "170abe2298a83b1a36f5715ea19e2f24351669943a2c30020c60775ba4c7916e"
related: []
---

## What happens

This Safe hands out the roles in the vault 'cap USDC', which holds $34.8 million. It obeys three of its five ECDSA keys. A quantum attacker who derives them gives itself every role and moves all the money to a strategy of its own, with no wait.

## Evidence

- [This Safe](https://etherscan.io/address/0xb8fc49402df3ee4f8587268fb89fda4d621a8793#readProxyContract) needs three of its five owners, all ECDSA keys.
- [The vault](https://etherscan.io/address/0x3ed6aa32c930253fc990de58ff882b9186cd0072) names this Safe as its role manager, who can give any account every role at once.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/dadbb052c327e3fd33870e5dd0a1e9002201675e/vault-owners/run-yearn-cap.txt), three test keys take all $34.8 million at once.

## Reviewer notes

### Mechanism

The forged owners give their own account every role in the vault. It adds a strategy it wrote itself, lifts that strategy's limit, calls the money back from the vault's real strategies and lends it all to its own, which passes it on.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xb8fc49402df3ee4f8587268fb89fda4d621a8793: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $0
- `value.usd` is what the run took, with USDC at $1. It is all the vault counted: $24.8 million came back from one strategy and $10.0 million from the other.
- No wait: every step ran in the same block. Nobody can cancel.
- The vault is a copy of Yearn's V3 vault; its source was not found on Sourcify, so the roles are shown by calls and by the run.
- Nothing stands between the owners and the fix: no module, no guard, no owner that is a contract, and swap-run shows the swap. The owners' keys have sent transactions of their own.

### History

- 2026-12-30: found by reading who owns the vaults of other systems (#209).
