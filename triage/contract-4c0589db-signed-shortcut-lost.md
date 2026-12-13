---
id: contract-4c0589db-signed-shortcut-lost
format: 2
title: Signed approvals and claims stop for a signer whose account takes code
status: candidate
severity: INFORMATIONAL
justification: A signed claim or approval stops for a signer whose code cannot answer ERC-1271; direct calls do the same acts.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x4c0589dbc22862babb25eb72d11bba49d84aabe8"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xcebb4e0d289462e848cfef6233e3233b252f66e2#code
  proxy_of: "0xcebb4e0d289462e848cfef6233e3233b252f66e2"
  copies: 1
  family: "0x00712ef36f87e579cb0679e200ceebbb7d9681e2e0a572bf0ed6090eb8804964"
  upgradeable: "yes"
  admin: "0xc945516fde9a832d0a56ac35a2d4726e5916e082"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Approve and transfer by direct call once the signer's account takes real code.
evidence_level: bytecode
checks:
- id: sel-claim
  selector: "0xcebb4e0d289462e848cfef6233e3233b252f66e2"
  fn: claimWithSig(address,address,uint256,uint256,uint256,uint256,bytes)
  says: the code dispatches claimWithSig, the signed claim
  for: [what, evidence-1]
- id: sel-approve
  selector: "0xcebb4e0d289462e848cfef6233e3233b252f66e2"
  fn: approveWithSig(address,address,uint256,uint256,uint256,bytes,bytes,bytes1)
  says: the code dispatches approveWithSig, the signed approval
  for: [what, evidence-1]
- id: selector
  bytecode: "0xcebb4e0d289462e848cfef6233e3233b252f66e2"
  has: "a7fc7a07"
  says: the code dispatches addController, the setter of the stored controller keys
  for: [notes]
- id: controller-not-signer
  call: "0x4c0589dbc22862babb25eb72d11bba49d84aabe8"
  fn: controllers(address)(bool)
  args: ["0x20c36de6c2db568a2a96dfeffc14a59d4963224c"]
  is: false
  says: the signer of the passing claim in claim-approved-signs is no controller
  for: [notes]
- id: owner-of-sample
  storage: "0x4c0589dbc22862babb25eb72d11bba49d84aabe8"
  slot: "0xd4ec73e8fcc6c113da2a17aed2a1a9f5f508e76e1f87c5f977eddc5736742275"
  is: "0x000000000000000000000000672b71dfdc51f6b0ae68286dc8cc159e55305111"
  says: the sample token's owner slot holds the address the checks use as owner
  for: [notes]
- id: claim-approved-signs
  call: '0x4c0589dbc22862babb25eb72d11bba49d84aabe8'
  fn: claimWithSig(address,address,uint256,uint256,uint256,uint256,bytes)()
  args:
  - '0x672b71dfdc51f6b0ae68286dc8cc159e55305111'
  - '0x20c36de6c2db568a2a96dfeffc14a59d4963224c'
  - '60845250158095486809591984530202249817328899031573637236787569863452140187381'
  - 0
  - 0
  - 4000000000
  - '0x70d0e3a1ed7d4d16062ade1c86131feb8479b7f30a009bcb45caa20656013d1e39e5bd1d94a3882a83664eaa05ccd08b6176a85ad4c3de0a22420272252592d01b'
  says: a claim runs when the token approved operator signs it; the name policy is stubbed
  for:
  - what
  - notes
  override:
    '0x4c0589dbc22862babb25eb72d11bba49d84aabe8':
      stateDiff:
        '0xca8d8e5c06f053067e9a387fafc52d833cb44ed3193918dd0765cd6d2ddf5a6e': '0x00000000000000000000000020c36de6c2db568a2a96dfeffc14a59d4963224c'
    '0x5147b65f547b766dbaf520127e8f59834475021e':
      code: '0x00'
  is: []
- id: claim-not-approved
  call: '0x4c0589dbc22862babb25eb72d11bba49d84aabe8'
  fn: claimWithSig(address,address,uint256,uint256,uint256,uint256,bytes)()
  args:
  - '0x672b71dfdc51f6b0ae68286dc8cc159e55305111'
  - '0x20c36de6c2db568a2a96dfeffc14a59d4963224c'
  - '60845250158095486809591984530202249817328899031573637236787569863452140187381'
  - 0
  - 0
  - 4000000000
  - '0x70d0e3a1ed7d4d16062ade1c86131feb8479b7f30a009bcb45caa20656013d1e39e5bd1d94a3882a83664eaa05ccd08b6176a85ad4c3de0a22420272252592d01b'
  says: the same signed claim reverts when that signer is not the token approved operator
  for:
  - notes
  override:
    '0x5147b65f547b766dbaf520127e8f59834475021e':
      code: '0x00'
  reverts_with: '0xff43b88f'
