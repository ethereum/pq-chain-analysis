---
id: contract-bb54c140-rotate-signer-before-migrating
format: 2
title: Signature-mint NFT drops stop when the minter key's account takes code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a MINTER_ROLE key holder's account takes real code; the admin can grant a new key first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xbb54c14042eca0301cbc260845dea35a88443216"
  name:
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc38c7729029c6989a6780ec0b7c61d0a770df348#code
  proxy_of: "0xc38c7729029c6989a6780ec0b7c61d0a770df348"
  copies: 1
  family: "0x3d38d85bec970cad604119db1983d1700e2f1478c72bdc857d939f0648e48789"
  upgradeable: "no"
  admin: "0xda4b0a1f356d6986080bb513554c9c7a6d0f1824"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Grant MINTER_ROLE to a new key with grantRole before the current minter key's account takes code.
evidence_level: source
checks:
- id: clone
  bytecode: "0xbb54c14042eca0301cbc260845dea35a88443216"
  has: "3d3d3d3d363d3d37363d73c38c7729029c6989a6780ec0b7c61d0a770df3485af43d3d93803e602a57fd5bf3"
  says: the account is a PUSH0 minimal-proxy clone that delegates every call to the ERC721Base implementation; the
    target is fixed in its code
  for: [proxy_of, upgradeable, what, evidence-1]
- id: verify-src
  source: "0xc38c7729029c6989a6780ec0b7c61d0a770df348"
  file: contracts/prebuilts/token/TokenERC721.sol
  lines: [186, 188]
  has: "return (!minted[_req.uid] && hasRole(MINTER_ROLE, signer), signer);"
  says: a signature mint passes only when the recovered signer holds MINTER_ROLE
  for: [what, evidence-1, justification]
- id: recover-src
  source: "0xc38c7729029c6989a6780ec0b7c61d0a770df348"
  file: contracts/prebuilts/token/TokenERC721.sol
  lines: [335, 337]
  has: "return _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(_signature);"
  says: the request's signer is recovered with ecrecover, no ERC-1271 fallback
  for: [what, justification]
- id: direct-src
  source: "0xc38c7729029c6989a6780ec0b7c61d0a770df348"
  file: contracts/prebuilts/token/TokenERC721.sol
  line: 197
  has: "function mintTo(address _to, string calldata _uri) external nonReentrant onlyRole(MINTER_ROLE)"
  says: mintTo mints by direct call from a MINTER_ROLE holder, no signature
  for: [action, justification, evidence-2]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-17
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: signature mints recover with ecrecover and require MINTER_ROLE (verify-src, recover-src); mintTo mints directly (direct-src) and grantRole can re-key first"
  claims: "b06e629e768b6f338eac497d3a883219eebd06732fc9b8fec5afb283aef0c9cc"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of 0xc38c7729, verified on Sourcify or Blockscout (#1114)"
  claims: "042a221aba401857c2dcd225bf8b756038dc19184a7fd89c828654127b9e8eb1"
related: []
---

## What happens

This thirdweb-style ERC-721 clone mints against signed requests: the recovered signer must hold MINTER_ROLE. If a minter key holder's account takes real code, signature mints stop until the admin grants MINTER_ROLE to a new key; the holder can also mint directly with mintTo.

## Evidence

- [verify](https://etherscan.io/address/0xc38c7729029c6989a6780ec0b7c61d0a770df348#code) requires the recovered signer to hold MINTER_ROLE.
- [mintTo](https://etherscan.io/address/0xc38c7729029c6989a6780ec0b7c61d0a770df348#code) mints by direct call from a MINTER_ROLE holder.

## Reviewer notes

### Mechanism

The account is a PUSH0-variant EIP-1167 clone of TokenERC721 0xc38c7729029c6989a6780ec0b7c61d0a770df348 (the exact-match clone rule of tools/new_finding.py missed it; the stub names the implementation). mintWithSignature (lines 215-234) verifies the request through recoverAddress (lines 335-338, ecrecover over the typed-data hash) and hasRole(MINTER_ROLE, signer). The role is granted and revoked by an admin (grantRole), so the key is replaceable before its holder migrates; the trusted key is the minter role's holder, and its signatures stop counting once that account takes real code.

### Checks

- Header facts: this address alone, at block 26,590,000; it holds nothing.
- Ruled out: PQ-19: a buyer cannot mint by direct call at all (mintTo is the minter's own act), so the trusted key is the minter's, a stored role, not a named user's shortcut.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
