---
id: trace-55932038-rotate-signer-before-migrating
format: 2
title: Verified stories stop for a token holder whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the holder moves its account to real code; the token can move to a new address first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x559320389b2a08d050c7f3d1efa0fc56f5ed7731'
  name: TRACE
  code: verified
  code_url: https://etherscan.io/address/0x9767428d5995a70dd206a21a5b44867a7b0ce7d9#code
  proxy_of: '0x9767428d5995a70dd206a21a5b44867a7b0ce7d9'
  copies: 9
  family: 354d6197224647e0bdb6907bc10c4f44
  upgradeable: 'no'
  admin: '0x15d51e51caf5585a40cb965080098bfb68af3336'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Move a token to an address without real code, with transferToken, before its holder's account takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x9767428d5995a70dd206a21a5b44867a7b0ce7d9'
  file: src/erc-721/trace/TRACE.sol
  line: 455
  has: if (tokenOwner != ECDSA.recover(digest, signature)) revert InvalidSignature();
  says: the recovered address must equal the token holder
  for:
  - evidence-1
  - justification
  - what
- id: owner-of
  source: '0x9767428d5995a70dd206a21a5b44867a7b0ce7d9'
  file: src/erc-721/trace/TRACE.sol
  line: 453
  has: address tokenOwner = ownerOf(tokenId);
  says: the address compared is the token's current holder
  for:
  - evidence-1
- id: agent
  source: '0x9767428d5995a70dd206a21a5b44867a7b0ce7d9'
  file: src/erc-721/trace/TRACE.sol
  lines:
  - 443
  - 446
  has: if (!isRegisteredAgent) revert Unauthorized();
  says: with a registry set, only a registered agent may submit a verified story
  for:
  - what
- id: registry
  call: '0x559320389b2a08d050c7f3d1efa0fc56f5ed7731'
  fn: tracersRegistry()(address)
  is: '0xdFE07d3dA805d645a2ec2A83EC5F25763f7C0D25'
  says: the agent registry is set at the block
  for:
  - what
- id: supply
  call: '0x559320389b2a08d050c7f3d1efa0fc56f5ed7731'
  fn: totalSupply()(uint256)
  is: 1
  says: the collection has one token
  for:
  - what
- id: holder
  call: '0x559320389b2a08d050c7f3d1efa0fc56f5ed7731'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x4151F2b7B513Eb2332B220914A5bf8E0EF553b06'
  says: token 1 is held by 0x4151...3b06
  for:
  - justification
  - what
- id: holder-code
  code: '0x4151f2b7b513eb2332b220914a5bf8e0ef553b06'
  is: empty
  says: the holder has no code today, so its signature counts
  for:
  - justification
- id: transfer
  source: '0x9767428d5995a70dd206a21a5b44867a7b0ce7d9'
  file: src/erc-721/trace/TRACE.sol
  lines:
  - 222
  - 223
  has: _transfer(from, to, tokenId);
  says: transferToken moves a token from any holder to another address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-mod
  source: '0x9767428d5995a70dd206a21a5b44867a7b0ce7d9'
  file: src/lib/OwnableAccessControlUpgradeable.sol
  lines:
  - 76
  - 79
  has: if (!hasRole(role, msg.sender) && owner() != msg.sender) {
  says: the owner or a holder of the role may call transferToken
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x559320389b2a08d050c7f3d1efa0fc56f5ed7731'
  fn: owner()(address)
  is: '0x15d51e51CAF5585a40cB965080098Bfb68AF3336'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0x15d51e51caf5585a40cb965080098bfb68af3336'
  min: 1576
  says: the owner is a live account that sends transactions
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-55932038, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TRACE NFT clone: addVerifiedStory accepts a story from a registered agent only when the ECDSA
    signature recovers to the token''s current holder, no ERC-1271 path; the old note''s signer setters were wrong.
    The trusted key is ownerOf(tokenId), which the owner or an admin can change with transferToken, so PQ-17 (a
    key a function can replace) fits better than PQ-16 or PQ-21. INFORMATIONAL (was LOW). Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; the trusted key is one a live party can replace, so a PQ-17 INFORMATIONAL notice"
  claims: "d5726070880327822438932015adab6cee21fbb6e62eb1a38b2248ab1b8a2a55"
related: []
---

## What happens

This collection has one token. A registered agent adds a verified story to it only with the ECDSA signature of the token's holder. If the holder's account takes real code, its signature stops counting until the token moves; an EIP-7702 delegation keeps working.

## Evidence

- [addVerifiedStory](https://etherscan.io/address/0x9767428d5995a70dd206a21a5b44867a7b0ce7d9#code) checks the token holder's ECDSA signature and has no ERC-1271 path.
- The [owner](https://etherscan.io/address/0x15d51e51caf5585a40cb965080098bfb68af3336) can move any token to another address with transferToken.

## Reviewer notes

### Mechanism

The address is a minimal clone of the TRACE implementation 0x9767...7d9. addVerifiedStory loops over _addVerifiedStory (TRACE.sol, lines 438-459): when tracersRegistry is set (it is, 0xdfe0...0d25), the caller must be a registered agent; the story hash is marked used; the EIP-712 digest is recovered with OpenZeppelin ECDSA.recover and must equal ownerOf(tokenId), else InvalidSignature. The trusted key per token is therefore its current holder, a stored value that changes when the token moves: by an ERC-721 transfer from the holder, or by transferToken (lines 222-225), which the owner or an ADMIN_ROLE holder calls without the holder's consent. At the block totalSupply is 1; token 1 is held by 0x4151...3b06, which has no code and nonce 0; the owner 0x15d5...3336 is an EOA with an EIP-7702 delegation and nonce 1576.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: _addVerifiedStory calls ECDSA.recover only (line 455).
- Ruled out: another way to add a verified story: addStory reverts, and addCreatorStory (admin only) emits a creator story, not a verified one.
- Ruled out: the rule's reading that addVerifiedStory, setRole or revokeAllRoles replace a signer key: the key is the token holder, which moves only with the token.
- Ruled out: a fixed gas amount or a rated issue: the recovery goes through OpenZeppelin ECDSA with all gas, and no replay is listed for this code.
- Ruled out: own-signature-only-exit: nothing of the holder is released through this path; the holder keeps the token and can move it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
