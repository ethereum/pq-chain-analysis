---
id: topupgateway-3fc2c715-bls-validator-format
format: 2
title: Lido top-up gateway cannot prove validators once keys turn post-quantum
status: confirmed
severity: LOW
justification: 'Top-ups of Lido validators stop at the fork; the gateway is an upgradeable proxy Lido''s Agent controls.'
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x3fc2c71579d80790aaa3fc7be8b66ac39dc57374"
  name: "TopUpGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3fc2c71579d80790aaa3fc7be8b66ac39dc57374#code
  proxy_of: "0xb08dbc68c521cd7a4318dc4c807a42beb20f1106"
  copies: 2
  family: '0x2b9cce4868b60e874f60387f61ebbaceaf20f074dc78bec5564c8477319aa6e4'
  upgradeable: "yes"
  admin: "0x3e40d73eb977dc6a537af587d48316fee66e9c8c"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Upgrade the gateway to rebuild the nine-field validator record with its 32-byte XMSS key before the fork.
evidence_level: source
checks:
- id: eight-leaves
  source: '0xb08dbc68c521cd7a4318dc4c807a42beb20f1106'
  file: contracts/0.8.25/CLValidatorVerifier.sol
  line: 65
  has: bytes32[8] memory leaves;
  says: the validator record is rebuilt from eight leaves
  for:
  - what
  - evidence-1
- id: bls-root
  source: '0xb08dbc68c521cd7a4318dc4c807a42beb20f1106'
  file: contracts/0.8.25/CLValidatorVerifier.sol
  line: 66
  has: leaves[0] = BLS12_381.pubkeyRoot(_w.pubkey);
  says: the first leaf is the root of a 48-byte BLS key
  for:
  - what
  - evidence-1
- id: wc-second
  source: '0xb08dbc68c521cd7a4318dc4c807a42beb20f1106'
  file: contracts/0.8.25/CLValidatorVerifier.sol
  line: 67
  has: leaves[1] = _expectedWithdrawalCredentials;
  says: the withdrawal credentials are taken as the second field
  for:
  - what
  - evidence-2
- id: locator
  call: '0xc1d0b3de6792bf6b4b37eccdcc24e45978cfd2eb'
  fn: topUpGateway()(address)
  is: '0x3fc2c71579d80790aaa3fc7be8b66ac39dc57374'
  says: 'Lido''s locator names this gateway'
  for:
  - notes
- id: key-length
  source: '0xb08dbc68c521cd7a4318dc4c807a42beb20f1106'
  file: contracts/0.8.25/TopUpGateway.sol
  line: 55
  has: uint256 internal constant PUBKEY_LENGTH = 48;
  says: the gateway takes each validator's key from the caller's witness and requires 48 bytes
  for:
  - notes
