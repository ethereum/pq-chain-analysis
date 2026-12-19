---
id: simpleaccount-36b8dfad-signed-shortcut-lost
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
  address: '0x36b8dfadc60fce90b88bea9500e9fd96733359b0'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0x74fcf00553d3699d845b616d5a9bf5256c984299#code
  proxy_of: '0x74fcf00553d3699d845b616d5a9bf5256c984299'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2dde819938edd5a7cd962d221940edee5ab788c1'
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
  says: the entry point or the owner may call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec
  source: '0x74fcf00553d3699d845b616d5a9bf5256c984299'
  file: lib/account-abstraction/contracts/samples/SimpleAccount.sol
  lines:
  - 57
  - 58
  has: _requireFromEntryPointOrOwner();
  says: execute applies that check
  for:
  - evidence-2
- id: owner
  call: '0x36b8dfadc60fce90b88bea9500e9fd96733359b0'
  fn: owner()(address)
  is: '0x2dde819938edd5a7cd962d221940edee5ab788c1'
  says: the account's owner is one key at the block
  for:
  - action
  - evidence-1
  - whose
- id: ownernonce
  nonce: '0x2dde819938edd5a7cd962d221940edee5ab788c1'
  is: 7
  says: the owner key has sent transactions
  for:
  - notes
- id: ep
  call: '0x36b8dfadc60fce90b88bea9500e9fd96733359b0'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the account uses the ERC-4337 v0.6 entry point
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x36b8dfadc60fce90b88bea9500e9fd96733359b0'
  is: '0'
  says: the account holds no ETH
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
- who: r-36b8dfad, the row's refuter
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
    to signed-shortcut-lost, INFORMATIONAL PQ-19. Owner 0x2dde8199 has no real code at the block; holds 0 ETH. The
    refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SimpleAccount.sol:96 checks the userOp ECDSA signer against the owner, and :89 lets the owner call execute directly; the node confirms the owner, the v0.6 entry point and 0 ETH"
  claims: "5b89fd677436bd210c7fbb95bb6edce8edb627775ac1809a63c577d9d4796be6"
related: []
---

## What happens

This ERC-4337 smart account runs operations through the entry point when its owner signs them with ECDSA. It holds no ETH at the block. If the owner's account takes real code, signed operations stop; the owner can still call execute directly, and an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x74fcf00553d3699d845b616d5a9bf5256c984299#code) recovers the signer with ECDSA and compares it with the stored owner.
- [execute](https://etherscan.io/address/0x74fcf00553d3699d845b616d5a9bf5256c984299#code) also accepts a direct call from the owner.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to SimpleAccount (0x74fcf005). _validateSignature (SimpleAccount.sol, lines 93-98) recovers userOp.signature with ECDSA recover and returns SIG_VALIDATION_FAILED unless it equals the stored owner; there is no ERC-1271 path. execute (lines 57-60) and executeBatch call _requireFromEntryPointOrOwner (line 89), which accepts msg.sender == owner, so the owner can act by a direct call. Upgrades (_authorizeUpgrade, lines 133-136) are owner-only via _onlyOwner (line 51), also open to a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only: the owner keeps control, since execute and upgrades accept the owner as caller (lines 89, 51).
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA recover forwards all gas.
- Ruled out: an unset or dead owner: owner() is an EOA with no code and nonce 7 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
