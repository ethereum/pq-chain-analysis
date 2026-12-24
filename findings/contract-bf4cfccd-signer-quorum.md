---
id: contract-bf4cfccd-signer-quorum
format: 2
title: "Strike vault pays withdrawals on three of five validators' forgeable ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys withdraw users' USDC; three governors can queue an upgrade."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xbf4cfccd11257e568a936a7867d138f54a43cffa#code
  proxy_of: "0x81bb05904e3102b4312f855ccee48904deaa0a7c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x643381adf2f9a677539daef42a92cba2b12e17c6"
value:
  usd: 22328
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Queue an upgrade that checks post-quantum validator and governor signatures."
evidence_level: bytecode
checks:
- id: "impl"
  storage: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000081bb05904e3102b4312f855ccee48904deaa0a7c"
  says: "the proxy runs the code at 0x81bb05904e3102b4312f855ccee48904deaa0a7c"
  for:
  - proxy_of
  - upgradeable
- id: "domain"
  call: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  fn: "eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])"
  is: ["0x0f", "StrikeFinanceVault", "2", "1", "0xbf4cfccd11257e568a936a7867d138f54a43cffa", "0x0000000000000000000000000000000000000000000000000000000000000000", []]
  says: "the proxy's EIP-712 domain name is StrikeFinanceVault"
  for:
  - what
- id: "governors"
  call: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  fn: "governors()(address[])"
  is: ["0x043a204e4c35382782eb48cc6267a4f8756ea39d", "0x26e2f57a6133908f2317a500428465880be1bd8d", "0x2b0b0ee395e5ec8c9444150e9aaa9d01a925f95b", "0x3e657bf5ee5a8aaea5dd5b8b76ab94f01a0fb5fe", "0xbb54b102933de67a92cb6ad86ef01bdbfe9c6aa5"]
  says: "the vault lists five governors"
  for:
  - evidence-3
- id: "gov-thr"
  call: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  fn: "governorThreshold()(uint64)"
  is: 3
  says: "three governor signatures are needed"
  for:
  - evidence-3
  - justification
- id: "gov-gate"
  call: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  data: "0x2aba9a2800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000184232097e9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e7000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "0xf2d0dde600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003"
  says: "a governance proposal with one bad signature reverts: 3 governor signatures needed"
  for:
  - evidence-3
- id: "rec-impl"
  bytecode: "0x81bb05904e3102b4312f855ccee48904deaa0a7c"
  has: "019060a0016020604051602081039080840390855afa"
  says: "the implementation recovers signatures by a call to address 1 given no fixed gas amount"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "sel-bw"
  selector: "0x81bb05904e3102b4312f855ccee48904deaa0a7c"
  fn: "batchWithdraw((bytes32,address,address,uint256,uint256)[],address[],bytes[],bytes)"
  says: "the implementation dispatches batchWithdraw"
  for:
  - evidence-1
- id: "no-1271-i"
  bytecode: "0x81bb05904e3102b4312f855ccee48904deaa0a7c"
  has: "1626ba7e"
  absent: true
  says: "the implementation holds no ERC-1271 isValidSignature selector"
  for:
  - notes
- id: "vcount"
  call: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  fn: "validatorCount()(uint64)"
  is: 5
  says: "the vault has five validators"
  for:
  - what
  - evidence-1
- id: "vthr"
  call: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  fn: "signatureThreshold()(uint64)"
  is: 3
  says: "three validator signatures are needed"
  for:
  - what
  - evidence-1
  - justification
- id: "wd-tx"
  tx: "0xc78bf4f24b06cfad2f51652eecbbeecb37b77a9840eda67b08bdbf9559ef274f"
  to: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  ok: true
  says: "a real batchWithdraw to the vault succeeded"
  for:
  - evidence-2
- id: "timelock"
  call: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  fn: "timelockConfig()(uint256,uint256)"
  is: [86400, 604800]
  says: "queued actions wait 86,400 seconds and expire 604,800 seconds later"
  for:
  - notes
- id: "no-direct-up"
  call: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  data: "0x4f1ef286000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x643381adf2f9a677539daef42a92cba2b12e17c6"
  reverts_with: "0x922cb675"
  says: "upgradeToAndCall reverts DirectUpgradeDisabled even from the owner"
  for:
  - notes
  - upgradeable
- id: "gov-module"
  bytecode: "0x81bb05904e3102b4312f855ccee48904deaa0a7c"
  has: "62a012bdb4ddeb6b6ac4f48536855493e1c79c23"
  says: "the implementation embeds the governance module 0x62a012bdb4ddeb6b6ac4f48536855493e1c79c23"
  for:
  - notes
  - upgradeable