- id: claim-owner-signs
  call: '0x4c0589dbc22862babb25eb72d11bba49d84aabe8'
  fn: claimWithSig(address,address,uint256,uint256,uint256,uint256,bytes)()
  args:
  - '0x9c6da7940cf4223856db89b10cf846bb27a2c827'
  - '0x20c36de6c2db568a2a96dfeffc14a59d4963224c'
  - '60845250158095486809591984530202249817328899031573637236787569863452140187381'
  - 0
  - 0
  - 4000000000
  - '0x0781cfa8593ca6eb6bb258e1f10e0098116287a607d12f4acdfa0a6a28a74e250a0c85757ff53c021c9f661e8f5a8a0b26902e1f87431113e33d49a91740ca4c1b'
  says: 'a claim signed by the name owner reverts: the owner signature is not what it checks'
  for:
  - what
  - notes
  override:
    '0x4c0589dbc22862babb25eb72d11bba49d84aabe8':
      stateDiff:
        '0xca8d8e5c06f053067e9a387fafc52d833cb44ed3193918dd0765cd6d2ddf5a6e': '0x00000000000000000000000020c36de6c2db568a2a96dfeffc14a59d4963224c'
        '0xd4ec73e8fcc6c113da2a17aed2a1a9f5f508e76e1f87c5f977eddc5736742275': '0x0000000000000000000000009c6da7940cf4223856db89b10cf846bb27a2c827'
    '0x5147b65f547b766dbaf520127e8f59834475021e':
      code: '0x00'
  reverts_with: '0x8baa579f'
- id: claim-erc1271
  call: '0x4c0589dbc22862babb25eb72d11bba49d84aabe8'
  fn: claimWithSig(address,address,uint256,uint256,uint256,uint256,bytes)()
  args:
  - '0x672b71dfdc51f6b0ae68286dc8cc159e55305111'
  - '0x20c36de6c2db568a2a96dfeffc14a59d4963224c'
  - '60845250158095486809591984530202249817328899031573637236787569863452140187381'
  - 0
  - 0
  - 4000000000
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  says: a signer with code that answers ERC-1271 passes with a junk signature
  for:
  - what
  - notes
  override:
    '0x4c0589dbc22862babb25eb72d11bba49d84aabe8':
      stateDiff:
        '0xca8d8e5c06f053067e9a387fafc52d833cb44ed3193918dd0765cd6d2ddf5a6e': '0x00000000000000000000000020c36de6c2db568a2a96dfeffc14a59d4963224c'
    '0x5147b65f547b766dbaf520127e8f59834475021e':
      code: '0x00'
    '0x20c36de6c2db568a2a96dfeffc14a59d4963224c':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: []
- id: approve-owner-signs
  call: '0x4c0589dbc22862babb25eb72d11bba49d84aabe8'
  fn: approveWithSig(address,address,uint256,uint256,uint256,bytes,bytes,bytes1)()
  args:
  - '0x20c36de6c2db568a2a96dfeffc14a59d4963224c'
  - '0x672b71dfdc51f6b0ae68286dc8cc159e55305111'
  - '60845250158095486809591984530202249817328899031573637236787569863452140187381'
  - 0
  - 4000000000
  - '0x130994bafa93348f86ed20f2d4baab45472c62c0ba3849f6bf5a87c0c840cf5c19f4275d100661d9855a5563cbb3081c568d561f9e80698ca90333e18c1f396c1c'
  - 0x
  - '0x00'
  says: an approval runs when the name owner signs it
  for:
  - what
  - notes
  override:
    '0x4c0589dbc22862babb25eb72d11bba49d84aabe8':
      stateDiff:
        '0xd4ec73e8fcc6c113da2a17aed2a1a9f5f508e76e1f87c5f977eddc5736742275': '0x00000000000000000000000020c36de6c2db568a2a96dfeffc14a59d4963224c'
  is: []
- id: approve-not-owner
  call: '0x4c0589dbc22862babb25eb72d11bba49d84aabe8'
  fn: approveWithSig(address,address,uint256,uint256,uint256,bytes,bytes,bytes1)()
  args:
  - '0x20c36de6c2db568a2a96dfeffc14a59d4963224c'
  - '0x672b71dfdc51f6b0ae68286dc8cc159e55305111'
  - '60845250158095486809591984530202249817328899031573637236787569863452140187381'
  - 0
  - 4000000000
  - '0x130994bafa93348f86ed20f2d4baab45472c62c0ba3849f6bf5a87c0c840cf5c19f4275d100661d9855a5563cbb3081c568d561f9e80698ca90333e18c1f396c1c'
  - 0x
  - '0x00'
  says: the same signed approval reverts when the signer is not the name owner
  for:
  - notes
  reverts_with: '0x42f058b4'
