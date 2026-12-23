---
id: contract-d5670996-rotate-signer-before-migrating
format: 2
title: Dormant ENS subname issuer key stops subname claims if it migrates
status: candidate
severity: INFORMATIONAL
justification: The registrar is dormant but reopenable by its live owner; the stored issuer key still gates a working
  claim path.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd5670996cf18be7e6642ba27c1581eba4afc1675'
  code: bytecode
  code_url: https://etherscan.io/address/0xd5670996cf18be7e6642ba27c1581eba4afc1675#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9f666db2239ea5b2b9645246cf5f4f910a5f5cf0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Before pointing onlyt.eth back at this registrar, rotate the stored issuer key if its account will take
  code, or set a fresh issuer.
checks:
- id: claim-closed
  call: '0xd5670996cf18be7e6642ba27c1581eba4afc1675'
  data: '0xfbc76e340000000000000000000000000000000000000000000000000000000000000b2800000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000028f4a9a2e747ec2cb1b4e235a55dff5be2ef48d6000000000000000000000000000000000000000000000000000000006aded52b000000000000000000000000000000000000000000000000000000006aded5a300000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000005307873746b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002490b2ca05803756747fd6b34eba3ca6d147bf401aad373957f313990a55da29bfdff54c570000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000413bd25c64931854a9b84ab6f7128ce04857eb2d613201f8eab0fd46c264647d4e452115224d3bffe18f961e7b99801e939407ea77fda7bfeb9ce4b8a517839a081b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Parent not delegated
  says: a claim call with a real claim's calldata reverts at the parent gate at the pinned block
  for:
  - what
- id: parent-owner
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: owner(bytes32)(address)
  args:
  - '0xa027648825deacbbc2d15fbbd9ca14da65f33ee495340be98360af4518220dc0'
  is: '0x7a542a5b0244d74aa57ba289bc46d7a0f52c0abf'
  says: the parent name is delegated to the newer deployment in the ENS registry, not to this contract
  for:
  - justification
  - what
- id: parent-owner-before
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: owner(bytes32)(address)
  args:
  - '0xa027648825deacbbc2d15fbbd9ca14da65f33ee495340be98360af4518220dc0'
  is: '0xd5670996cf18be7e6642ba27c1581eba4afc1675'
  at: 26274436
  says: when the October claims ran, the parent name was still delegated to this contract
  for:
  - notes
- id: reclaim
  tx: '0xc78145c2bdd14943ee8c8466f4ed24fafb9405dcfe7d45093d55046da5c085b7'
  to: '0x57f1887a8bf19b14fc0df6fd9b2acc9af147ea85'
  ok: true
  says: the base registrar call that pointed onlyt.eth at the newer deployment
  for:
  - justification
  - what
- id: name-onlyt
  call: '0xd5670996cf18be7e6642ba27c1581eba4afc1675'
  fn: name(bytes32)(string)
  args:
  - '0xd9cbefb25a95d401c95065a9af61682c47a5dddc5024e0a7db16cfccade3e476'
  is: 0xstk.onlyt.eth
  says: a subnode this contract issued resolves to a name under onlyt.eth
  for:
  - notes
- id: attest
  call: '0xd5670996cf18be7e6642ba27c1581eba4afc1675'
  data: '0xfbc76e340000000000000000000000000000000000000000000000000000000000000a2200000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000009f666db2239ea5b2b9645246cf5f4f910a5f5cf0000000000000000000000000000000000000000000000000000000006addd4db000000000000000000000000000000000000000000000000000000006addd5530000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000874756b6b696e6861000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002490b2ca0569e37db78a86a0c982181de9442a679fb55ec2ececffd8d6c02e9dcbb0b658f2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041366f26d7e13c502d5caba22b77410c6dee1716a67b56916ce396c6c8873650063f9d35e12c77eb28454a95805c6b520c9a5d87222a9c6ee38318bdb41f2a67731b00000000000000000000000000000000000000000000000000000000000000'
  at: 26268990
  is: '0x401bdf87e370dedf9887deade65365c4deb9eabe2ac38f06fe45ab2771076a4c'
  says: the same claim succeeds against the earlier state, with the stored issuer matching the signature
  for:
  - evidence-1
  - what
- id: attest-other
  call: '0xd5670996cf18be7e6642ba27c1581eba4afc1675'
  data: '0xfbc76e340000000000000000000000000000000000000000000000000000000000000a2200000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000009f666db2239ea5b2b9645246cf5f4f910a5f5cf0000000000000000000000000000000000000000000000000000000006addd4db000000000000000000000000000000000000000000000000000000006addd5530000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000874756b6b696e6861000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002490b2ca0569e37db78a86a0c982181de9442a679fb55ec2ececffd8d6c02e9dcbb0b658f2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041366f26d7e13c502d5caba22b77410c6dee1716a67b56916ce396c6c8873650063f9d35e12c77eb28454a95805c6b520c9a5d87222a9c6ee38318bdb41f2a67731b00000000000000000000000000000000000000000000000000000000000000'
  at: 26268990
  override:
    '0xd5670996cf18be7e6642ba27c1581eba4afc1675':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: Invalid attestation
  says: with any other address in the issuer slot, the same claim reverts at the signature check
  for:
  - notes
- id: claim-ok-1
  tx: '0x8dd88dc85ae4871ffbbbb6b67367a9e2644ff22e3547ca89e994ff2c4864651e'
  to: '0xd5670996cf18be7e6642ba27c1581eba4afc1675'
  ok: true
  says: a successful claim through this contract while the path was live
  for:
  - notes
