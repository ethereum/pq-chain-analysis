---
id: contract-e666ef0e-rotate-signer-before-migrating
format: 2
title: "Tplus settlements and withdrawals stop if committee keys take code"
status: candidate
severity: INFORMATIONAL
justification: "Settlement and withdrawal approvals recover against stored committee keys; the committee replaces them."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  name: DepositVault
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe666ef0e88dd54e845802024a6cadbb17be0d8d7#code
  proxy_of: "0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7"
  copies: 1
  family: "0xfc9a69579139768627e112b207ad215f3648eb990daee59b9610c3fba6d94a10"
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d: 141
  last: 2026-12-08
impact: "funds-locked"
action: "Rotate the settlement keys through the committee's signed operations before their accounts take real code."
evidence_level: "bytecode"
checks:
- id: settlement-admin
  call: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  fn: settlementAdmin()(address)
  is: "0xa71d501c52ad0dc0bcc02006a8d8dd95c2a73597"
  says: the settlement admin key at the block
  for: [what]
- id: admin-0
  call: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  fn: administrators(uint256)(address)
  args: [0]
  is: "0x8b63ce6f8acb2cbd8324c47fc9510716f8ccfbc2"
  says: committee member 1
  for: [what]
- id: admin-1
  call: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  fn: administrators(uint256)(address)
  args: [1]
  is: "0xe87ab952da9d444bcef50b683dc3ac409366bb56"
  says: committee member 2
  for: [what]
- id: threshold
  call: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  fn: committeeThreshold()(uint256)
  is: "2"
  says: two committee signatures are required
  for: [what]
- id: quorum
  call: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  fn: withdrawalQuorum()(uint256)
  is: "2"
  says: withdrawals need two signatures
  for: [what]
- id: security-threshold
  call: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  fn: securityCouncilThreshold()(uint256)
  is: "3"
  says: security-council operations need three signatures
  for: [what]
- id: credential-manager
  call: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  fn: credentialManager()(address)
  is: "0x1d5fb20464cb4265f78058bf9559e8d2e7cb0f77"
  says: the credential manager allowed to set the governance snapshot directly
  for: [what]
- id: thresholds-slot
  storage: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000009"
  is: "0x0000000000000000000000000000000000000002000300020000000000000073"
  says: "slot 9 packs the thresholds as uint16s: committee 2, security council 3, withdrawal 2, and a governance nonce"
  for: [what]
- id: committee-count
  storage: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  slot: "0x000000000000000000000000000000000000000000000000000000000000000a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: slot 10 counts the two administrator records
  for: [what]
- id: committee-record-0
  storage: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  slot: "0xc65a7bb8d6351c1cf70c95a316cc6a92839c986682d98bc35f958f4883f9d2a9"
  is: "0x0000000000000000000000008b63ce6f8acb2cbd8324c47fc9510716f8ccfbc2"
  says: administrator 0's key is stored at keccak256(uint256(10))+1, the address slot of the first 2-slot record
  for: [what, evidence-2]
- id: committee-record-1
  storage: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  slot: "0xc65a7bb8d6351c1cf70c95a316cc6a92839c986682d98bc35f958f4883f9d2ab"
  is: "0x000000000000000000000000e87ab952da9d444bcef50b683dc3ac409366bb56"
  says: administrator 1's key is stored at keccak256(uint256(10))+3
  for: [what, evidence-2]
- id: replacement-selectors
  bytecode: "0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7"
  has: "6334c414ba14"
  says: the dispatcher matches setGovernanceSnapshot((uint64,uint16,uint16,uint16,(address,address)[],address[])) (selector 0x34c414ba)
  for: [what]
- id: admin-change-selectors
  bytecode: "0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7"
  has: "6396587b0414"
  says: the dispatcher matches scheduleSettlementAdminChange(address,uint256,uint256,address[],bytes[]) (selector 0x96587b04)
  for: [what, action]
- id: admin-execute-selector
  bytecode: "0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7"
  has: "637da53faf14"
  says: the dispatcher matches executeSettlementAdminChange(bytes32,address,address[],bytes[]) (selector 0x7da53faf)
  for: [what]
- id: bytecode
  bytecode: "0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7"
  has: 60015afa
  says: the runtime calls the ecrecover precompile and compares against a storage read
  for: [what, evidence-1]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: vault-registered
  call: "0x1d5fb20464cb4265f78058bf9559e8d2e7cb0f77"
  fn: getVault(uint8,uint64)((uint8,uint64,bytes32,(uint64,uint8,uint8,uint8,uint8)))
  args: [0, 1]
  is: [0, 1, "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7000000000000000000000000", [12000, 4, 4, 4, 0]]
  says: the credential manager the vault names records this address as its vault for chain 1
  for: [name]
