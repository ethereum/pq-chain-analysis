---
id: consolidationgateway-17be9793-bls-validator-format
format: 2
title: Lido consolidation gateway cannot prove targets once keys turn post-quantum
status: confirmed
severity: LOW
justification: 'Consolidation requests stop at the fork; Lido''s Agent can upgrade the withdrawal vault to a fixed gateway.'
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x17be979344f2c2cc806229a532d92f8742c10462"
  name: "ConsolidationGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x17be979344f2c2cc806229a532d92f8742c10462#code
  proxy_of:
  copies: 2
  family: '0xe81ac43837851d72d63034b8af036f7b154a61d532268d4d8d655af754eb6951'
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Deploy a gateway that proves the credentials at their new place in the nine-field record; upgrade the withdrawal vault to name it.
evidence_level: source
checks:
- id: wc-sibling
  source: '0x17be979344f2c2cc806229a532d92f8742c10462'
  file: contracts/0.8.25/vaults/predeposit_guarantee/CLProofVerifier.sol
  line: 58
  has: uint8 private constant WC_PUBKEY_PARENT_DEPTH = 2;
  says: the proof starts from the parent of the key and the withdrawal credentials, two levels below the record root
  for:
  - what
  - evidence-1
- id: leaf
  source: '0x17be979344f2c2cc806229a532d92f8742c10462'
  file: contracts/0.8.25/vaults/predeposit_guarantee/CLProofVerifier.sol
  line: 160
  has: bytes32 leaf = BLS12_381.sha256Pair(BLS12_381.pubkeyRoot(_witness.pubkey), _withdrawalCredentials);
  says: the leaf pairs a BLS key root with the withdrawal credentials as siblings
  for:
  - what
  - evidence-1
- id: used
  source: '0x17be979344f2c2cc806229a532d92f8742c10462'
  file: contracts/0.8.25/consolidation/ConsolidationGateway.sol
  line: 206
  has: _validatePubKeyWCProof(groups[i].targetWitness, withdrawalCredentials);
  says: each consolidation proves its target validator this way
  for:
  - what
  - evidence-2
- id: locator
  call: '0xc1d0b3de6792bf6b4b37eccdcc24e45978cfd2eb'
  fn: consolidationGateway()(address)
  is: '0x17be979344f2c2cc806229a532d92f8742c10462'
  says: 'Lido''s locator names this gateway'
  for:
  - notes
- id: locator-admin
  call: '0xc1d0b3de6792bf6b4b37eccdcc24e45978cfd2eb'
  fn: proxy__getAdmin()(address)
  is: '0x3e40d73eb977dc6a537af587d48316fee66e9c8c'
  says: 'Lido''s Agent can upgrade the locator'
  for:
  - notes
- id: vault-gateway
  call: '0xb9d7934878b5fb9610b3fe8a5e441e8fad7e293f'
  fn: CONSOLIDATION_GATEWAY()(address)
  is: '0x17be979344f2c2cc806229a532d92f8742c10462'
  says: Lido's withdrawal vault names this gateway
  for:
  - justification
  - action
- id: vault-only-gateway
  source: '0xfb4521bd151bfb45db6045d2d07e58e0f597e340'
  file: contracts/0.8.9/WithdrawalVault.sol
  line: 199
  has: 'if (msg.sender != CONSOLIDATION_GATEWAY) {'
  says: the vault sends consolidation requests only for that gateway
  for:
  - justification
  - action
- id: vault-gateway-immutable
  source: '0xfb4521bd151bfb45db6045d2d07e58e0f597e340'
  file: contracts/0.8.9/WithdrawalVault.sol
  line: 31
  has: address public immutable CONSOLIDATION_GATEWAY;
  says: the vault's implementation holds the gateway as an immutable, so a new gateway needs a new implementation
  for:
  - justification
  - action
- id: vault-impl
  storage: '0xb9d7934878b5fb9610b3fe8a5e441e8fad7e293f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xfb4521bd151bfb45db6045d2d07e58e0f597e340'
  says: the vault proxy runs that implementation
  for:
  - justification
- id: vault-admin
  storage: '0xb9d7934878b5fb9610b3fe8a5e441e8fad7e293f'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x3e40d73eb977dc6a537af587d48316fee66e9c8c'
  says: Lido's Agent is the vault proxy's admin and can upgrade it
  for:
  - justification
  - action
- id: eip8530
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md
  says: the pq branch's beacon-chain spec at a pinned commit, where the Validator record has a 32-byte XMSS key, vrf_root and nine fields
  for:
  - evidence-3
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257ad, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gateway proves sha256(pubkeyRoot, wc) at a fixed depth-2 node (CLProofVerifier.sol:58,160) for every target (ConsolidationGateway.sol:206); the vault accepts only the immutable gateway"
  claims: "335aaaa7bd8b6d2022b3ad0faa02da887032ecf4b03db52a41231a3e2f3f3b10"
- who: "T-01a291f8-0423-71c9-ada6-7ab690428239, Z.ai GLM"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the source checks, the locator and vault reads returned the card's values at the block, and no other finding covers this address."
  claims: "0002ef0335c3181081f384127cc2add8d054b899ef6f9ad3b32f58bc88e728e1"
related: []
---

## What happens

This gateway sends consolidation requests for Lido validators after proving each target validator's key and withdrawal credentials against a beacon block root. It assumes they are sibling leaves of an eight-field record. EIP-8530 puts a new field between them, so no target can be proven.

## Evidence

- The [gateway](https://etherscan.io/address/0x17be979344f2c2cc806229a532d92f8742c10462#code) proves a leaf that pairs the BLS key root with the withdrawal credentials, two levels below the validator record.
- Each [consolidation](https://etherscan.io/address/0x17be979344f2c2cc806229a532d92f8742c10462#code) proves its target validator this way before the request is sent.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator) a validator's second field is vrf_root and its withdrawal credentials move to the third.

## Reviewer notes

### Mechanism

addConsolidationRequests checks each group's target with _validatePubKeyWCProof (line 206). CLProofVerifier builds sha256(pubkeyRoot(pubkey), wc) (line 160) and verifies it at GI_PUBKEY_WC_PARENT, depth 2, position 0 (lines 58-63), concatenated with the validator's gindex. In the pq Validator container the record has nine fields (depth 4), the key is a 32-byte XMSS key, and vrf_root sits between key and credentials, so the pair is no node of the tree and every proof fails. The gateway sends its requests through Lido's withdrawal vault (proxy 0xb9d79348, implementation 0xfb4521bd), which accepts them only from CONSOLIDATION_GATEWAY, an immutable of that implementation (WithdrawalVault.sol lines 31 and 199). Setting a new gateway in the locator alone is not enough: Lido's Agent, the vault proxy's admin, upgrades the vault to an implementation naming the fixed gateway.

### Checks

- eth_getCode at block 26,588,000: 8,500 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x17be979344f2c2cc806229a532d92f8742c10462: verified, name ConsolidationGateway
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Read the verified source on Sourcify; locator values read at block 26,588,000. Gloas moves state indices too; the constructor's PREV/CURR gindices cover that, not the record format.
- Found from XATU traces: this address called the EIP-4788 beacon roots contract between blocks 25,900,000 and 26,588,289. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360 (pq branch).

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-08: judgment written for issue #206.
- 2026-12-09: CPerezz:01a257ad (task #674) answered the open question from the withdrawal vault's verified source:
  the vault holds the gateway as an immutable, so the justification and action now name the vault upgrade instead
  of the locator (rating unchanged, LOW: an upgrade by a live admin). Confirmed.
