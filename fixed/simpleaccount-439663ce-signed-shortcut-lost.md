---
id: simpleaccount-439663ce-signed-shortcut-lost
format: 2
title: Smart account owner loses signed operations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed operations stop if the owner's account takes real code; the owner can still call the
  account directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x439663ceb3861f1bcf7f45f1792668fc74fc4b97'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0x74fcf00553d3699d845b616d5a9bf5256c984299#code
  proxy_of: '0x74fcf00553d3699d845b616d5a9bf5256c984299'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf7f00d283ce4cdbefd1a7c7c22d3e3b7189f2fd1'
value:
  usd: 2
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call execute directly from the owner account, or move the funds out, before giving that account real code.
evidence_level: source
checks:
- id: recover
  source: '0x74fcf00553d3699d845b616d5a9bf5256c984299'
  file: lib/account-abstraction/contracts/samples/SimpleAccount.sol
  line: 96
  has: if (owner != hash.recover(userOp.signature))
  says: a user operation is valid only if its ECDSA signer is the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x74fcf00553d3699d845b616d5a9bf5256c984299'
  file: lib/account-abstraction/contracts/samples/SimpleAccount.sol
  line: 89
  has: require(msg.sender == address(entryPoint()) || msg.sender == owner
  says: execute accepts a direct call from the owner as well as the entry point
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x439663ceb3861f1bcf7f45f1792668fc74fc4b97'
  fn: owner()(address)
  is: '0xf7f00d283ce4cdbefd1a7c7c22d3e3b7189f2fd1'
  says: the account's owner is one key at the block
  for:
  - action
  - evidence-1
  - whose
- id: ownercode
  code: '0xf7f00d283ce4cdbefd1a7c7c22d3e3b7189f2fd1'
  is: delegation
  target: '0x69007702764179f14f51cdce752f4f775d74e139'
  says: the owner holds an EIP-7702 delegation, not real code
  for:
  - what
- id: ep
  call: '0x439663ceb3861f1bcf7f45f1792668fc74fc4b97'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the account uses the ERC-4337 v0.6 entry point
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-439663ce, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ERC-4337 SimpleAccount proxy (v0.6 entry point) of the verified implementation 0x74fcf005 (one of
    its twelve proxies): signed operations count only for the stored owner''s ECDSA key (SimpleAccount.sol line
    96), with no ERC-1271 path, but the owner can still call execute directly (line 89). Moved from signer-upgrade-only
    to signed-shortcut-lost, INFORMATIONAL PQ-19. Owner 0xf7f00d28 (an EIP-7702 delegation) has no real code at
    the block; holds about $2 in ETH. The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SimpleAccount.sol:96 recovers the userOp signer with ECDSA against owner; line 89 lets the owner call execute directly; owner and delegation read on the node"
  claims: "2fbbded3c792a68b39771111d2ba456502722fd6475ca6e0aab616b56c24595d"
related: []
---

## What happens

This ERC-4337 smart account runs operations through the entry point when its owner signs them with ECDSA. If the owner's account takes real code, signed operations stop; the owner can still call execute directly, and an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x74fcf00553d3699d845b616d5a9bf5256c984299#code) recovers the signer with ECDSA and compares it with the stored owner.
- [execute](https://etherscan.io/address/0x74fcf00553d3699d845b616d5a9bf5256c984299#code) also accepts a direct call from the owner.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to SimpleAccount. _validateSignature (SimpleAccount.sol, lines 93-99) recovers userOp.signature with ECDSA and requires it to equal the stored owner; there is no ERC-1271 path. execute and executeBatch (lines 57-71) pass _requireFromEntryPointOrOwner (line 89), which accepts msg.sender == owner, so the owner can act by a direct call. Upgrades (_authorizeUpgrade, lines 133-136) are owner-only through _onlyOwner (line 51), with the same direct-call path. At the block the owner holds an EIP-7702 delegation, which EIP-8151 still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only: the owner does not lose control, since execute accepts the owner as caller (line 89); the act stays open by a direct call.
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA.recover forwards all gas.
- Ruled out: the owner has real code at the block: it holds only an EIP-7702 delegation (0xef0100 prefix), which still recovers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