- id: approve-other-key
  call: '0x4c0589dbc22862babb25eb72d11bba49d84aabe8'
  fn: approveWithSig(address,address,uint256,uint256,uint256,bytes,bytes,bytes1)()
  args:
  - '0x20c36de6c2db568a2a96dfeffc14a59d4963224c'
  - '0x672b71dfdc51f6b0ae68286dc8cc159e55305111'
  - '60845250158095486809591984530202249817328899031573637236787569863452140187381'
  - 0
  - 4000000000
  - '0x3a86fe07c898e5079f1333aacefde6a7aa7bca014af97b9cd251289fb91062ef364b10f52d668876a187042947e8966da217cae6ca87322b2225c6a84a118f891c'
  - 0x
  - '0x00'
  says: an approval signed by another key reverts
  for:
  - notes
  override:
    '0x4c0589dbc22862babb25eb72d11bba49d84aabe8':
      stateDiff:
        '0xd4ec73e8fcc6c113da2a17aed2a1a9f5f508e76e1f87c5f977eddc5736742275': '0x00000000000000000000000020c36de6c2db568a2a96dfeffc14a59d4963224c'
  reverts_with: '0x8baa579f'
- id: direct-approve
  call: '0x4c0589dbc22862babb25eb72d11bba49d84aabe8'
  fn: approve(address,uint256)()
  args:
  - '0x20c36de6c2db568a2a96dfeffc14a59d4963224c'
  - '60845250158095486809591984530202249817328899031573637236787569863452140187381'
  says: the name owner approves directly, with no signature
  for:
  - evidence-2
  - justification
  - action
  from: '0x672b71dfdc51f6b0ae68286dc8cc159e55305111'
  is: 0x
- id: direct-transfer
  call: '0x4c0589dbc22862babb25eb72d11bba49d84aabe8'
  fn: transferFrom(address,address,uint256)()
  args:
  - '0x672b71dfdc51f6b0ae68286dc8cc159e55305111'
  - '0x20c36de6c2db568a2a96dfeffc14a59d4963224c'
  - '60845250158095486809591984530202249817328899031573637236787569863452140187381'
  says: the approved operator transfers directly, with no signature
  for:
  - evidence-2
  - justification
  - action
  from: '0x20c36de6c2db568a2a96dfeffc14a59d4963224c'
  override:
    '0x4c0589dbc22862babb25eb72d11bba49d84aabe8':
      stateDiff:
        '0xca8d8e5c06f053067e9a387fafc52d833cb44ed3193918dd0765cd6d2ddf5a6e': '0x00000000000000000000000020c36de6c2db568a2a96dfeffc14a59d4963224c'
    '0x5147b65f547b766dbaf520127e8f59834475021e':
      code: '0x00'
  is: []
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-17
reviews: []
related: []
---

## What happens

A signed claim is accepted for the token's approved operator and a signed approval for its owner, by recovery or, for an account with code, by ERC-1271. Direct approve and transferFrom do the same acts. The runs stub the contract at 0x5147…021e, so the live path is not shown.

## Evidence

- The [bytecode](https://etherscan.io/address/0xcebb4e0d289462e848cfef6233e3233b252f66e2#code) dispatches claimWithSig and approveWithSig, the signed claim and the signed approval.
- The same [bytecode](https://etherscan.io/address/0xcebb4e0d289462e848cfef6233e3233b252f66e2#code) dispatches the direct approve and transferFrom calls for the same two acts.

## Reviewer notes

### Mechanism

Bytecode only; every read is a run on a local fork at the block, written as a check. claim-approved-signs: a claim signed by the token's approved operator passes; claim-owner-signs: one signed by the owner is refused. approve-owner-signs: an approval signed by the owner passes; approve-other-key: another key's is refused. claim-erc1271: a signer whose code answers ERC-1271 passes with a junk signature. direct-approve and direct-transfer do the same acts without a signature. Every passing run replaces the code of 0x5147b65f547b766dbaf520127e8f59834475021e with a stub (override), so they show the paths and not that they pass against its real code at the block.

### Checks

- Header facts: the family counts 1 address.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read the typehash getters and the controller setter at the block; the compare target is the controllers mapping entry for the voucher's account. parithosh:01a25b36-9d47 (Zhipu (GLM)). (superseded 2026-12-11: not a controller)
- 2026-12-11: second reading (#1386): runtime read from the node at the block and matched; compare target and guard traced in the disassembly; question narrowed.
- 2026-12-11: rebased on #1563's reading.
- 2026-12-11: #1841: traced both signed paths on a local fork at the block: claim signed by the approved operator, approval by the owner, neither by a controller. Pattern PQ-17 -> PQ-19 (patterns.md step 3: direct approve and transferFrom do the same acts); severity stays INFORMATIONAL. Question answered.

### Questions

- Do the signed claim and approval and the direct transfer and approve pass against the real code at 0x5147b65f547b766dbaf520127e8f59834475021e, which every passing run here stubs? Until a run passes unstubbed, the path is not shown live.