- id: "gov-upgrade-sel"
  selector: "0x62a012bdb4ddeb6b6ac4f48536855493e1c79c23"
  fn: "proposeUpgrade(address,bytes,uint256,uint256,bytes[])"
  says: "the governance module has a proposeUpgrade function"
  for:
  - notes
  - upgradeable
  - justification
  - action
- id: "gov-upgrade-gate"
  call: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  data: "0x2aba9a280000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000018401230398000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000003e7000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "0xf2d0dde600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003"
  says: "an upgrade proposal sent through the vault's governance entry reaches the governor check: one bad signature, three needed"
  for:
  - notes
  - upgradeable
  - justification
- id: "owner"
  call: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  fn: "owner()(address)"
  is: "0x643381adf2f9a677539daef42a92cba2b12e17c6"
  says: "the vault's owner() is 0x643381adf2f9a677539daef42a92cba2b12e17c6"
  for:
  - notes
  - admin
- id: "usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbf4cfccd11257e568a936a7867d138f54a43cffa"]
  is: "22117577124"
  says: "the vault holds 22,117.58 USDC"
  for:
  - what
  - evidence-3
  - whose
- id: "dep1"
  tx: "0x88de1b96b31efc258b0626e61b97035b268ebb093282c80a90edaae072841efd"
  to: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  ok: true
  says: "a deposit by 0x2dd6e7c667784e4477e695e788b9ba43f1ca243f succeeded"
  for:
  - what
  - whose
- id: "dep2"
  tx: "0xa87fbbf659a5dec66ae6be0fea7f61bf8aea0db18640a06d663da32c870f21a8"
  to: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  ok: true
  says: "a deposit by 0x16a533cf32d9961d4d77487b44bdc9b6ae57412f succeeded"
  for:
  - what
  - whose
- id: "guard-thr"
  call: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  fn: "guardianThreshold()(uint64)"
  is: 3
  says: "three guardian signatures are needed"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: three of five validator signatures recovered at address 1, a real batchWithdraw, and an upgrade only through proposeUpgrade with three governor signatures"
  claims: "508479eadd15c00836d2e985e262d130fd37da461a7d334aec06a8f11e9c5a7a"
related:
- contract-bf4cfccd-rotate-signer-before-migrating
---

## What happens

StrikeFinanceVault holds USDC traders deposited. It pays withdrawals that three of its five validators sign with ECDSA. A quantum attacker who derives three keys can sign withdrawals of all the USDC to any address.

## Evidence

- [The vault](https://etherscan.io/address/0xbf4cfccd11257e568a936a7867d138f54a43cffa) lists five validators and needs three signatures; its code recovers them with ecrecover.
- [A batch of withdrawals](https://etherscan.io/tx/0xc78bf4f24b06cfad2f51652eecbbeecb37b77a9840eda67b08bdbf9559ef274f) succeeded on their signatures.
- It holds [22,118 USDC](https://etherscan.io/address/0xbf4cfccd11257e568a936a7867d138f54a43cffa). Governance changes also rest on ECDSA: three of five governors.

## Reviewer notes

### Mechanism

Unverified; read from bytecode. withdraw and batchWithdraw recover validator signatures with a STATICCALL to address 1 and need signatureThreshold (3) of five. The owner cannot upgrade directly (DirectUpgradeDisabled). The vault's governance entry 0x2aba9a28 runs the module 0x62a012bd, whose proposeUpgrade, like every governance action, needs three governor signatures (ECDSA too) and waits 86,400 seconds; three guardians can pause. Rated MEDIUM (exposure rubric, step 3): a contract upgrade, which the governors can propose.

### Checks

- eth_getCode at block 26,700,000: 163 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x81bb05904e3102b4312f855ccee48904deaa0a7c
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x643381adf2f9a677539daef42a92cba2b12e17c6
- Sourcify for 0xbf4cfccd11257e568a936a7867d138f54a43cffa: verified, name ERC1967Proxy
- Sourcify and Etherscan for 0x81bb05904e3102b4312f855ccee48904deaa0a7c: not verified
- value at block 26,700,000: 0.00 ETH + 3 priced tokens = $22,328
- Ruled out: a direct upgrade by the owner: it reverts DirectUpgradeDisabled.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000: the upgrade goes through the governance module's proposeUpgrade; MEDIUM kept (exposure rubric, step 3).
