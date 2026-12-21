---
id: contract-cdc47712-signed-shortcut-lost
format: 2
title: Forwarder stops relaying calls for signers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; direct calls to the NFT contract stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcdc47712e7f968401beabc02fb8758a7a020167f'
  code: bytecode
  code_url: https://etherscan.io/address/0xcdc47712e7f968401beabc02fb8758a7a020167f#code
  proxy_of: '0x5103fd5e57765b56e71ddcd4958bf5eca7071e12'
  copies: 6
  family: f831d475375aec3facbcb1b7a2987bcb
  upgradeable: 'yes'
  admin: '0xcfd67461390a9a993f70f05ca45e74a1c461b694'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Tell users to call the NFT contract directly, not through this forwarder, once their accounts take real
  code.
evidence_level: executed
checks:
- id: fwd-msg
  bytecode: '0x5103fd5e57765b56e71ddcd4958bf5eca7071e12'
  has: 4d696e696d616c466f727761726465723a207369676e617475726520646f6573
  says: 'the forwarder''s code holds the revert text ''MinimalForwarder: signature does…'' of its signature check'
  for:
  - evidence-1
  - what
- id: sel-execute
  selector: '0x5103fd5e57765b56e71ddcd4958bf5eca7071e12'
  fn: execute((address,address,uint256,uint256,uint256,bytes),bytes)
  says: the forwarder's code dispatches MinimalForwarder's execute
  for:
  - evidence-1
  - what
- id: sel-verify
  selector: '0x5103fd5e57765b56e71ddcd4958bf5eca7071e12'
  fn: verify((address,address,uint256,uint256,uint256,bytes),bytes)
  says: the forwarder's code dispatches MinimalForwarder's verify
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x5103fd5e57765b56e71ddcd4958bf5eca7071e12'
  has: 1626ba7e
  absent: true
  says: the forwarder's code never names the ERC-1271 selector, so a signer with code is not asked
  for:
  - notes
- id: trusted
  call: '0xac0c2c35979b88b67f9c7c645029de78209a5b1a'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xcdc47712e7f968401beabc02fb8758a7a020167f'
  is: true
  says: the Protolith NFT contract trusts this forwarder
  for:
  - what
- id: direct-transfer
  call: '0xac0c2c35979b88b67f9c7c645029de78209a5b1a'
  data: '0x23b872dd000000000000000000000000f0ef623793d11ebf017504982caa1508ede37a2c0000000000000000000000005657d603fa5eb93d19deb1eb8e84e0b86e80237e0000000000000000000000000000000000000000000000000000000000000004'
  from: '0xf0ef623793d11ebf017504982caa1508ede37a2c'
  is: 0x
  says: the owner of token 4, a signer of relayed requests, can transfer it by calling the NFT contract directly
  for:
  - action
  - justification
  - what
- id: direct-role
  call: '0xac0c2c35979b88b67f9c7c645029de78209a5b1a'
  data: '0xaf6d615d00000000000000000000000000000000000000000000000000000000000f423f000000000000000000000000db355031138bd4185039967d4fe9ae944f24ba1b000000000000000000000000000000000000000000000000000000000000012c'
  from: '0x0ad54b68502cf1d86aff72a1ea26d43e2ce9e11b'
  is: 0x
  says: the signer that relayed af6d615d can call it directly on the NFT contract
  for:
  - action
  - justification
  - what
- id: tx-ok
  tx: '0x77b9f8fe1639514f1d13532356d834269208b396d8f9b663a345bb6397a7eeac'
  to: '0xcdc47712e7f968401beabc02fb8758a7a020167f'
  ok: true
  says: a relayer sent a signed request through this forwarder and it succeeded
  for:
  - evidence-2
- id: tx-recent
  tx: '0x5aae674ef2d07e6425babeaf4ceb8802bc66d6d148be52bde5aaa9d986fed534'
  to: '0xcdc47712e7f968401beabc02fb8758a7a020167f'
  ok: true
  says: the forwarder relayed a request at block 26,396,106
  for:
  - notes
- id: replay-code
  replay: '0x77b9f8fe1639514f1d13532356d834269208b396d8f9b663a345bb6397a7eeac'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer the relayed transfer reverts under EIP-8151
  for:
  - evidence-2
  - justification
  - what
- id: replay-deleg
  replay: '0x77b9f8fe1639514f1d13532356d834269208b396d8f9b663a345bb6397a7eeac'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer it still succeeds
  for:
  - evidence-2
  - what
- id: replay-8151
  replay: '0x77b9f8fe1639514f1d13532356d834269208b396d8f9b663a345bb6397a7eeac'
  run: eip8151
  ok: true
  says: under EIP-8151 with nobody migrating it succeeds
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cdc47712, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PQ-21 to PQ-19 INFORMATIONAL: MinimalForwarder trusted by Protolith NFT; a migrated signer loses
    the relayed path, direct calls to the NFT still work; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Forwarder stops relaying calls for signers whose accounts take real code: all 9 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers"
  claims: "19aed329dfb08972765150846b8c59fdf9e3b3fc9bae5ca5c5214311b63256a0"
related: []
---

## What happens

This forwarder relays a call when the account named in the request signed it with ECDSA; the Protolith NFT contract trusts it. An account with real code can no longer use it; an EIP-7702 delegation keeps working, and the NFT contract still takes direct calls.

## Evidence

- The [code](https://etherscan.io/address/0xcdc47712e7f968401beabc02fb8758a7a020167f#code) behind this proxy is a minimal forwarder whose execute checks the request's ECDSA signature against its sender.
- A [relayed NFT transfer](https://etherscan.io/tx/0x77b9f8fe1639514f1d13532356d834269208b396d8f9b663a345bb6397a7eeac) reverts when replayed with real code at its signer and passes with an EIP-7702 delegation.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code 0x5103…7e12, an initializable OpenZeppelin MinimalForwarder: execute((from,to,value,gas,nonce,data),signature) (0x47153f82) and verify (0xbf5d3bdb) recover the EIP-712 request hash with ECDSA, require the signer to equal req.from and the nonce to match getNonce(from), then call req.to with req.data and from appended (ERC-2771). The bytecode carries the revert text 'MinimalForwarder: signature does not match request' and the ECDSA library's errors. No ERC-1271 path: the selector 0x1626ba7e is absent. The Protolith NFT proxy 0xac0c…5b1a answers isTrustedForwarder(this address) true. Real requests relayed transferFrom of Protolith NFTs and af6d615d, a role-gated function of the NFT contract. Both stay open by direct call: transferFrom from the token's owner and af6d615d from the role holder succeed as eth_call at the block without the forwarder. So a signer whose account takes real code loses only the relayed path; nothing is locked and nothing breaks with nobody migrating (the eip8151 run of the replay passes).

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: entry or registration only by own signature (the row's old root issue): the forwarder registers nothing; it relays calls that the NFT contract also accepts directly (direct-transfer, direct-role).
- Ruled out: ERC-1271 path for signers with code: the selector 0x1626ba7e is absent from the forwarder's code (no-1271).
- Ruled out: breaks by itself: the replay's eip8151 run, with no code at the signer, succeeds (replay-8151); no fixed gas amount was found by the scanner (ec_gas_const null).
- Ruled out: an unused implementation: this proxy itself relayed real transactions in the 90 days to the block (tx-ok, tx-recent); the 5 other addresses with the same code are separate rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
