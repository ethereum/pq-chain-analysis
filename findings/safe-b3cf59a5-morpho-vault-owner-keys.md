---
id: safe-b3cf59a5-morpho-vault-owner-keys
format: 2
title: "Three forged keys can lend away the deposits of two Morpho vaults"
status: confirmed
severity: MEDIUM
justification: "Three forged keys take over the vaults and, days later, the cash in them; the owners can swap to post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xb3cf59a5f12ca319861376c5e63eef4790a42b44"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb3cf59a5f12ca319861376c5e63eef4790a42b44#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 6173224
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
  call: "0xb3cf59a5f12ca319861376c5e63eef4790a42b44"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xb3cf59a5f12ca319861376c5e63eef4790a42b44"
  fn: "getOwners()(address[])"
  is: ["0xbe5f13f80d7b13a47a1a5021f43fd7e88bbc0f0d", "0x136839c9e969792743dd886904070aab031b9872", "0xea228caf98b22de75f4c34a2d762dfffe958d98b", "0x78bae3c309c999f05a1eba243c71d06b0f3203ff", "0x8c5fdde03dfd6ac0d3d492321974f2ff573de1bd", "0x22965d7c0877bac81ca48a7ef80cdcbda0e8171a"]
  says: "the six owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xbe5f13f80d7b13a47a1a5021f43fd7e88bbc0f0d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x136839c9e969792743dd886904070aab031b9872"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0xea228caf98b22de75f4c34a2d762dfffe958d98b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x78bae3c309c999f05a1eba243c71d06b0f3203ff"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x8c5fdde03dfd6ac0d3d492321974f2ff573de1bd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0x22965d7c0877bac81ca48a7ef80cdcbda0e8171a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3-live
  nonce: "0xea228caf98b22de75f4c34a2d762dfffe958d98b"
  min: 35
  says: "this key has sent 35 transactions, so it is live"
  for: [action, notes]
- id: owner-4-live
  nonce: "0x78bae3c309c999f05a1eba243c71d06b0f3203ff"
  min: 211
  says: "this key has sent 211 transactions, so it is live"
  for: [action, notes]
- id: owner-5-live
  nonce: "0x8c5fdde03dfd6ac0d3d492321974f2ff573de1bd"
  min: 156
  says: "this key has sent 156 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0xb3cf59a5f12ca319861376c5e63eef4790a42b44"
  fn: "nonce()(uint256)"
  is: 121
  says: "the Safe has run 121 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xb3cf59a5f12ca319861376c5e63eef4790a42b44"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0xb3cf59a5f12ca319861376c5e63eef4790a42b44"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0xb3cf59a5f12ca319861376c5e63eef4790a42b44"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: vault-1
  call: "0xe05fadf242331808f504661bea65972594869826"
  fn: "owner()(address)"
  is: "0xb3cf59a5f12ca319861376c5e63eef4790a42b44"
  says: "this Safe owns the vault '3Jane Ecosystem Vault'"
  for: [what, evidence-2, justification]
- id: vault-1-holds
  call: "0xe05fadf242331808f504661bea65972594869826"
  fn: "totalAssets()(uint256)"
  is: 9572329284045
  says: "0xe05fadf2 counts deposits of 9,572,329 USDC"
  for: [what, notes]
- id: vault-1-wait
  call: "0xe05fadf242331808f504661bea65972594869826"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-2
  call: "0xd1e9242e075db4bdd3f3c721d7d5fd4180a94a7e"
  fn: "owner()(address)"
  is: "0xb3cf59a5f12ca319861376c5e63eef4790a42b44"
  says: "this Safe owns the vault 'Re Ecosystem Vault'"
  for: [what, evidence-2, justification]
- id: vault-2-holds
  call: "0xd1e9242e075db4bdd3f3c721d7d5fd4180a94a7e"
  fn: "totalAssets()(uint256)"
  is: 6308599553864
  says: "0xd1e9242e counts deposits of 6,308,599 USDC"
  for: [what, notes]
- id: vault-2-wait
  call: "0xd1e9242e075db4bdd3f3c721d7d5fd4180a94a7e"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: set-owner
  source: "0xe05fadf242331808f504661bea65972594869826"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [314, 315]
  has: "require(msg.sender == owner, ErrorsLib.Unauthorized());"
  says: "the owner alone changes the vault's owner, at once"
  for: [what, evidence-2, notes]
