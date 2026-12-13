---
id: forwarder-a530f850-signed-shortcut-lost
format: 2
title: Signers whose accounts take real code lose relayed calls through this forwarder
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the target can still be called directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa530f85085c6fe2f866e7fdb716849714a89f4cd'
  name: Forwarder
  code: verified
  code_url: https://etherscan.io/address/0xa530f85085c6fe2f866e7fdb716849714a89f4cd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Send calls straight to the target contract, not through this forwarder, before moving a signing account
  to real code.
evidence_level: executed
checks:
- id: recover
  source: '0xa530f85085c6fe2f866e7fdb716849714a89f4cd'
  file: contracts/forwarder/Forwarder.sol
  line: 136
  has: require(digest.recover(sig) == req.from, "signature mismatch");
  says: the recovered signer must equal the request's sender; no other path for accounts with code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xa530f85085c6fe2f866e7fdb716849714a89f4cd'
  file: contracts/forwarder/Forwarder.sol
  line: 63
  has: '(success,ret) = req.to.call{gas : req.gas, value : req.value}(abi.encodePacked(req.data, req.from));'
  says: after the check, the forwarder calls the target with the sender appended
  for:
  - what
- id: domain
  call: '0xa530f85085c6fe2f866e7fdb716849714a89f4cd'
  fn: domains(bytes32)(bool)
  args:
  - '0x636c8d5cc60b1b87713357a2cab5a99419318b318015738880e557e4a6f16d7f'
  is: true
  says: the domain separator used by recent relayed calls is registered
  for:
  - what
- id: typehash
  call: '0xa530f85085c6fe2f866e7fdb716849714a89f4cd'
  fn: typeHashes(bytes32)(bool)
  args:
  - '0xdd8f4b70b0f4393e889bd39128a30628a78b61816a9eb8199759e7a349657e48'
  is: true
  says: the request type used by recent relayed calls is registered
  for:
  - what
- id: tx
  tx: '0x46afef2f8f0650cb8d5970ec7480ec530a62c0eb2e99f5432d829d77715a7d9a'
  to: '0xa530f85085c6fe2f866e7fdb716849714a89f4cd'
  ok: true
  says: a recent relayed call through this forwarder succeeded
  for:
  - evidence-2
  - what
- id: replay-ok
  replay: '0x46afef2f8f0650cb8d5970ec7480ec530a62c0eb2e99f5432d829d77715a7d9a'
  run: eip8151
  ok: true
  says: under EIP-8151 alone the relayed call still succeeds
  for:
  - evidence-2
- id: replay-code
  replay: '0x46afef2f8f0650cb8d5970ec7480ec530a62c0eb2e99f5432d829d77715a7d9a'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer the relayed call reverts
  for:
  - evidence-2
  - justification
  - what
- id: replay-deleg
  replay: '0x46afef2f8f0650cb8d5970ec7480ec530a62c0eb2e99f5432d829d77715a7d9a'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer the relayed call succeeds
  for:
  - what
- id: trusted
  call: '0xfc347c996bd66c1d92e2045c80b413ef3fc84a90'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xa530f85085c6fe2f866e7fdb716849714a89f4cd'
  is: true
  says: the target token trusts this forwarder
  for:
  - evidence-3
- id: direct-ok
  call: '0xfc347c996bd66c1d92e2045c80b413ef3fc84a90'
  data: '0xc69c09cf0000000000000000000000000170f70fb30e4e41f5f0f895b5b7f15e3033569c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x92876a78d8c114fb48444dc8319972fdfff0a8ee'
  is: 0x
  says: the signer's own direct setAddressFrozen call to the token succeeds
  for:
  - action
  - evidence-3
  - justification
- id: direct-role
  call: '0xfc347c996bd66c1d92e2045c80b413ef3fc84a90'
  data: '0xc69c09cf0000000000000000000000000170f70fb30e4e41f5f0f895b5b7f15e3033569c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0xe2517d3f0000000000000000000000000000000000000000000000000000000000000001973ef39d76cc2c6090feab1c030bec6ab5db557f64df047a4c4f9b5953cf1df3'
  says: the same call from another address reverts on the role check, so the direct success is the signer's role
  for:
  - action
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-a530f850, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; forwarder relays only when ECDSA recovers the request sender (line
    136), no 1271; live, no owner or pause; executed replays; the target token''s direct call stays open. Refuter
    agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySig requires recovery == request sender, no 1271; replays (dossier) fail only with code at signer; target accepts the direct call"
  claims: "7ec2998254bead6714623c75c49703fcf6d976ed2be2241247660193db6f619b"
related: []
---

## What happens

This forwarder relays a call to a target contract when the request's sender signed it with ECDSA, and asks no account with code another way. A sender whose account takes real code loses this path; an EIP-7702 delegation keeps working. The signed path is open and in recent use.

## Evidence

- [_verifySig](https://etherscan.io/address/0xa530f85085c6fe2f866e7fdb716849714a89f4cd#code) requires the recovered signer to equal the request's sender, with no other check for accounts with code.
- A [relayed call](https://etherscan.io/tx/0x46afef2f8f0650cb8d5970ec7480ec530a62c0eb2e99f5432d829d77715a7d9a) succeeds under the change but reverts when the signer's account has real code.
- The [target token](https://etherscan.io/address/0xfc347c996bd66c1d92e2045c80b413ef3fc84a90) trusts this forwarder and accepts the same call sent directly by that signer.

## Reviewer notes

### Mechanism

execute (lines 48-69) checks the sender's nonce, then _verifySig (lines 121-137): the domain separator and request type must be registered (anyone can register either, lines 80-107), and the EIP-712 digest must recover to req.from (line 136). It then calls req.to with req.from appended (line 63), the ERC-2771 convention. No owner, pause or admin exists in the source; the domain and type hash used by the November 2026 relayed call are registered at the block, so the path is live. Under EIP-8151 a sender whose account has real code recovers nothing and the request reverts with signature mismatch; the replay with code at the signer reverts, with a delegation it succeeds. The recipient in that transaction, the Zand AED token, names this forwarder as trusted, and the same setAddressFrozen call made directly by the signer succeeds at the block while another caller reverts with an access-control error, so the act stays open by a direct call there.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for senders with code: _verifySig compares the recovered address only (line 136).
- Ruled out: a failure under EIP-8151 alone: the replay with no code at the signer succeeds (86,412 gas, limit 200,000).
- Ruled out: other signature checks in the replayed transaction: it calls only this forwarder, which calls the token's setAddressFrozen; the token checks the role of the appended sender, not a signature.
- Ruled out: an unused implementation: the address is called directly (22 transactions in 90 days) and is not a proxy; no copies are listed.
- Ruled out: the leftover-ETH transfer to req.from with 2,300 gas (line 66): it is reached only after a valid signature, and the forwarder holds no ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
