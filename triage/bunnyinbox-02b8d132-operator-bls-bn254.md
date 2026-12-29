---
id: bunnyinbox-02b8d132-operator-bls-bn254
format: 2
title: "BunnyInbox accepts EigenDA certificates on BN254 quorums quantum can forge"
status: candidate
severity: MEDIUM
justification: "A forged operator quorum makes any certificate pass this inbox; only a proxy upgrade by its admin Safe can fix it."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x02b8d1329b653d6f53a8420c8ddbbbb5518f51b2"
  name: "BunnyInbox"
  project: megaeth
  label:
  code: verified
  code_url: https://etherscan.io/address/0x02b8d1329b653d6f53a8420c8ddbbbb5518f51b2#code
  proxy_of: "0x59888ea06a54bdc7d495c24513ed5b7a58ed7804"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x92e0e0b15e3e99b32c9ed9ad284f939553c7b7d6"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Verify a post-quantum aggregate certificate instead of the BN254 quorum check, through an upgrade or a new deployment."
evidence_level: source
checks:
- id: fallback
  source: '0x59888ea06a54bdc7d495c24513ed5b7a58ed7804'
  file: "src/integrations/cert/BunnyInbox.sol"
  line: 44
  has: "fallback() external {"
  says: "the fallback is open to any caller"
  for:
  - what
  - evidence-1
- id: call
  source: '0x59888ea06a54bdc7d495c24513ed5b7a58ed7804'
  file: "src/integrations/cert/BunnyInbox.sol"
  line: 56
  has: "verifier.checkDACertReverts(cert);"
  says: "it reverts unless the verifier accepts the certificate"
  for:
  - action
  - what
  - evidence-1
- id: verifier
  storage: '0x02b8d1329b653d6f53a8420c8ddbbbb5518f51b2'
  slot: '0x0'
  is: '0x00000000000000000000a4f38615e6a1846ccd7ff08e8179cbdac8f5ff3b0001'
  says: "slot 0 holds the verifier 0xa4f38615 (with the initializer bytes)"
  for:
  - what
  - evidence-2
- id: init
  source: '0x59888ea06a54bdc7d495c24513ed5b7a58ed7804'
  file: "src/integrations/cert/BunnyInbox.sol"
  line: 37
  has: "function initialize(IEigenDACertVerifierBase _verifier) external initializer {"
  says: "the verifier is set once, in initialize"
  for:
  - justification
  - notes
- id: named
  call: '0x1ed92e1bc9a2735216540eddd0191144681cb77e'
  fn: "batchInbox()(address)"
  is: '0x02b8d1329b653d6f53a8420c8ddbbbb5518f51b2'
  says: "an OP-stack SystemConfig, 0x1ed92e1b, names this contract as its chain's batch inbox"
  for:
  - notes
- id: named-meaning
  source: '0x7f84feb1ceb9c91844ee80c63d153d9128fb40e9'
  file: "src/L1/SystemConfig.sol"
  line: 269
  has: "function batchInbox() external view returns (address addr_) {"
  says: "the SystemConfig's getter for the batch inbox"
  for:
  - notes
- id: batcher
  call: '0x1ed92e1bc9a2735216540eddd0191144681cb77e'
  fn: "batcherHash()(bytes32)"
  is: '0x000000000000000000000000b98c6b1a805b96707a43e1f1acfa163b68098fa6'
  says: "that SystemConfig names 0xb98c6b1a as its batcher"
  for:
  - notes
- id: last
  tx: '0xe0ae71daff334f52d396338ef976d0e7796ffdfcdaf2df1c1ac029b21c3939cc'
  to: '0x02b8d1329b653d6f53a8420c8ddbbbb5518f51b2'
  ok: true
  says: "a certificate transaction to this inbox, in block 24,875,098, succeeded"
  for:
  - notes
- id: elsewhere
  tx: '0xb90378a1c714af33f90de49a124314cfcd8ff81bae101a4cc684fd808b0c686c'
  to: '0x00656c604fc470e6a566a695b74455e18a6d75d3'
  ok: true
  says: "a transaction with the same certificate prefix, to 0x00656c60 in block 26,589,993"
  for:
  - notes
- id: elsewhere-code
  code: '0x00656c604fc470e6a566a695b74455e18a6d75d3'
  is: "empty"
  says: "0x00656c60 has no code, so nothing on chain checks a certificate sent there"
  for:
  - notes
