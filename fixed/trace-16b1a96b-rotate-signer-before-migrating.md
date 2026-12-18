---
id: trace-16b1a96b-rotate-signer-before-migrating
format: 2
title: Verified stories stop for a token holder whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; the token can move to a new address first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16b1a96bd45a0ccfd5d73190e369cb3f9173e9f2'
  name: TRACE
  code: verified
  code_url: https://etherscan.io/address/0x1a102edcfbcf077762945651efc820fca9929fba#code
  proxy_of: '0x1a102edcfbcf077762945651efc820fca9929fba'
  copies: 16
  family: 1e03c3057636d977186f35be81d69cb1
  upgradeable: 'no'
  admin: '0x9e9eba7a3b39b913ee88e3eed761e8509b5475ee'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Move a token to an address without real code, with transferToken, before its holder's account takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x1a102edcfbcf077762945651efc820fca9929fba'
  file: src/erc-721/trace/TRACE.sol
  line: 448
  has: if (tokenOwner != ECDSA.recover(digest, signature)) revert InvalidSignature();
  says: the recovered address must equal the token holder
  for:
  - evidence-1
  - justification
  - what
- id: owner-of
  source: '0x1a102edcfbcf077762945651efc820fca9929fba'
  file: src/erc-721/trace/TRACE.sol
  line: 446
  has: address tokenOwner = ownerOf(tokenId);
  says: the address compared is the token's current holder
  for:
  - evidence-1
  - justification
  - what
- id: agent
  source: '0x1a102edcfbcf077762945651efc820fca9929fba'
  file: src/erc-721/trace/TRACE.sol
  lines:
  - 436
  - 439
  has: if (!isRegisteredAgent) revert Unauthorized();
  says: with a registry set, only a registered agent may submit a verified story
  for:
  - what
- id: registry
  call: '0x16b1a96bd45a0ccfd5d73190e369cb3f9173e9f2'
  fn: tracersRegistry()(address)
  is: '0xdFE07d3dA805d645a2ec2A83EC5F25763f7C0D25'
  says: the agent registry is set at the block
  for:
  - what
- id: supply
  call: '0x16b1a96bd45a0ccfd5d73190e369cb3f9173e9f2'
  fn: totalSupply()(uint256)
  is: 0
  says: no token has been minted
  for:
  - what
- id: no-token
  call: '0x16b1a96bd45a0ccfd5d73190e369cb3f9173e9f2'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  reverts: true
  says: token 1 does not exist, so no holder can sign today
  for:
  - what
- id: mint
  source: '0x1a102edcfbcf077762945651efc820fca9929fba'
  file: src/erc-721/trace/TRACE.sol
  lines:
  - 176
  - 180
  has: function mint(address recipient, string calldata uri) external onlyRoleOrOwner(ADMIN_ROLE) {
  says: the owner or an admin can mint a token
  for:
  - evidence-2
  - what
- id: transfer
  source: '0x1a102edcfbcf077762945651efc820fca9929fba'
  file: src/erc-721/trace/TRACE.sol
  lines:
  - 225
  - 226
  has: _transfer(from, to, tokenId);
  says: transferToken moves a token from any holder to another address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-mod
  source: '0x1a102edcfbcf077762945651efc820fca9929fba'
  file: dependencies/tl-sol-tools-3.1.4/src/upgradeable/access/OwnableAccessControlUpgradeable.sol
  lines:
  - 76
  - 79
  has: if (!hasRole(role, msg.sender) && owner() != msg.sender) {
  says: the owner or a holder of the role may call mint and transferToken
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x16b1a96bd45a0ccfd5d73190e369cb3f9173e9f2'
  fn: owner()(address)
  is: '0x9e9EbA7a3B39B913EE88E3eeD761e8509b5475Ee'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x9e9eba7a3b39b913ee88e3eed761e8509b5475ee'
  min: 624
  says: the owner is a live account that sends transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-16b1a96b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A TRACE clone: addVerifiedStory accepts a story only when ECDSA.recover returns the token''s
    current holder (no ERC-1271 path). A holder moving to real code loses that until the owner moves the token with
    transferToken: a migration notice, INFORMATIONAL, PQ-17 (was LOW). The collection is empty at block 26,438,999
    (totalSupply 0), so the path is dormant; the owner (nonce 624, an EIP-7702 delegation) can mint. The old note''s
    stored-key reading was wrong: the key is the token holder, as on the confirmed TRACE card. Holds nothing; whose
    stays empty. Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TRACE.sol:446-448 compares ECDSA.recover with ownerOf(tokenId), no ERC-1271; dormant path (totalSupply 0) reopenable by live owner via mint (176) and transferToken (225)"
  claims: "b9e06ececb71a1bc14a5a9c4a94b0d1ae75b1a13fd4102b2d94b162c3ce09ef2"
related: []
---

## What happens

This collection has no tokens yet; its owner can mint them. A registered agent adds a verified story to a token only with the ECDSA signature of the token's holder. If the holder's account takes real code, its signature stops counting until the token moves; an EIP-7702 delegation keeps working.

## Evidence

- [addVerifiedStory](https://etherscan.io/address/0x1a102edcfbcf077762945651efc820fca9929fba#code) checks the token holder's ECDSA signature and has no ERC-1271 path.
- The [owner](https://etherscan.io/address/0x9e9eba7a3b39b913ee88e3eed761e8509b5475ee) can mint tokens and move any token to another address with transferToken.

## Reviewer notes

### Mechanism

The address is a minimal clone of the TRACE implementation 0x1a10...9fba (version 3.6.0), initialized as the collection Molteni (MLTN). addVerifiedStory loops over _addVerifiedStory (TRACE.sol, lines 431-452): when tracersRegistry is set (it is, 0xdfe0...0d25), the caller must be a registered agent; the story hash is marked used; the EIP-712 digest is recovered with OpenZeppelin ECDSA.recover and must equal ownerOf(tokenId), else InvalidSignature. The trusted key per token is its current holder, which changes when the token moves: by an ERC-721 transfer from the holder, or by transferToken (lines 225-228), which the owner or an ADMIN_ROLE holder calls without the holder's consent. At the block totalSupply is 0 and ownerOf(1) reverts, so no verified story can be added today; the owner 0x9e9e...75ee (nonce 624, an EOA with an EIP-7702 delegation) can mint at any time (lines 176-182), which reopens the path.

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: _addVerifiedStory calls ECDSA.recover only (line 448).
- Ruled out: another way to add a verified story: addStory reverts, and addCreatorStory (admin only) emits a creator story, not a verified one.
- Ruled out: the old rule's reading that addVerifiedStory, setRole or revokeAllRoles replace a signer key: the key is the token holder, which changes only when the token moves.
- Ruled out: the path being closed for good: no token exists at the block, but the owner is a live account that can mint.
- Ruled out: a fixed gas amount or a rated issue: the recovery goes through OpenZeppelin ECDSA with all gas; the dossier lists no replay for this address.
- Ruled out: own-signature-only-exit: nothing of the holder is released through this path; the holder keeps the token and can move it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
