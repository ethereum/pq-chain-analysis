---
id: issuetoken-6f8a0a24-rotate-signer-before-migrating
format: 2
title: Registrar whitelisting is closed and only a TokenAdmin reopens it
status: confirmed
severity: INFORMATIONAL
justification: No registrar is listed at the block, and only the controller's TokenAdmin can list one.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f8a0a241dd4adda882f38c0e16d469ec18e42ee'
  name: IssueToken
  code: verified
  code_url: https://etherscan.io/address/0x9b22ac284d1c4e7651e8d96790b585c2fa2a81e1#code
  proxy_of: '0x9b22ac284d1c4e7651e8d96790b585c2fa2a81e1'
  copies: 3
  family: fbcd0f7bf8860b0b53f2dd1deca44519
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: List a registrar with the controller's addOfficialEntity before moving that account to code, or leave the
  path closed.
evidence_level: source
checks:
- id: reg-recover
  source: '0x9b22ac284d1c4e7651e8d96790b585c2fa2a81e1'
  file: contracts/IssueToken.sol
  lines:
  - 1361
  - 1362
  has: recoveredSigner = recoverSigner(ethSignedMessageHash, registrarSignedMessage);
  says: the registrar's signature is recovered
  for:
  - evidence-1
  - what
- id: reg-ecrecover
  source: '0x9b22ac284d1c4e7651e8d96790b585c2fa2a81e1'
  file: contracts/IssueToken.sol
  lines:
  - 1426
  - 1429
  has: return ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover
  for:
  - evidence-1
  - what
- id: reg-check
  source: '0x9b22ac284d1c4e7651e8d96790b585c2fa2a81e1'
  file: contracts/IssueToken.sol
  lines:
  - 1366
  - 1371
  has: if (!_ctrlDouble(
  says: only a listed registrar's signature is accepted
  for:
  - evidence-1
  - what
- id: active
  call: '0x6f8a0a241dd4adda882f38c0e16d469ec18e42ee'
  fn: isActivated()(bool)
  is: true
  says: the token is active at the block
  for:
  - what
- id: gating-on
  call: '0x6f8a0a241dd4adda882f38c0e16d469ec18e42ee'
  fn: gatingActive()(bool)
  is: true
  says: gating is on at the block
  for:
  - what
- id: registrar-count
  call: '0xb49286e5518b106f8c4ebccf5721b138dff8ee9e'
  fn: getEntityCount(bytes32,bool)(uint256)
  args:
  - '0xd6b769dbdbf190871759edfb79bd17eda0005e1b8c3b6b3f5b480b5604ad5014'
  - true
  is: 0
  says: no registrar is listed at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: thirdparty-count
  call: '0xb49286e5518b106f8c4ebccf5721b138dff8ee9e'
  fn: getEntityCount(bytes32,bool)(uint256)
  args:
  - '0xcce47f96b346e50dbef3b22d63f7de565dea7b28339be5afd9f59051be960585'
  - true
  is: 0
  says: no third-party registrar is listed at the block
  for:
  - evidence-2
  - justification
  - what
- id: tokenadmin
  call: '0xb49286e5518b106f8c4ebccf5721b138dff8ee9e'
  fn: isOfficialEntityFast(bytes32,address)(bool)
  args:
  - '0xd01c1f89706a0671c5c44ffc5d689adc3a21bfa657c0a0afa7ee1daea6936cb3'
  - '0x692a3883524f792393023ba9c962967dd05a245d'
  is: true
  says: a TokenAdmin can list a registrar
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6f8a0a24, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: no user is whitelisted at the block (getWhitelistedUserCount 0) and the controller
    lists no Registrar and no ThirdPartyRegistrar, so ''that key sits in the controller''s registrar list'' is false
    and a well-formed signature reverts NotRegistrar; the card should say the signed path is dormant.; what-2: no
    registrar is listed, so no registrar''s signature can whitelist anyone at the block, and a registered SmartContract
    sender such as the SaleManager moves tokens to a non-whitelisted re (the card was edited after this answer)'
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: the refuter showed the controller lists no registrar and no third-party
    registrar at the block, so the signed whitelist path is dormant; only a TokenAdmin (0x692a3883524f792393023ba9c962967dd05a245d)
    can list one with addOfficialEntity. The card now states the dormancy and names the TokenAdmin.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each sentence is re-read from the implementation source, the proxy's state and the controller at the block: the recovery and controller check, the zero registrar counts, the TokenAdmin, and the active token with gating on all match their checks."
  claims: "9332d1dbf9d0db17fc9aba53ee6d530b09bfac0c2033e8cb800bef834982cfca"
related: []
---

## What happens

whitelistUserWithRegKey recovers a registrar's signature over the user, token, US flag, note and expiry, and accepts only a signer the controller lists. No registrar is listed at the block, so the signed path is dormant, and the token is active with gating on.

## Evidence

- [IssueToken.sol](https://etherscan.io/address/0x9b22ac284d1c4e7651e8d96790b585c2fa2a81e1#code) recovers the registrar's signature with ecrecover in recoverSigner and rejects any signer the controller does not list.
- [IssueToken.sol](https://etherscan.io/address/0x9b22ac284d1c4e7651e8d96790b585c2fa2a81e1#code) checks the signer against the controller, which lists no registrar and no third-party registrar at the block.

## Reviewer notes

### Mechanism

whitelistUserWithRegKey (line 1328) builds the message from the user, address(this), the US flag, the expiry and the note hash, recovers the signer at line 1362, and recoverSigner calls ecrecover at line 1428. The recovered address must pass _ctrlDouble, which calls the controller's isOfficialDoubleEntityFast for KECCAK_REGISTRAR or KECCAK_THIRD_PARTY_REGISTRAR (line 534); the registrar set lives in the controller and addOfficialEntity changes it. isActivated is true (line 334, set at line 1653), gatingActive is true, and the transfer guard at line 681 lets a transfer through only when gating is off or the receiver is whitelisted; addWhitelistedUsers is the registrar's direct path.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a signature check on the signer's code: no ERC-1271 path exists in the source.
- Ruled out: a second self-service path for a user: whitelistUserWithRegKey is the only one.
- Ruled out: a fixed registrar set: the controller's addOfficialEntity adds one.
- Ruled out: a fault usable today: a signature only whitelists the user who submits it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