- id: admin-code
  code: '0x92e0e0b15e3e99b32c9ed9ad284f939553c7b7d6'
  is: "contract"
  bytes: 171
  says: "the proxy's admin 0x92e0e0b1 is a contract"
  for:
  - notes
- id: admin-safe
  call: '0x92e0e0b15e3e99b32c9ed9ad284f939553c7b7d6'
  fn: "getThreshold()(uint256)"
  is: 6
  says: "the proxy's admin is a Safe that needs 6 owner approvals"
  for:
  - action
  - notes
  - justification
- id: team
  ref: https://github.com/megaeth-labs/documentation/blob/7cca9d99009e31fc8b4528b3fa90c657a9369872/docs/dev/send-tx/contracts.md
  says: "MegaETH's own contract list names 0x1ed92e1b as its SystemConfigProxy on Ethereum"
  for:
  - project
  - notes
- id: config-owner
  call: '0x1ed92e1bc9a2735216540eddd0191144681cb77e'
  fn: "owner()(address)"
  is: '0x92e0e0b15e3e99b32c9ed9ad284f939553c7b7d6'
  says: "the same Safe owns the SystemConfig"
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Anyone can send a raw EigenDA certificate to this inbox's fallback; it decodes the certificate and reverts unless the verifier 0xa4f38615 accepts it, which rests on EigenDA operators' BN254 BLS quorum. Forged operator keys make a certificate for data nobody holds pass.

## Evidence

- The [fallback](https://etherscan.io/address/0x59888ea06a54bdc7d495c24513ed5b7a58ed7804#code) calls verifier.checkDACertReverts on the decoded certificate.
- Its [verifier](https://etherscan.io/address/0xa4f38615e6a1846ccd7ff08e8179cbdac8f5ff3b#code) is stored in slot 0.

## Reviewer notes

### Mechanism

fallback (BunnyInbox.sol line 44) strips a 4-byte prefix, RLP-decodes an EigenDACertV3 and calls checkDACertReverts on the stored verifier (line 56), EigenDA certificate verifier 0xa4f38615, which calls EigenDA's ServiceManager checkSignatures. A transaction to this inbox succeeds only for a certificate the verifier accepts, which is what an off-chain derivation pipeline can read; the contract stores nothing. The verifier is set once, in initialize (line 37); no function changes it.

### Checks

- Path state: open, and idle. The fallback has no guard and the verifier is set. SystemConfig 0x1ed92e1b names this contract as its chain's batch inbox and 0xb98c6b1a as its batcher. The latest transaction to the inbox that Etherscan lists is 0xe0ae71da, from that batcher, in block 24,875,098; from block 24,875,178 its transactions with the same prefix go to 0x00656c60, an address without code (one in block 26,589,993). Transaction lists and senders: Etherscan and eth_getTransactionByHash, not checks.
- Its proxy admin is a Safe needing 6 owner approvals; it also owns the SystemConfig.
- The team: MegaETH's documentation lists the SystemConfig 0x1ed92e1b as its own.
- Leads, not checks: L2BEAT's MegaETH config (commit 2712f555abfc327280a518ebcf02b7a6dd7b253f) counts batches here only from 2026-02-09 to 2026-04-14, to 0x00656c60 before and after; the chain has switched inboxes twice.
- The finder's traces: 12,592 calls to the verifier in the 200,000 blocks to 24,875,098 (XATU).
- eth_getCode at block 26,590,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x59888ea06a54bdc7d495c24513ed5b7a58ed7804
- EIP-1967 admin slot at block 26,590,000: 0x92e0e0b15e3e99b32c9ed9ad284f939553c7b7d6
- Sourcify/Blockscout for 0x02b8d1329b653d6f53a8420c8ddbbbb5518f51b2: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x59888ea06a54bdc7d495c24513ed5b7a58ed7804: verified, name BunnyInbox
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- Do MegaETH's nodes still accept batches sent to this inbox, or only to 0x00656c60? Its SystemConfig names it, and its admin Safe can point the batcher back without a code change. A check cannot settle it: the rule is in the nodes' rollup configuration, which MegaETH does not publish. If they do not and will not, this is a retired copy and the entry is removed.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading on #1693: stays a candidate. The SystemConfig that names it and its admin Safe read; path state corrected from live to open and idle since block 24,875,098; the question narrowed to whether the chain still reads this inbox.
- 2026-12-11: checked on #1840: stays a candidate. Team named from its own documentation; outside readings say batches left this inbox on 2026-04-14, but the chain has moved back to an inbox before, so whether its nodes still read it needs MegaETH.