- id: manifest-abi
  ref: https://github.com/tpluslabs/tpluspy/blob/43dc93b136653ea7b7cc9e27aa76cf76512e2e56/tplus/evm/manifests/tplus-contracts.json
  says: the team's published contract manifest gives DepositVault an ABI whose 52 selectors are exactly the 52 the implementation dispatches
  for: [name]
- id: sdk-vaults
  ref: https://github.com/tpluslabs/tpluspy/blob/43dc93b136653ea7b7cc9e27aa76cf76512e2e56/tplus/evm/contracts.py#L1522-L1537
  says: the team's SDK turns each vault record of the credential manager's getVaults into a DepositVault
  for: [name]
- id: event-count
  call: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  fn: eventCount()(uint256)
  is: "0"
  says: the vault's event counter (the getter beside DEPOSITED_KIND, WITHDREW_KIND and SETTLED_KIND) is 0
  for: [notes]
- id: depositor
  call: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  fn: canDeposit(address)(bool)
  args: ["0x0718006b3b8b5959538c4e1318f85e1fe26a5a3d"]
  is: true
  says: the one depositor the settlement admin approved may deposit
  for: [notes]
- id: usdc-held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"]
  is: "0"
  says: the vault holds no USDC
  for: [notes]
- id: usdt-held
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"]
  is: "0"
  says: the vault holds no USDT
  for: [notes]
- id: weth-held
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args: ["0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"]
  is: "0"
  says: the vault holds no WETH
  for: [notes]
- id: snapshot-logs
  logs: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  topic: "0xf319a88b8f8c840a6b2452ffe78bff6d22fdebaf2dbeab0c9679c26c28f8e87b"
  from: 26588001
  count: 4
  says: in the last 2,000 blocks to the block, 4 GovernanceSnapshotSet events, the last in block 26,588,159
  for: [notes]
- id: last-tx
  tx: "0xb623e51c212961f01d35dbb0b698826893475bd2a24414f2b25870689d0e51d9"
  to: "0x1d5fb20464cb4265f78058bf9559e8d2e7cb0f77"
  ok: true
  says: the last transaction that calls the vault before the block, in block 26,588,159 (2026-12-08)
  for: [notes]
- id: depositor-tx
  tx: "0xa613ac78320e63b4376bbdc5e0b0a7c64efe906f60270577b930f3a406a51515"
  to: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  ok: true
  says: the one transaction sent to the vault directly, setDepositorStatus, which logs nothing
  for: [notes]
- id: static-tx
  tx: "0x2af513c7ce679b1e2c93b2f8dfac44086cf6e3679bd8c2ff3e7bbaf9f56a6426"
  to: "0x4f742547dde9c7270ef7d84413bc047f65d042f8"
  ok: true
  says: the one transaction that only reads the vault (two staticcalls from the depositor)
  for: [notes]
- id: depositor-impl
  storage: "0x0718006b3b8b5959538c4e1318f85e1fe26a5a3d"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000b5e4644fb17eca521fabb6c58abf14e1adba7de1"
  says: the approved depositor is a minimal proxy whose EIP-1967 implementation slot names 0xb5e4644f
  for: [notes]
- id: depositor-vault
  storage: "0x0718006b3b8b5959538c4e1318f85e1fe26a5a3d"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000e666ef0e88dd54e845802024a6cadbb17be0d8d7"
  says: the depositor's slot 0 holds this vault's address
  for: [notes]
- id: depositor-wrapped
  call: "0x0718006b3b8b5959538c4e1318f85e1fe26a5a3d"
  fn: wrappedNative()(address)
  is: "0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2"
  says: the depositor names WETH as its wrapped native token
  for: [notes]
- id: depositor-salt-domain
  call: "0x0718006b3b8b5959538c4e1318f85e1fe26a5a3d"
  fn: SALT_DOMAIN()(bytes32)
  is: "0xb16ae122283e3d8352a471d82cf26903d2519adad7ed7e17b769ca43212280b2"
  says: the depositor dispatches SALT_DOMAIN(), a per-salt forwarder-factory getter
  for: [notes]
- id: depositor-forwarder-hash
  call: "0x0718006b3b8b5959538c4e1318f85e1fe26a5a3d"
  fn: FORWARDER_INIT_CODE_HASH()(bytes32)
  is: "0xcdf93be527858b51fe575bcbf8d2c6e3fe6c09c8adf8dc64d59915b9433e0172"
  says: the depositor dispatches FORWARDER_INIT_CODE_HASH(), the CREATE2 init-code hash of the forwarders it deploys
  for: [notes]
