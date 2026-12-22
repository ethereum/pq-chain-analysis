---
id: simpleaccount-3a3808de-signed-shortcut-lost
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
  address: '0x3a3808de33dc3480e0c48fbbbaff2fb5785795ee'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0x567fca956ffb8808ca4f53867ddc30881ee50d4e#code
  proxy_of: '0x567fca956ffb8808ca4f53867ddc30881ee50d4e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x092d9694b6e32f614fca6537f37fa89b2b38259e'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call execute directly from the owner account, or move the funds out, before giving that account real code.
evidence_level: source
checks:
- id: recover
  source: '0x567fca956ffb8808ca4f53867ddc30881ee50d4e'
  file: src/samples/SimpleAccount.sol
  line: 108
  has: if (owner != ECDSA.recover(hash, userOp.signature))
  says: a user operation is valid only if its ECDSA signer is the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x567fca956ffb8808ca4f53867ddc30881ee50d4e'
  file: src/samples/SimpleAccount.sol
  line: 101
  has: require(msg.sender == address(entryPoint()) || msg.sender == owner
  says: execute accepts a direct call from the owner as well as the entry point
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x3a3808de33dc3480e0c48fbbbaff2fb5785795ee'
  fn: owner()(address)
  is: '0x092d9694b6e32f614fca6537f37fa89b2b38259e'
  says: the account's owner is one key at the block
  for:
  - action
  - evidence-1
  - whose
- id: ep
  call: '0x3a3808de33dc3480e0c48fbbbaff2fb5785795ee'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the account uses the ERC-4337 v0.7 entry point
  for:
  - what
- id: ownercode
  code: '0x092d9694b6e32f614fca6537f37fa89b2b38259e'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-3a3808de, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ERC-4337 SimpleAccount proxy of the verified implementation 0x567fca95 (one of its nine proxies):
    signed operations count only for the stored owner''s ECDSA key (line 108), with no ERC-1271 path, but the owner
    can still call execute directly (line 101). Moved from signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL
    PQ-19. Owner 0x092d9694 is plain at the block; holds 0 ETH. The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature ECDSA-recovers the owner (SimpleAccount.sol:108) and execute also takes a direct owner call (line 101); owner is a codeless EOA at the block"
  claims: "f0d5b001249826a35b697e090f97120fd924571e09c10350422a6d2a107d7e7a"
related: []
---

## What happens

This ERC-4337 smart account runs operations through the entry point when its owner signs them with ECDSA. If the owner's account takes real code, signed operations stop; the owner can still call execute directly, and an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x567fca956ffb8808ca4f53867ddc30881ee50d4e#code) recovers the signer with ECDSA and compares it with the stored owner.
- [execute](https://etherscan.io/address/0x567fca956ffb8808ca4f53867ddc30881ee50d4e#code) also accepts a direct call from the owner.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to SimpleAccount. _validateSignature (SimpleAccount.sol, lines 105-111) recovers userOp.signature with ECDSA.recover and requires it to equal the stored owner; there is no ERC-1271 path. execute and executeBatch (lines 58-82) pass _requireFromEntryPointOrOwner (line 101), which accepts msg.sender == owner, so the owner can act by a direct call. Upgrades (_authorizeUpgrade, lines 145-148) are owner-only too, with the same direct-call path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only: the owner does not lose control, since execute accepts the owner as caller (line 101); the act stays open by a direct call.
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA.recover forwards all gas.
- Ruled out: the owner 0x092d9694 has no code at the block (check ownercode); the account holds no ETH or priced tokens at the block, as the scaffold read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
