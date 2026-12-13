---
id: blendtoken-d8a27197-signed-shortcut-lost
format: 2
title: BLEND holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost, for holders whose accounts take real code; a direct approve stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8a271974e8edae9d7b58e3370dc1669427503f4'
  name: BlendToken
  project: fluent
  label: 'Fluent: BLEND Token'
  code: verified
  code_url: https://etherscan.io/address/0x29753fb315541c8d6a2c10346524a54a5fd3f6ee#code
  proxy_of: '0x29753fb315541c8d6a2c10346524a54a5fd3f6ee'
  copies: 2
  family: 4fdee883746a1f70df1a7a6b37878fb6
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 24746
impact: liveness
action: Tell holders whose accounts take real code to set allowances with a direct approve call instead of a signed
  permit.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x29753fb315541c8d6a2c10346524a54a5fd3f6ee'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then sets the owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x29753fb315541c8d6a2c10346524a54a5fd3f6ee'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: sig-3009
  source: '0x29753fb315541c8d6a2c10346524a54a5fd3f6ee'
  file: src/EIP3009Upgradeable.sol
  line: 153
  has: SignatureChecker.isValidSignatureNow(signer, digest, signature)
  says: the EIP-3009 signed transfers check signatures through SignatureChecker
  for:
  - what
- id: sig-branch
  source: '0x29753fb315541c8d6a2c10346524a54a5fd3f6ee'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 33
  - 37
  has: return isValidERC1271SignatureNow(signer, hash, signature);
  says: SignatureChecker uses ECDSA for a signer without code and ERC-1271 for a signer with code
  for:
  - what
- id: team
  source: '0x29753fb315541c8d6a2c10346524a54a5fd3f6ee'
  file: src/BlendToken.sol
  line: 16
  has: Fluent ERC-20 Token (BLEND)
  says: the verified source names the token Fluent's BLEND
  for:
  - project
  - what
- id: permit-tx
  tx: '0x1253ce897138ff3bc5c8d6caa3103a1df1fc422ebabeabe86aca41fd7fdd706f'
  to: '0x8eed5e28216c0bc6f817df40ae6ca11c2294cc1c'
  ok: true
  says: a relayer contract call carrying a BLEND permit signature succeeded
  for:
  - evidence-3
- id: permit-log
  logs: '0xd8a271974e8edae9d7b58e3370dc1669427503f4'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 26361442
  to: 26361442
  has: 01004bea6919b67c1475756ea75019f3bdc40679
  says: in that block BLEND emitted an Approval for the signer 0x01004bea..., the account its permit recovered
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d8a27197, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: the transaction was sent by the permit signer 0x01004bea itself to router 0x8eed5e28,
    not relayed; it should say ''A holder''s own transaction through a swap router set its BLEND allowance with
    a permit'' (the card was edited after this answer)'
- who: reader-54, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. Fluent''s BLEND token (a UUPS proxy) checks permit
    with ECDSA only, while approve needs no signature and its EIP-3009 transfers ask an account with code through
    ERC-1271; it breaks only if a holder moves its own account to code, so the old LOW becomes an INFORMATIONAL
    migration notice covering permit only. The refuter objected that the third Evidence bullet called the example
    transaction relayed, when the holder sent it through a swap router; I reworded the bullet to say so. The upgrade
    path stays unstated, since who holds the upgrader role needs logs.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit-ecdsa and approve checks ok: permit recovers with ECDSA and reverts unless signer==owner, no ERC-1271 path; approve sets the caller's allowance directly (PQ-19)"
  claims: "244d937ccc194e461ab0ef069a493b1be3b31ffe098ce7db0fec8cbeabe50042"
related: []
---

## What happens

Fluent's BLEND token lets a holder approve a spender with an ECDSA-signed permit or by calling approve directly. Once a holder's account takes real code, its permits fail; approve still works, and signed transfers ask such an account through ERC-1271.

## Evidence

- [permit](https://etherscan.io/address/0x29753fb315541c8d6a2c10346524a54a5fd3f6ee#code) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0x29753fb315541c8d6a2c10346524a54a5fd3f6ee#code) sets the caller's allowance by a direct call, with no signature.
- [A holder's own transaction](https://etherscan.io/tx/0x1253ce897138ff3bc5c8d6caa3103a1df1fc422ebabeabe86aca41fd7fdd706f) through a swap router set its BLEND allowance with a permit.

## Reviewer notes

### Mechanism

The address is an EIP-1967 UUPS proxy for BlendToken (OpenZeppelin 5 upgradeable). permit (ERC20PermitUpgradeable.sol, lines 47-70) builds the EIP-712 digest, calls ECDSA.recover and reverts unless the recovered address equals owner, then sets the allowance. Under EIP-8151 an owner whose account has real code recovers nothing, so its permit reverts; an EIP-7702 delegation still recovers. approve (ERC20Upgradeable.sol, lines 143-147) sets the caller's allowance with no signature. The EIP-3009 functions (transferWithAuthorization, receiveWithAuthorization, cancelAuthorization) go through SignatureChecker.isValidSignatureNow, which uses ECDSA only for a signer with no code and asks a signer with code through ERC-1271, so they are not lost to an account whose new code answers ERC-1271.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path in permit: lines 55-70 have none; the EIP-3009 functions do have one (SignatureChecker branches on the signer's code length), so they are not part of this notice.
- Ruled out: an unused implementation: the proxy is initialized at the block (name Fluent, symbol BLEND, totalSupply 1e27, implementation slot 0x29753f...) and was called in 24,746 transactions in the 90 days to the block.
- Ruled out: a pause or closed path: BlendToken and EIP3009Upgradeable have no pause; permit has only its deadline.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover uses the ecrecover builtin, which forwards all gas; the scanner found no gas constant.
- Ruled out: a break by itself: the only recovery in the trace window (tx 0x1253ce89...) recovered its own sender, an account with no code at the block; no replay is listed.
- Ruled out: the upgrade path: the UPGRADER_ROLE holder is known only from logs, so the card does not offer an upgrade as a fix.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