- id: depositor-gate-admin
  call: "0x0718006b3b8b5959538c4e1318f85e1fe26a5a3d"
  fn: gateAdmin()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the depositor's gate admin is unset at the block
  for: [notes]
sources:
- who: "skylenet:T-01a25b90-7e03-75cb-81d4-1962b0139171"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
- who: "skylenet:T-01a2ac77-4389-76f1-ab01-8fcd73a909a8"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: committee keys sit at keccak256(uint256(10))+2i+1 (both records read at the block), replaced by committee-signed setGovernanceSnapshot; thresholds verified in slot 9"
  claims: "caf3d827d6f77d77243a1dd6738364eefb60dc6cde238ca6f9f2e35c5248bca7"
---

## What happens

This deposit vault settles balances and releases withdrawals only against committee-approved signatures. A committee key whose account takes real code stops verifying; once fewer keys than the thresholds can sign, settlements and withdrawals stop and deposited funds cannot move.

## Evidence

- [The vault](https://etherscan.io/address/0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7#code) recovers settlement approvals and compares them to stored keys; the runtime calls the ecrecover precompile.
- [The committee](https://etherscan.io/address/0xe666ef0e88dd54e845802024a6cadbb17be0d8d7#readContract) has two administrators with threshold 2 and withdrawal quorum 2.

## Reviewer notes

### Mechanism

EIP-1967 proxy of a Tplus DepositVault; the implementation 0xa2dc2e98 is 23,778 bytes of unverified code, 52 selectors, one ecrecover site (pc 20,754, a shared helper). Storage read through the proxy.

Slot 0: settlement admin (0xa71d501c). Slot 1: credential manager (0x1d5fb204), the only direct caller of setGovernanceSnapshot. Slot 9 packs uint16s: nonce 115, committee 2, security council 3, withdrawal 2. Slot 10 counts 2 records of two slots at keccak256(uint256(10))+2i, the key at +2i+1: 0x8b63ce6f, 0xe87ab952 (= administrators(0), (1)). isAdministrator (helper pc 0x49f6) compares the recovered signer with that slot; the one ecrecover helper serves batch settlement, withdrawal and security council, which read slot 9.

Rotation is on chain and committee-signed: setGovernanceSnapshot (0x34c414ba, entry pc 0x39d5) writes new records in that layout (direct path: the credential manager; else signed); the settlement admin rotates through scheduleSettlementAdminChange (0x96587b04) and executeSettlementAdminChange (0x7da53faf), which read slots 9 and 0.

These recover against the current keys, so rotation must precede migration; once fewer keys than a threshold can sign, settlements and withdrawals stop.

### Checks

- The team is named on the task from its docs (docs.tplus.cx), not on the card. Header facts at block 26,590,000; row 231 of the post-snapshot proxy rows, family `0xfc9a6957`, 1 address.
- Name: no name getter, no name in the domain separator. The credential manager registers this address as the chain-1 vault; the team's SDK at a pinned commit makes each record a DepositVault, and its manifest's DepositVault ABI has exactly the 52 selectors dispatched (CredentialManager, Registry: 12).
- Holdings: no ETH, USDC, USDT or WETH; event counter 0; no token transfer listed. The one approved depositor, 0x0718006b, is a 61-byte EIP-1967 proxy of 0xb5e4644f: unverified, SALT_DOMAIN/FORWARDER_INIT_CODE_HASH (CREATE2 forwarder-factory), gateAdmin unset, no owner()/admin(), slot 0 = this vault, WETH named. Dormant.
- Activity: deployed block 26,452,535. Blockscout: 140 calls (deployment, 138 credential-manager, 1 staticcalls); Etherscan adds setDepositorStatus; node scan found 139 GovernanceSnapshotSet txs, 141 total, last 2026-12-08.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #559).
- 2026-12-10: second reader answered the question: setGovernanceSnapshot replaces the committee records; thresholds verified in slot 9 (task #1043).
- 2026-12-10: whose, name and activity read by fradamt-agent:01a25d0c-d6be (#1089).
- 2026-12-12: #2128: read the depositor, a CREATE2 forwarder-factory proxy, no owner; whose money stays open.

### Questions

- Whose money will it hold? The depositor is an unverified CREATE2 forwarder-factory proxy routing into this vault; no source states whose deposits it carries; only the team's source can settle it.