- id: claim-ok-2
  tx: '0x8b0e7df7ff1c93de2f30d6331ceefe57d1ca84c4cc4f88c3419afe1570819457'
  to: '0xd5670996cf18be7e6642ba27c1581eba4afc1675'
  ok: true
  says: a second successful claim through this contract while the path was live
  for:
  - notes
- id: setissuer-gate
  call: '0xd5670996cf18be7e6642ba27c1581eba4afc1675'
  data: '0x55cc4e57000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a caller that is not the owner cannot replace the issuer key
  for:
  - notes
- id: setissuer-owner
  call: '0xd5670996cf18be7e6642ba27c1581eba4afc1675'
  data: '0x55cc4e57000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x9f666db2239ea5b2b9645246cf5f4f910a5f5cf0'
  is: 0x
  says: the owner can replace the issuer key
  for:
  - action
- id: new-issuer
  call: '0x7a542a5b0244d74aa57ba289bc46d7a0f52c0abf'
  fn: issuer()(address)
  is: '0xf6ef9b6fefec334c34b9884e9d8185b8e51aaf2c'
  says: the newer deployment stores the same issuer key
  for:
  - notes
- id: new-owner
  call: '0x7a542a5b0244d74aa57ba289bc46d7a0f52c0abf'
  fn: owner()(address)
  is: '0x9f666db2239ea5b2b9645246cf5f4f910a5f5cf0'
  says: the newer deployment has the same owner as this contract
  for:
  - notes
- id: new-parent
  call: '0x7a542a5b0244d74aa57ba289bc46d7a0f52c0abf'
  fn: parent()(bytes32)
  is: '0xa027648825deacbbc2d15fbbd9ca14da65f33ee495340be98360af4518220dc0'
  says: the newer deployment serves the same parent name
  for:
  - notes
- id: new-code
  code: '0x7a542a5b0244d74aa57ba289bc46d7a0f52c0abf'
  is: contract
  bytes: 11261
  says: the newer deployment is a separate contract of 11,261 bytes
  for:
  - notes
- id: issuer-eoa
  code: '0xf6ef9b6fefec334c34b9884e9d8185b8e51aaf2c'
  is: empty
  says: the issuer key is still an account without code
  for:
  - action
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d5670996, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the claim path is not closed for good, only dormant - the onlyt.eth registration is
    owned by 0x9f666db..., this contract''s own owner, and one reclaim call from it (simulated, succeeds at block
    26,438,999) points the name back, after which the same claim calldata passes the parent gate (it reverts ''Expired
    proof'', its October timestamps).; disproof: under the registry''s rules a dormant contract that a live owner
    could restart stays a notice that states the dormancy; the row should stay  (the card was edited after this
    answer)'
- who: reader-88, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ENS subname registrar for onlyt.eth (verified source), corrected from the author''s removal to
    a dormant PQ-17 notice while settling: the first refuter disagreed on the reopened ground — the registration
    owner (this contract''s own owner, live, nonce 28) re-delegated onlyt.eth to a newer deployment of the same
    issuer code via one base-registrar reclaim at block 26,275,222, and can reclaim it back (simulated success),
    after which the same claim calldata passes the parent gate (it reverts Expired proof only because of its October
    timestamps); by the registry rule a dormant contract a live owner could restart stays a notice stating the dormancy.
    The claim path recovers an EIP-712 attestation with plain ecrecover and requires the recovered address to equal
    the stored issuer (setIssuer, owner-only; the issuer is a codeless EOA with no transactions) — its holder must
    rotate before that account takes real code. The study traces show two real recoveries by this address before
    the move; 0 ETH. Reader corrections: verdict to finding (INFORMATIONAL, liveness), the refuter''s reclaim-simulation
    check carried into the draft, the wrong-code and duplicates questions resolved (the newer deployment is the
    same key and owner; if the name moves back, re-read). First refuter''s answer kept as refute-before-edit.json;
    the re-check accepted the corrected card.'
- who: "reader-88"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold at the block: issuer() is 0xf6ef9b6f..., code calls the ecrecover precompile with no ERC-1271 selectors, and my replay with the registry re-pointed back reverts only 'Expired proof'."
  claims: "6738624568e90e93ee862062a60c7ea1e334d892bdaf1d27a76a89b0a21b7d28"
related: []
---

## What happens

This ENS subname registrar issues subnames under onlyt.eth on a signature from its stored issuer key. The name moved to a newer deployment, so claims here revert early; the owner can point it back with one reclaim. Whoever holds the issuer key must rotate it before that account takes code.

## Evidence

- The [registrar](https://etherscan.io/address/0xd5670996cf18be7e6642ba27c1581eba4afc1675#code) recovers the attestation with plain ecrecover and requires it to equal the stored issuer key.

## Reviewer notes

### Mechanism

claim() recovers an EIP-712 attestation with plain ecrecover and requires the recovered address to equal the stored issuer (setIssuer, owner-only; the issuer is an EOA with no code and no transactions), then registers the subname under the node the ENS registry delegates for onlyt.eth. At block 26,438,999 the registry delegates onlyt.eth to a newer deployment of the same issuer code (same key, same owner), so claims here revert Parent not delegated before the signature is read. The move was a reclaim from the registration owner (this contract own owner, live, nonce 28), and that owner can reclaim the name back (simulated success), after which the same claim calldata passes the parent gate (it reverts Expired proof only because of its October timestamps). The stored issuer key still sits here; whoever holds it must rotate before that account takes real code. The study traces show two real recoveries by this address before the move.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A removal: the path is dormant, not closed — the reopen needs no migration and no key change, only one reclaim from the live registration owner.
- Ruled out: A fixed-gas recovery and an ERC-1271 path: the precompile call forwards all gas; neither selector is in the code.

### Questions

- If onlyt.eth is never pointed back at this registrar, the notice stays dormant; whether the name will move back is not knowable from the chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
