---
id: proxy-afc2f2d8-signed-shortcut-lost
format: 2
title: Safe owners whose accounts take real code must approve on chain
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing locks: an owner whose account takes real code still approves by approveHash, a direct call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xafc2f2d803479a2af3a72022d54cc0901a0ec0d6'
  name: Proxy
  code: verified
  code_url: https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code
  proxy_of: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have owners who move their accounts to real code approve transactions with approveHash instead of an ECDSA
  signature.
evidence_level: onchain
checks:
- id: single
  storage: '0xafc2f2d803479a2af3a72022d54cc0901a0ec0d6'
  slot: '0x0'
  is: '0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552'
  says: the proxy runs the Safe 1.3.0 singleton
  for:
  - evidence-1
  - proxy_of
  - what
- id: ver
  call: '0xafc2f2d803479a2af3a72022d54cc0901a0ec0d6'
  fn: VERSION()(string)
  is: 1.3.0
  says: Safe version 1.3.0
  for:
  - what
- id: owners
  call: '0xafc2f2d803479a2af3a72022d54cc0901a0ec0d6'
  fn: getOwners()(address[])
  is:
  - '0x9f7dfab2222a473284205cddf08a677726d786a0'
  - '0x5210c4dcd7eb899a1274fd6471adec9896ae05aa'
  - '0x1d805bc00b8fa3c96ae6c8fa97b2fd24b19a9801'
  - '0xaca7bd07a8c207f7964261c2cf1e0fbfcff37836'
  - '0x658d9b51639db19b410e61d2d26207509b994993'
  - '0x3d1df1a816577a62db61281f673c4f43ae063490'
  says: six owners
  for:
  - justification
  - what
- id: thr
  call: '0xafc2f2d803479a2af3a72022d54cc0901a0ec0d6'
  fn: getThreshold()(uint256)
  is: 3
  says: three owners must approve
  for:
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  is: '0'
  says: no ETH at the block
  args:
  - '0xafc2f2d803479a2af3a72022d54cc0901a0ec0d6'
  for:
  - what
- id: nonce
  call: '0xafc2f2d803479a2af3a72022d54cc0901a0ec0d6'
  fn: nonce()(uint256)
  is: 53
  says: 53 Safe transactions executed
  for:
  - what
- id: approve
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: approveHash(bytes32)
  says: the singleton has approveHash
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-afc2f2d8, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Safe owners whose accounts take real code must approve on chain. This address is a Safe 1.3.0 wallet
    with six owners and a threshold of three; it holds no ETH and has run 53 transactions. An owner whose account
    takes real code loses its off-chain ECDSA signature but still approves on chain with approveHash; an EIP-7702
    delegation keeps working. Have owners who move their accounts to real code approve transactions with approveHash
    instead of an ECDSA INFORMATIONAL PQ-19 (confirmed), moved from the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

This address is a Safe 1.3.0 wallet with six owners and a threshold of three; it holds no ETH and has run 53 transactions. An owner whose account takes real code loses its off-chain ECDSA signature but still approves on chain with approveHash; an EIP-7702 delegation keeps working.

## Evidence

- [Safe 1.3.0 singleton](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) behind this proxy has approveHash, an owner's on-chain approval.

## Reviewer notes

### Mechanism

The proxy (Proxy.sol) delegates every call to the masterCopy in storage slot 0, the Safe 1.3.0 singleton 0xd9db...9552. The Safe counts an owner's ECDSA signature by recovering it, and also counts an owner's approval made on chain with approveHash. Five owners have no code; one, 0x3d1d...3490, is already a contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a lock: approveHash lets every owner approve without an off-chain signature, so the threshold stays reachable once all owners have real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