- id: key-length-check
  source: '0xb08dbc68c521cd7a4318dc4c807a42beb20f1106'
  file: contracts/0.8.25/TopUpGateway.sol
  line: 208
  has: if (vw.pubkey.length != PUBKEY_LENGTH) {
  says: a key of any other length is refused
  for:
  - notes
- id: module-checks-keys
  source: '0xdd76927045435c7605cf6f5f978cfb8cabdb5f80'
  file: contracts/0.8.25/sr/StakingRouter.sol
  line: 703
  has: The module verifies keys belong to it and reverts if invalid.
  says: the staking router passes the keys to the module, which checks them against the keys it stored
  for:
  - notes
- id: eip8530
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md
  says: the pq branch's beacon-chain spec at a pinned commit, where the Validator record has a 32-byte XMSS key, vrf_root and nine fields
  for:
  - evidence-3
- id: proxy-admin
  storage: '0x3fc2c71579d80790aaa3fc7be8b66ac39dc57374'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x3e40d73eb977dc6a537af587d48316fee66e9c8c'
  says: Lido's Agent is the gateway proxy's admin and can upgrade it
  for:
  - justification
  - action
- id: proxy-impl
  storage: '0x3fc2c71579d80790aaa3fc7be8b66ac39dc57374'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xb08dbc68c521cd7a4318dc4c807a42beb20f1106'
  says: the proxy runs the gateway implementation that rebuilds the eight-field record
  for:
  - justification
  - action
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000b08dbc68c521cd7a4318dc4c807a42beb20f1106"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x2b9cce4868b60e874f60387f61ebbaceaf20f074dc78bec5564c8477319aa6e4"
  says: "this gateway's implementation hashes to this"
  for: [notes]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000e7db98e60b907be785171447620c42f7d151f4d5"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x2b9cce4868b60e874f60387f61ebbaceaf20f074dc78bec5564c8477319aa6e4"
  says: "so does the implementation of 0x9d10c192, its copy"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Eight-leaf record with BLS pubkeyRoot first and credentials second (CLValidatorVerifier.sol:65-67) is checked on the node; proxy slots confirm implementation and Agent admin"
  claims: "a7ac7813ff62871928ead62a391bfd0e1997b6d0ffb798f3d4b7c0b148e862c2"
- who: "T-01a291f8-0423-71c9-ada6-7ab690428239, Z.ai GLM"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proof-path claims hold at the block (CLValidatorVerifier source, the staking-router read and the proxy admin re-read); no other finding covers this address."
  claims: "6d4434215c33675f9329f99423ee23f8e1fbed9dc46d5a45b904249064700f15"
- who: "skylenet:T-01a291f8-0423-71c9-ada6-7ab690428239, Z.ai GLM"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proof-path claims hold at the block (CLValidatorVerifier source, the staking-router read and the proxy admin re-read); no other finding covers this address."
  claims: "59867832224ae323ce401b4af3c9135666d36d6dbcdfd682db3d11d936e84a2b"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok at 26,588,000; the new same-code pair hashes this gateway's code and its copy's to the same 0x2b9cce48, so the copies may carry those checks. Nothing else changed."
  claims: "a6c4fdbbecd581d64a6e99cf6f0fefcb5d03635f4d8570c90508439c898c3384"
related: []
---

## What happens

This gateway tops up Lido validators after proving each validator's record against a beacon block root. It rebuilds the record as eight fields, a 48-byte BLS key first and the withdrawal credentials second. EIP-8530 makes it nine fields with an XMSS key and a new second field, so no proof verifies.

## Evidence

- The [gateway](https://etherscan.io/address/0xb08dbc68c521cd7a4318dc4c807a42beb20f1106#code) rebuilds a validator from eight leaves, the first the root of a BLS key.
- The [gateway](https://etherscan.io/address/0xb08dbc68c521cd7a4318dc4c807a42beb20f1106#code) puts the expected withdrawal credentials in the second leaf.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator) the record holds a 32-byte XMSS key, then vrf_root, then the withdrawal credentials.

## Reviewer notes

### Mechanism

TopUpGateway proves each validator with CLValidatorVerifier._verifyValidator, which reads the EIP-4788 root and verifies _validatorHashTreeRoot (lines 60-86): eight leaves, leaves[0] = pubkeyRoot of the BLS key (line 66), leaves[1] = the expected credentials (line 67). The pq Validator container has nine fields (pubkey: XMSSPubkey, vrf_root, withdrawal_credentials, ...), and every validator takes a new key at the fork, so the rebuilt root never matches. The keys come from the caller's witnesses, which must be 48 bytes long (TopUpGateway.sol lines 55 and 208), and go on to StakingRouter.topUp, where the staking module checks them against the keys it stored (StakingRouter.sol line 703). A fixed gateway therefore also needs the 32-byte keys accepted, and the modules need to match their stored BLS keys with the new ones.

### Checks

- The implementations of this gateway and of its copy 0x9d10c192 run the same code (`same-code`, `same-code-twin`), so the copy's source lines are read here.
- eth_getCode at block 26,588,000: 2,497 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xb08dbc68c521cd7a4318dc4c807a42beb20f1106
- EIP-1967 admin slot at block 26,588,000: 0x3e40d73eb977dc6a537af587d48316fee66e9c8c
- Sourcify/Blockscout for 0x3fc2c71579d80790aaa3fc7be8b66ac39dc57374: verified, name OssifiableProxy
- Sourcify/Blockscout for 0xb08dbc68c521cd7a4318dc4c807a42beb20f1106: verified, name TopUpGateway
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Read the implementation's verified source on Sourcify; proxy and admin facts are the scaffold's, at block 26,588,000. Gloas moves state indices too; the constructor's PREV/CURR gindices cover that, not the record format.
- Found from XATU traces: this address called the EIP-4788 beacon roots contract between blocks 25,900,000 and 26,588,289. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360 (pq branch).

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-08: judgment written for issue #206.
- 2026-12-09: CPerezz:01a257ad (task #674) answered the open question from the gateway's and the staking router's
  verified sources; confirmed (rating unchanged, LOW: an upgrade by Lido's Agent).
- 2026-12-27: `same-code` and `same-code-twin` added for the copy of #5760; nothing else changes.