- id: set-curator
  source: "0xe05fadf242331808f504661bea65972594869826"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [320, 322]
  has: "curator = newCurator;"
  says: "the owner names the curator, at once"
  for: [what, evidence-2, notes]
- id: sentinel-rule
  source: "0xe05fadf242331808f504661bea65972594869826"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [370, 371]
  has: "require(msg.sender == curator || isSentinel[msg.sender], ErrorsLib.Unauthorized());"
  says: "the curator and the sentinels alone can cancel an ordered change"
  for: [notes]
- id: sentinel-1
  call: "0xe05fadf242331808f504661bea65972594869826"
  fn: "isSentinel(address)(bool)"
  args: ["0x491d054af6bd2c218286b4198dec568da78c1516"]
  is: true
  says: "0x491d054a is a sentinel of 0xe05fadf2"
  for: [notes]
- id: sentinel-1-off
  call: "0xe05fadf242331808f504661bea65972594869826"
  data: "0x920ed706000000000000000000000000491d054af6bd2c218286b4198dec568da78c15160000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb3cf59a5f12ca319861376c5e63eef4790a42b44"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-2
  call: "0xd1e9242e075db4bdd3f3c721d7d5fd4180a94a7e"
  fn: "isSentinel(address)(bool)"
  args: ["0x491d054af6bd2c218286b4198dec568da78c1516"]
  is: true
  says: "0x491d054a is a sentinel of 0xd1e9242e"
  for: [notes]
- id: sentinel-2-off
  call: "0xd1e9242e075db4bdd3f3c721d7d5fd4180a94a7e"
  data: "0x920ed706000000000000000000000000491d054af6bd2c218286b4198dec568da78c15160000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb3cf59a5f12ca319861376c5e63eef4790a42b44"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: deposits
  source: "0xe05fadf242331808f504661bea65972594869826"
  file: ../lib/vault-v2/src/VaultV2.sol
  line: 760
  has: "function deposit(uint256 assets, address onBehalf) external returns (uint256) {"
  says: "anyone may deposit and gets shares for it, so the money is the depositors'"
  for: [whose, what]
- id: submit
  source: "0xe05fadf242331808f504661bea65972594869826"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [348, 357]
  has: "executableAt[data] = block.timestamp + _timelock;"
  says: "the curator orders changes, which run after the vault's wait"
  for: [what, notes]
- id: caps
  source: "0xe05fadf242331808f504661bea65972594869826"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [526, 531]
  has: "caps[id].absoluteCap = newAbsoluteCap.toUint128();"
  says: "after the wait the curator raises how much a market may get"
  for: [what, notes]
