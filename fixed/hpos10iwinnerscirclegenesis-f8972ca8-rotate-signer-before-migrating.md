---
id: hpos10iwinnerscirclegenesis-f8972ca8-rotate-signer-before-migrating
format: 2
title: 'Winners Circle: grant the minter role before the owner moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Mints stop only if a minter moves its account to real code, and the admin can grant the role to another
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8972ca80fa9becdd148a6638ead9db19df7f3cc'
  name: HPOS10iWinnersCircleGenesis
  code: verified
  code_url: https://etherscan.io/address/0xf8972ca80fa9becdd148a6638ead9db19df7f3cc#code
  copies: 1
  admin: '0xbdd2324627cdf70a37b6d0091ddb2a8173988524'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the minter role to another key with grantRole before the owner's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf8972ca80fa9becdd148a6638ead9db19df7f3cc'
  file: node_modules/@thirdweb-dev/contracts/extension/SignatureMintERC721.sol
  line: 27
  has: signer = _recoverAddress(_req, _signature);
  says: verify recovers the signer of a mint request
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xf8972ca80fa9becdd148a6638ead9db19df7f3cc'
  file: node_modules/@thirdweb-dev/contracts/extension/SignatureMintERC721.sol
  line: 28
  has: success = !minted[_req.uid] && _canSignMintRequest(signer);
  says: the request passes only if the recovered signer may sign mint requests
  for:
  - evidence-1
  - justification
  - what
- id: minter
  source: '0xf8972ca80fa9becdd148a6638ead9db19df7f3cc'
  file: src/HPOS10iWinnersCircleGenesis.sol
  line: 142
  has: return hasRole(minterRole, _signer);
  says: a signer may sign mint requests only if it holds the minter role
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf8972ca80fa9becdd148a6638ead9db19df7f3cc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf8972ca80fa9becdd148a6638ead9db19df7f3cc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: grant
  source: '0xf8972ca80fa9becdd148a6638ead9db19df7f3cc'
  file: node_modules/@thirdweb-dev/contracts/extension/Permissions.sol
  lines:
  - 81
  - 82
  has: _checkRole(_getRoleAdmin[role], msg.sender);
  says: grantRole lets a holder of the role's admin role grant it
  for:
  - action
  - evidence-2
  - justification
- id: admin-of-minter
  call: '0xf8972ca80fa9becdd148a6638ead9db19df7f3cc'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin of the minter role is the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: owner-admin
  call: '0xf8972ca80fa9becdd148a6638ead9db19df7f3cc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xbdd2324627cdf70a37b6d0091ddb2a8173988524'
  is: true
  says: the owner holds the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: owner-minter
  call: '0xf8972ca80fa9becdd148a6638ead9db19df7f3cc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xbdd2324627cdf70a37b6d0091ddb2a8173988524'
  is: true
  says: the owner holds the minter role
  for:
  - what
- id: owner
  call: '0xf8972ca80fa9becdd148a6638ead9db19df7f3cc'
  fn: owner()(address)
  is: '0xbdd2324627cdf70a37b6d0091ddb2a8173988524'
  says: the owner of the contract
  for:
  - action
  - evidence-2
  - what
- id: owner-eoa
  code: '0xbdd2324627cdf70a37b6d0091ddb2a8173988524'
  is: empty
  says: the owner's account has no code at the block
  for:
  - action
- id: vip-cap
  source: '0xf8972ca80fa9becdd148a6638ead9db19df7f3cc'
  file: src/HPOS10iWinnersCircleGenesis.sol
  line: 92
  has: require(limitedEditionMintedCount < MAX_LIMITED_EDITIONS, "Limited edition cap reached");
  says: limited-edition mints stop at the cap
  for:
  - what
- id: vip-count
  call: '0xf8972ca80fa9becdd148a6638ead9db19df7f3cc'
  fn: limitedEditionMintedCount()(uint256)
  is: 30
  says: 30 limited editions are minted, which is the cap
  for:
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
- who: r-f8972ca8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HPOS10i Winners Circle Genesis mints through mintWithSignature, which recovers an ECDSA signature
    and accepts only a minter-role holder; no ERC-1271 path. The owner (a live account) holds the minter role and
    its admin role and can grant it to another key, so it breaks only if a minter migrates unprepared: a migration
    notice, PQ-17 INFORMATIONAL (was LOW). The 30 limited editions are minted; it holds no ETH. Settled normally
    on the lead''s ruling; the refuter agreed; I removed two remarks from the author''s notes that went beyond the
    row''s issue.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (SignatureMintERC721.sol:27-28) recovers with ECDSA and checks hasRole(minterRole) (line 142), no 1271 selector; grantRole by default admin, held by the EOA owner"
  claims: "8c88e8a90e54e7483905276d3b90349ce8ded83d568b8f590f7356f56296aef3"
related: []
---

## What happens

This NFT collection mints through mintWithSignature, which recovers an ECDSA signature and accepts only a holder of the minter role, such as the owner. If a minter's account takes real code, its signatures are refused; an EIP-7702 delegation keeps working. The 30 limited editions are all minted.

## Evidence

- [verify](https://etherscan.io/address/0xf8972ca80fa9becdd148a6638ead9db19df7f3cc#code) recovers the signer with ECDSA and accepts only a holder of the minter role; it never asks that account.
- [grantRole](https://etherscan.io/address/0xf8972ca80fa9becdd148a6638ead9db19df7f3cc#code) lets the admin role, held by the owner, give the minter role to another key.

## Reviewer notes

### Mechanism

mintWithSignature (src/HPOS10iWinnersCircleGenesis.sol, line 72) calls _processRequest, which calls verify (SignatureMintERC721.sol, lines 23-29): the EIP-712 hash of the request is recovered with ECDSA (line 27) and the request passes only if its uid is unused and _canSignMintRequest(signer) holds (line 28), which is hasRole(minterRole, signer) (line 142). No isValidSignature selector is in the runtime code, so a minter with real code is never asked. grantRole (Permissions.sol, lines 81-87) is gated by the role's admin; getRoleAdmin(MINTER_ROLE) is the default admin role, which the owner holds at the block. The owner is an account without code (nonce 7). grantRole is a direct call, so it still works from an owner with real code. The limited-edition count equals its cap of 30, so requests whose uri starts with vip revert. Payments are sent on to the sale recipient during the mint; the address holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a minter with code: neither the final nor the legacy isValidSignature selector is in the runtime code.
- Ruled out: a direct mint without a signature: the selectors of mintTo(address,string) and batchMintTo(address,uint256,string,bytes) are not in the runtime code.
- Ruled out: a gas amount fixed in the code: the recovery goes through the ecrecover builtin in the ECDSA library, which forwards all gas; nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: an unused implementation: this address is not a proxy and its own state holds 112 minted tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
