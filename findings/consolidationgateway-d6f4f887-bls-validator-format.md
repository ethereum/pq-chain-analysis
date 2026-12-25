---
id: consolidationgateway-d6f4f887-bls-validator-format
format: 2
title: "Lido's new consolidation gateway cannot prove targets after the fork"
status: confirmed
severity: LOW
justification: "Consolidation proofs assume the eight-field record; Lido's Agent can upgrade the locator and vault to a fixed gateway."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-24
block: 26703000
contract:
  address: "0xd6f4f8877d5166f8e41213d9bc4fa9de45e3c5ba"
  name: "ConsolidationGateway"
  project: lido
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd6f4f8877d5166f8e41213d9bc4fa9de45e3c5ba#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the locator and withdrawal vault to a gateway that proves credentials in the nine-field record before the fork."
evidence_level: source
checks:
- id: "wc-sibling"
  source: "0xd6f4f8877d5166f8e41213d9bc4fa9de45e3c5ba"
  file: "contracts/0.8.25/CLProofVerifier.sol"
  line: 59
  has: "uint8 private constant WC_PUBKEY_PARENT_DEPTH = 2;"
  says: "the proof starts from the parent of the key and the withdrawal credentials, two levels below the record root"
  for:
  - what
  - evidence-1
- id: "leaf"
  source: "0xd6f4f8877d5166f8e41213d9bc4fa9de45e3c5ba"
  file: "contracts/0.8.25/CLProofVerifier.sol"
  line: 163
  has: "bytes32 leaf = BLS12_381.sha256Pair(BLS12_381.pubkeyRoot(_witness.pubkey), _withdrawalCredentials);"
  says: "the leaf pairs a BLS key root with the withdrawal credentials as siblings"
  for:
  - what
  - evidence-1
- id: "used"
  source: "0xd6f4f8877d5166f8e41213d9bc4fa9de45e3c5ba"
  file: "contracts/0.8.25/consolidation/ConsolidationGateway.sol"
  line: 203
  has: "_validatePubKeyWCProof(groups[i].targetWitness, withdrawalCredentials);"
  says: "each consolidation proves its target validator this way"
  for:
  - what
  - evidence-2
- id: "beacon-roots"
  source: "0xd6f4f8877d5166f8e41213d9bc4fa9de45e3c5ba"
  file: "contracts/0.8.25/CLProofVerifier.sol"
  line: 132
  has: "address public constant BEACON_ROOTS = 0x000F3df6D732807Ef1319fB7B8bB8522d0Beac02;"
  says: "proofs are checked against EIP-4788 beacon block roots"
  for:
  - what
- id: "project"
  source: "0xd6f4f8877d5166f8e41213d9bc4fa9de45e3c5ba"
  file: "contracts/0.8.25/consolidation/ConsolidationGateway.sol"
  line: 1
  has: "SPDX-FileCopyrightText: 2025 Lido"
  says: "the source carries Lido's copyright"
  for:
  - project
- id: "live-locator"
  call: "0xc1d0b3de6792bf6b4b37eccdcc24e45978cfd2eb"
  fn: "consolidationGateway()(address)"
  is: "0x17be979344f2c2cc806229a532d92f8742c10462"
  says: "Lido's live locator still names the old gateway"
  for:
  - what
  - justification
- id: "new-locator"
  call: "0x9bdf9dadcb30f603a7aabc9da94b00e1274c69d1"
  fn: "consolidationGateway()(address)"
  is: "0xd6f4f8877d5166f8e41213d9bc4fa9de45e3c5ba"
  says: "the deployed new locator names this gateway"
  for:
  - justification
  - action
- id: "locator-admin"
  call: "0xc1d0b3de6792bf6b4b37eccdcc24e45978cfd2eb"
  fn: "proxy__getAdmin()(address)"
  is: "0x3e40d73eb977dc6a537af587d48316fee66e9c8c"
  says: "Lido's Agent administers the locator proxy and can upgrade it"
  for:
  - justification
  - action
- id: "locator-impl"
  storage: "0xc1d0b3de6792bf6b4b37eccdcc24e45978cfd2eb"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x60e09f1791f1168d0450e4f100616b4a3f95119c"
  says: "the live locator proxy still runs the old locator implementation"
  for:
  - notes
- id: "vault-gateway"
  call: "0xb9d7934878b5fb9610b3fe8a5e441e8fad7e293f"
  fn: "CONSOLIDATION_GATEWAY()(address)"
  is: "0x17be979344f2c2cc806229a532d92f8742c10462"
  says: "Lido's withdrawal vault names the old gateway"
  for:
  - justification
  - action