- id: taken-over
  call: "0xb3cf59a5f12ca319861376c5e63eef4790a42b44"
  data: "0x6a761202000000000000000000000000e05fadf242331808f504661bea659725948698260000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002413af4035000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3c7d01b099fc3b663557e21eadc690403d92b73533a46fdf6238b8fc80a49655b2056208457eca606dcfbff7879acdbc5a5a103af1f09ec900db1694a8c0f65c71cad4cb153af7c4a4f2fcaf2879ea4a7b440c6a9bfd0fc2784c2d07c8ebc845103579095acd32e61f397415c9e4f12fa01fd4857d4fe0dfec0fbc55ddd6bdf8a771caa58c247212a9b62d5519ff57e84745badbc3448bebf0bf61fff292652d7417c53ac90e679839d344d2daf95ba186c1e2faffb46e2c7ceaad9f7a8bb98aa2f731b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb3cf59a5f12ca319861376c5e63eef4790a42b44":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys as owners, their signatures hand the vault 0xe05fadf2 to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xb3cf59a5f12ca319861376c5e63eef4790a42b44"
  data: "0x6a761202000000000000000000000000e05fadf242331808f504661bea659725948698260000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002413af4035000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3c7d01b099fc3b663557e21eadc690403d92b73533a46fdf6238b8fc80a49655b2056208457eca606dcfbff7879acdbc5a5a103af1f09ec900db1694a8c0f65c71cad4cb153af7c4a4f2fcaf2879ea4a7b440c6a9bfd0fc2784c2d07c8ebc845103579095acd32e61f397415c9e4f12fa01fd4857d4fe0dfec0fbc55ddd6bdf8a771caa58c247212a9b62d5519ff57e84745badbc3448bebf0bf61fff292652d7417c53ac90e679839d344d2daf95ba186c1e2faffb46e2c7ceaad9f7a8bb98aa2f731b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0xb3cf59a5f12ca319861376c5e63eef4790a42b44"
  data: "0x6a761202000000000000000000000000e05fadf242331808f504661bea659725948698260000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002413af4035000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3c7d01b099fc3b663557e21eadc690403d92b73533a46fdf6238b8fc80a49655b2056208457eca606dcfbff7879acdbc5a5a103af1f09ec900db1694a8c0f65c71cad4cb153af7c4a4f2fcaf2879ea4a7b440c6a9bfd0fc2784c2d07c8ebc845103579095acd32e61f397415c9e4f12fa01fd4857d4fe0dfec0fbc55ddd6bdf8a771caa58c247212a9b62d5519ff57e84745badbc3448bebf0bf61fff292652d7417c53ac90e679839d344d2daf95ba186c1e2faffb46e2c7ceaad9f7a8bb98aa2f731b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb3cf59a5f12ca319861376c5e63eef4790a42b44":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f757b5a31b374d3cc5ed3574936f82860b8c449b/morpho-vault-owners/run-b3cf59a5.txt"
  says: "the run on a fork: three test keys, the wait, and what the fake market lends out"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f757b5a31b374d3cc5ed3574936f82860b8c449b/morpho-vault-owners/Owners.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0xb3cf59a5f12ca319861376c5e63eef4790a42b44"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000be5f13f80d7b13a47a1a5021f43fd7e88bbc0f0d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xb3cf59a5f12ca319861376c5e63eef4790a42b44"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xb3cf59a5f12ca319861376c5e63eef4790a42b44"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000be5f13f80d7b13a47a1a5021f43fd7e88bbc0f0d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
- who: "skylenet:T-01a2c8e7-1289-74e3-bb66-55157c0c84dd, DeepSeek"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3-of-6 Safe, plain ECDSA owners; three test keys hand a vault to a stranger, refused with real owners; two vaults, 3-day waits and sentinel read; run totals $6.2M; users/escrow fit."
  claims: "b3942625a9e09e58cb28e29eb4c4a33f16fae1c5463fab966dca4df9bc40ba29"
related: []
---

## What happens

This Safe owns two Morpho vaults such as '3Jane Ecosystem Vault', with $15.9 million of deposits. It obeys three of its six ECDSA keys. A quantum attacker who derives them takes over the vaults, waits three days and lends their money to a market of its own.

## Evidence

- [This Safe](https://etherscan.io/address/0xb3cf59a5f12ca319861376c5e63eef4790a42b44#readProxyContract) needs three of its six owners, all ECDSA keys.
- [The vault's code](https://etherscan.io/address/0xe05fadf242331808f504661bea65972594869826#code) lets the owner change the owner and the curator at once.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/f757b5a31b374d3cc5ed3574936f82860b8c449b/morpho-vault-owners/run-b3cf59a5.txt), three test keys take $6.2 million from the two vaults after three days.

## Reviewer notes

### Mechanism

The new owner names itself curator and allocator. It opens a Morpho market with a worthless token as collateral and its own price, and orders higher caps for it. After the wait it lends the vault's cash there, with what the real markets can pay back, and borrows it all. Morpho's registry of adapters doesn't stop this: the vault's own adapter does the lending.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xb3cf59a5f12ca319861376c5e63eef4790a42b44: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the run took, with stablecoins at $1. The vaults' deposits were $15.9 million.
- Two amounts: $15.9 million is deposited, $6.2 million is what the run took. The difference is out on loan in real markets; only the vaults' idle cash and what those markets hold unborrowed can move at once.
- Nobody reacts in the run. Depositors can withdraw during the wait, which takes the same cash first. A forger who keeps the vaults could take the rest as loans are paid back, which was not run.
- Who could stop a change during the wait: each vault has one sentinel, 0x491d054a, who can cancel an ordered change. The new owner removes it in its first step. In the run its attempts to cancel then fail, and so do the old curator's. So only depositors can still react, by leaving.
- Nothing stands between the owners and the fix: no module, no guard, no owner that is a contract, and swap-run shows the swap. Three of the owners' keys have sent transactions of their own; the others are presumed live.
- Today's curators were not read; they are a separate way in.

### History

- 2026-12-30: found by reading who owns the largest Morpho vaults (#209).
