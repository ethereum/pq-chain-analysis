---
id: contract-5a54fe52-rotate-signer-before-migrating
format: 2
title: LayerZero V1 oracle signers must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; both signers can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a54fe5234e811466d5366846283323c954310b2'
  project:
  code: bytecode
  code_url: https://etherscan.io/address/0x5a54fe5234e811466d5366846283323c954310b2#code
  proxy_of: '0x3eea8d627ab6983fffc7027ee623fd7699343fc1'
  copies: 1
  upgradeable: 'yes'
  admin: '0x967baf657ec4d4b1cb00b06f7cc6e8ba604e3ac8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a signer through a signed setSigner instruction in execute before that signer's account moves to
  real code.
evidence_level: bytecode
checks:
- id: tx-exec
  tx: '0x358d0d2e48f63d6923bd3c3dd6110b5acaa3e4499d67663ee5ce78d2cd4e1c62'
  to: '0x5a54fe5234e811466d5366846283323c954310b2'
  ok: true
  says: execute is in use shortly before the block
  for:
  - evidence-1
  - what
- id: exec-admin
  call: '0x5a54fe5234e811466d5366846283323c954310b2'
  data: '0x6c459a280000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Oracle: not admin'
  says: execute is refused to a non-admin
  for:
  - what
- id: sel-verify
  selector: '0x3eea8d627ab6983fffc7027ee623fd7699343fc1'
  fn: verifySignatures(bytes32,bytes)
  says: the code verifies signatures
  for:
  - what
- id: quorum
  call: '0x5a54fe5234e811466d5366846283323c954310b2'
  fn: quorum()(uint64)
  is: '2'
  says: two signatures are required
  for:
  - action
  - justification
  - what
- id: signers
  call: '0x5a54fe5234e811466d5366846283323c954310b2'
  fn: signerSize()(uint64)
  is: '2'
  says: the set has two signers
  for:
  - action
  - justification
  - what
- id: signer1-set
  storage: '0x5a54fe5234e811466d5366846283323c954310b2'
  slot: '0x1603f25ffe38c30c73563e3a13b6510dd421021a43da230aa1f98c17abd72c07'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x1a8ed0d3... is a signer (mapping at slot 0x72)
  for:
  - evidence-1
- id: signer2-set
  storage: '0x5a54fe5234e811466d5366846283323c954310b2'
  slot: '0x0cf73eea4b5b9a6773e48360db2573e6b325739f897f9f237bc5923f9e39c85f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x6ece61d2... is a signer (mapping at slot 0x72)
  for:
  - evidence-1
- id: signer1-eoa
  code: '0x1a8ed0d3ad42c9019cc141aace7e5fb6e576b917'
  is: empty
  says: signer 1 has no code
  for:
  - justification
- id: signer2-eoa
  code: '0x6ece61d29b90642941c41240da924690da145696'
  is: empty
  says: signer 2 has no code
  for:
  - justification
- id: setsigner-self
  call: '0x5a54fe5234e811466d5366846283323c954310b2'
  data: '0x31cb6105000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'MultiSigOracle: caller must be self'
  says: setSigner runs only when the oracle calls itself, i.e. through signed execute
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsigner-self-owner
  call: '0x5a54fe5234e811466d5366846283323c954310b2'
  data: '0x31cb6105000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x18606e2abaa0ba15cc1d0d3b55521bd2247e4d2e'
  reverts_with: 'MultiSigOracle: caller must be self'
  says: the owner cannot change signers directly either
  for:
  - what
- id: mode-flag
  storage: '0x5a54fe5234e811466d5366846283323c954310b2'
  slot: '0x71'
  is: '0x000000000000000000000000000000000000000000000000000100e000410044'
  says: 'byte 6 (multisig mode) is 1: the multisig path is on'
  for:
  - evidence-2
- id: owner
  call: '0x5a54fe5234e811466d5366846283323c954310b2'
  fn: owner()(address)
  is: '0x18606e2abaa0ba15cc1d0d3b55521bd2247e4d2e'
  says: the oracle owner
  for:
  - notes
- id: owner-eoa
  code: '0x18606e2abaa0ba15cc1d0d3b55521bd2247e4d2e'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-flips-mode
  call: '0x5a54fe5234e811466d5366846283323c954310b2'
  data: '0x1c3ca45b0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x18606e2abaa0ba15cc1d0d3b55521bd2247e4d2e'
  is: 0x
  says: the owner can clear multisig mode by a direct call
  for:
  - evidence-2
  - justification
  - what
- id: validator-submit-gate
  call: '0x5a54fe5234e811466d5366846283323c954310b2'
  data: '0x46f83b500000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Oracle: not validator'
  says: in legacy mode validators post hashes by msg.sender, with no signature
  for:
  - what
- id: no-1271
  bytecode: '0x3eea8d627ab6983fffc7027ee623fd7699343fc1'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5a54fe5234e811466d5366846283323c954310b2'
  is: '0'
  says: the proxy holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5a54fe52, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LayerZero V1 oracle signers must be replaced before moving to real code. This LayerZero V1 oracle
    posts block hashes when an admin calls execute with ECDSA signatures from both of its two signers. If either
    signer moves to real code, execute stops and signer changes, which need both signatures, stop too; the owner
    can still switch to validators posting by direct call. Replace a signer through a signed setSigner instruction
    in execute before that signer''s account moves to INFORMATIONAL PQ-17 (candidate), re-rated from the old unrated
    entry. Refuter agreed.'
related: []
---

## What happens

This LayerZero V1 oracle posts block hashes when an admin calls execute with ECDSA signatures from both of its two signers. If either signer moves to real code, execute stops and signer changes, which need both signatures, stop too; the owner can still switch to validators posting by direct call.

## Evidence

- A [recent execute](https://etherscan.io/tx/0x358d0d2e48f63d6923bd3c3dd6110b5acaa3e4499d67663ee5ce78d2cd4e1c62) posts a hash signed by the two signer accounts.
- The [implementation](https://etherscan.io/address/0x3eea8d627ab6983fffc7027ee623fd7699343fc1#code) lets only the oracle itself change signers, and the owner clear multisig mode.

## Reviewer notes

### Mechanism

Proxy 0x5a54fe52 runs unverified 0x3eea8d62, a LayerZero V1 MultiSigOracle in multisig mode (byte 6 of slot 0x71 is 1). An admin calls execute (refused to non-admins), which recovers 2 ECDSA signatures (decompiled ecrecover) that must come from the 2 stored signers (mapping at slot 0x72; both accounts have no code) and forwards the call. setSigner (0x31cb6105) and setQuorum require msg.sender == the oracle itself, so they run only through execute with both signatures; the owner cannot call them. Once one signer has real code, no quorum can sign, so execute and every signer change stop. The owner EOA can still clear the mode flag (0x1c3ca45b) and appoint validators who post hashes by msg.sender without signatures; the ProxyAdmin can also upgrade. The oracle holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the implementation has no such selector.
- Ruled out: a direct signer change by the owner: setSigner reverts 'caller must be self' for the owner.
- Ruled out: the quantum-exposure finding on this address is a separate card (contract-5a54fe52-layerzero-dvn-ecdsa-signers).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code; nobody's own source names it, so it is empty.