- id: "new-vault-gateway"
  call: "0xe5ed3396671d895ee4885f221d86d58b4bedb10e"
  fn: "CONSOLIDATION_GATEWAY()(address)"
  is: "0xd6f4f8877d5166f8e41213d9bc4fa9de45e3c5ba"
  says: "the new withdrawal vault implementation names this gateway"
  for:
  - justification
  - action
- id: "vault-admin"
  storage: "0xb9d7934878b5fb9610b3fe8a5e441e8fad7e293f"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x3e40d73eb977dc6a537af587d48316fee66e9c8c"
  says: "Lido's Agent is the vault proxy's admin and can upgrade it"
  for:
  - justification
  - action
- id: "vault-impl"
  storage: "0xb9d7934878b5fb9610b3fe8a5e441e8fad7e293f"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0xfb4521bd151bfb45db6045d2d07e58e0f597e340"
  says: "the vault proxy still runs the old implementation"
  for:
  - notes
- id: "eip8530"
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator"
  says: "the pq branch's beacon-chain spec at a pinned commit, where the Validator record has a 32-byte XMSS key, vrf_root and nine fields"
  for:
  - evidence-3

sources:
- who: "skylenet:T-01a2aa51-4d14-77f4-b96d-ad6528d6bec9, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-run on the node and the verified source read here: key root and credentials proven as siblings (line 163) for each target; Lido's Agent administers locator and vault."
  claims: "9054ec92648af64d42fedc33eebc80c6fb21b20097c30581fa9eb651be0f529b"
related: []
---

## What happens

This new Lido consolidation gateway proves each target validator's public key and withdrawal credentials against a beacon block root before sending consolidation requests. It expects them as sibling leaves of an eight-field record. EIP-8530 puts a new field between them, so no target can be proven.

## Evidence

- The [gateway](https://etherscan.io/address/0xd6f4f8877d5166f8e41213d9bc4fa9de45e3c5ba#code) pairs the BLS key root with the withdrawal credentials as siblings two levels below the validator root.
- Each [consolidation](https://etherscan.io/address/0xd6f4f8877d5166f8e41213d9bc4fa9de45e3c5ba#code) proves its target validator this way before the request is sent.
- Under [EIP-8530](https://github.com/ethereum/EIPs/blob/94433ac718cc93de3a0cc1ce674c019ccd4d1d5f/EIPS/eip-8530.md) a validator's second field is vrf_root; its withdrawal credentials move to the third.

## Reviewer notes

### Mechanism

addConsolidationRequests checks each group's target with _validatePubKeyWCProof (ConsolidationGateway.sol line 203). CLProofVerifier builds sha256(pubkeyRoot(pubkey), withdrawalCredentials) (line 163) and verifies it at GI_PUBKEY_WC_PARENT, depth 2 (lines 59-63), against the EIP-4788 root (line 132, _getParentBlockRoot at 215). In the pq Validator container the record has nine fields, the key is a 32-byte XMSS key, and vrf_root sits between the key and the credentials, so the pair is no node of the tree and every proof fails. The gateway sends requests through Lido's withdrawal vault (proxy 0xb9d79348, implementation 0xfb4521bd), which accepts them only from its immutable CONSOLIDATION_GATEWAY. The live locator still names the old gateway (0x17be9793) and the live vault still names it; a new LidoLocator (0x9bdf9dad) and a new WithdrawalVault implementation (0xe5ed3396) name this gateway but are not yet installed. Lido's Agent administers both the locator proxy and the vault proxy, so upgrading them to the new locator and vault implementation is the live update path. Value 0.

### Checks

- eth_getCode at block 26,703,000: 8,286 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgrade selector
- owner() and admin() at block 26,703,000: no answer
- Sourcify for 0xd6f4f8877d5166f8e41213d9bc4fa9de45e3c5ba: verified, name ConsolidationGateway
- value at block 26,703,000: 0.00 ETH + 0 priced tokens = $0
- Read the verified source on Sourcify; locator, vault, and their admin slots read at block 26,703,000. XATU traces show 6 setup calls from block 26,692,623 to 26,692,628.
- Found from the scan of creations in blocks 26,439,000 to 26,703,337 for code that pushes the beacon-roots address. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26703000.
- 2026-12-25: judgment written for issue #5215.
- 2026-12-25: confirmed for issue #5245; the proof path and the way to replace the contract re-read in the verified source and on chain.
