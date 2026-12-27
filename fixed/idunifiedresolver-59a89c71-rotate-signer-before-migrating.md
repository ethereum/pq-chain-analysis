---
id: idunifiedresolver-59a89c71-rotate-signer-before-migrating
format: 2
title: Name resolver's gateway signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the gateway signer moves to real code; an admin role can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59a89c71885da85eb1460a45fadbdfefdf343d0a'
  name: IDUnifiedResolver
  code: verified
  code_url: https://etherscan.io/address/0x59a89c71885da85eb1460a45fadbdfefdf343d0a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the gateway signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x59a89c71885da85eb1460a45fadbdfefdf343d0a'
  file: src/resolvers/IDUnifiedResolver.sol
  lines:
  - 135
  - 136
  has: if (recovered != signer) revert InvalidSigner();
  says: resolveWithProof recovers the signature with ECDSA and reverts unless it is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x59a89c71885da85eb1460a45fadbdfefdf343d0a'
  file: src/resolvers/IDUnifiedResolver.sol
  lines:
  - 164
  - 166
  has: function setSigner(address _signer) external onlyRole(CONFIG_ADMIN_ROLE) {
  says: setSigner replaces the signer, for holders of the config admin role
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x59a89c71885da85eb1460a45fadbdfefdf343d0a'
  fn: signer()(address)
  is: '0xace8a67561465cddf3c0ccc6475e56c428362f7e'
  says: the stored signer at the block
  for:
  - action
  - what
- id: signer-eoa
  code: '0xace8a67561465cddf3c0ccc6475e56c428362f7e'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: base-active
  call: '0x59a89c71885da85eb1460a45fadbdfefdf343d0a'
  fn: chainConfig(uint256)(string[],bool)
  args:
  - 8453
  is:
  - - http://157.180.125.57:8010/base/{sender}
  - true
  says: the base chain is configured active with one gateway
  for:
  - what
- id: sel-rotate
  selector: '0x59a89c71885da85eb1460a45fadbdfefdf343d0a'
  fn: setSigner(address)
  says: the compiled code has setSigner
  for:
  - action
- id: name-1
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0xca47f342df0708ed660b4ef4839ed09cc88126102bffd13201a62883f4c8d1a6'
  is: '0xf4606833a389e8394b8c5ce1b3deeb9f0b4c7f1a'
  says: ENS name 1 of the four that used this resolver now points at its successor
  for:
  - what
- id: name-2
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0xb1cf27ee8cc08b84fd82c1fc7138cbf5b6030d3570fc26ede06c3f63a95f97d4'
  is: '0xf4606833a389e8394b8c5ce1b3deeb9f0b4c7f1a'
  says: ENS name 2 of the four that used this resolver now points at its successor
  for:
  - what
- id: name-3
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0xc57c8eec953c0f2a914d97440b1218fec428fb73110e2ebf4cb01b1a097dcba8'
  is: '0xf4606833a389e8394b8c5ce1b3deeb9f0b4c7f1a'
  says: ENS name 3 of the four that used this resolver now points at its successor
  for:
  - what
- id: name-4
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x4f382ff48d51a837301d5e3b5190ba3b3c336089d11a48d7e48c8ef4c0c2e367'
  is: '0xf4606833a389e8394b8c5ce1b3deeb9f0b4c7f1a'
  says: ENS name 4 of the four that used this resolver now points at its successor
  for:
  - what
- id: admin
  call: '0x59a89c71885da85eb1460a45fadbdfefdf343d0a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb92d52e77ebaa0cae5c23e882d85609efbcb44029214147dd132daf9ef1018af'
  - '0xf8e03bd4436371e0e2f7c02e529b2172fe72b4ef'
  is: true
  says: the deployer holds the config admin role at the block
  for:
  - notes
- id: admin-live
  nonce: '0xf8e03bd4436371e0e2f7c02e529b2172fe72b4ef'
  min: 1
  says: that account has sent transactions
  for:
  - notes
- id: name-src
  source: '0x59a89c71885da85eb1460a45fadbdfefdf343d0a'
  file: src/resolvers/IDUnifiedResolver.sol
  line: 20
  has: contract IDUnifiedResolver
  says: the verified source names the contract IDUnifiedResolver
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-59a89c71, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: refuted
  note: 'disagree: reopened: the resolver is dormant, not closed; its gateway config is still active and the live
    owner of base.xid.eth (or any ENS name owner via setLink) can route lookups here again, so it should stay a
    migration notice that states the dormancy, not a removal (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: IDUnifiedResolver, an ENS resolver whose gateway answers need the signature of one stored key; the
    config admin can replace it. PQ-17, INFORMATIONAL. The author left two questions open. Answered by the reader:
    four names used it and all four point at a successor at the block (XATU, then the registry), and the deployer
    holds the admin role. The reader first proposed a removal as a retired version. A refuter disagreed, because
    the resolver is idle, not closed: any name can point at it again. The reader took that objection and kept the
    author''s card, with the idle state added. A first refuter had agreed with that card. The reader also added
    the contract''s name, which the tool had missed.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof reverts unless ECDSA recovers the stored signer; the config admin can set another; the four names read at the block point at the successor."
  claims: "640d0bcb0e125e16f86829664c0132d3ea7f844e93fe9daf133bfbf0dca62ef2"
related: []
---

## What happens

This ENS resolver accepts an off-chain gateway's answer only when one stored key signed it. If that signer's account moves to real code, every answer is refused; an EIP-7702 delegation keeps working. It is idle: the four names that used it now use its successor, but any name can point here.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x59a89c71885da85eb1460a45fadbdfefdf343d0a#code) recovers the gateway's signature and reverts unless it is the stored signer.
- [setSigner](https://etherscan.io/address/0x59a89c71885da85eb1460a45fadbdfefdf343d0a#code) lets a holder of the config admin role replace the signer key.

## Reviewer notes

### Mechanism

resolve (lines 77-111) always reverts with OffchainLookup (EIP-3668), pointing at the gateway URLs of the chain found from the name's label or from a forward link. The client calls the gateway and then resolveWithProof (lines 119-139), which checks expiry, builds a 0x1900-prefixed hash of resolver, expiry, request and result, recovers the signer with OpenZeppelin ECDSA.recover and reverts InvalidSigner unless it equals the stored signer. Under EIP-8151 a signer account with real code recovers nothing and ECDSA.recover reverts, so every lookup fails. setSigner (lines 164-166) replaces the signer and is restricted to CONFIG_ADMIN_ROLE. At the block the signer is an EOA with no code and nonce 0, and chain 8453 (label base) is configured active with one gateway URL. The function is view-only: the contract holds no funds and no value moves through it. Four ENS names named this resolver (the registry's NewResolver logs in blocks 9,380,000 to 26,438,999, XATU); at the block all four point at its successor 0xf4606833. The deployer 0xf8e03bd4 holds CONFIG_ADMIN_ROLE (its RoleGranted log and hasRole), so setSigner can be called.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: resolveWithProof has none (lines 135-136).
- Ruled out: a fault without migration: the gas of the recovery is not fixed; it is a view call.
- Ruled out: funds at stake: the address holds no ETH or priced tokens, and resolveWithProof only returns data.
- Ruled out: base.xid.eth uses another resolver, 0xf4606833a389e8394b8c5ce1b3deeb9f0b4c7f1a (different code, same signer), at the block; it is not a copy of this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
