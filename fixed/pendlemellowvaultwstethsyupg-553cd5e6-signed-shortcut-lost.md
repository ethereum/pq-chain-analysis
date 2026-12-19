---
id: pendlemellowvaultwstethsyupg-553cd5e6-signed-shortcut-lost
format: 2
title: SY Mellow rstETH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Permit takes only an ECDSA signature; a holder with real code can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x553cd5e6d2072723f5fe5457576ed6d06b0905b2'
  name: PendleMellowVaultWstETHSYUpg
  code: verified
  code_url: https://etherscan.io/address/0xc0a0249f290b0e5c7c1891255b418e43e63dbc4c#code
  proxy_of: '0xc0a0249f290b0e5c7c1891255b418e43e63dbc4c'
  copies: 8
  family: 85f83a59abc4369ef61d49836180800c
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Approve spenders with a direct approve call instead of permit once the holder's account takes real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xc0a0249f290b0e5c7c1891255b418e43e63dbc4c'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc0a0249f290b0e5c7c1891255b418e43e63dbc4c'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 147
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x553cd5e6d2072723f5fe5457576ed6d06b0905b2'
  fn: name()(string)
  is: SY Mellow rstETH
  says: the proxy is initialized and is the SY Mellow rstETH token
  for:
  - what
- id: not-paused
  call: '0x553cd5e6d2072723f5fe5457576ed6d06b0905b2'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block
  for:
  - what
- id: supply
  call: '0x553cd5e6d2072723f5fe5457576ed6d06b0905b2'
  fn: totalSupply()(uint256)
  is: '225858740307865769'
  says: holders hold about 0.226 SY at the block
  for:
  - whose
- id: vault-shares
  call: '0x7a4effd87c2f3c55ca251080b1343b605f327e3a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x553cd5e6d2072723f5fe5457576ed6d06b0905b2'
  is: '225858740307865769'
  says: the token holds Mellow vault shares equal to its supply, which back its holders' SY
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-553cd5e6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SY Mellow rstETH token proxy (verified implementation 0xc0a0...): permit accepts only the owner''s
    ECDSA signature with no ERC-1271 path; approve works by direct call and the token is not paused. A holder whose
    account takes real code loses permit only. Re-rated LOW to INFORMATIONAL PQ-19. It holds Mellow vault shares
    equal to its SY supply, so the funds are users''. Project left empty: Pendle appears only in names. Refuter
    agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: permit recovers with ECDSA against the owner, no ERC-1271 path, approve is direct and the token is not paused; name read on chain. INFORMATIONAL PQ-19 fits."
  claims: "3ab5e8263748fd5c233e764c1c0ef79fcb95527ee3462023b3dd6596ce88d712"
related: []
---

## What happens

This token, SY Mellow rstETH, lets a holder grant an allowance with a permit signed by ECDSA, and also by a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Nothing is locked: approve and transfers stay open.

## Evidence

- [permit](https://etherscan.io/address/0xc0a0249f290b0e5c7c1891255b418e43e63dbc4c#code) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0xc0a0249f290b0e5c7c1891255b418e43e63dbc4c#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running PendleMellowVaultWstETHSYUpg. permit (PendleERC20PermitUpg.sol, lines 36-55) checks the deadline, hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with ECDSA.recover and requires it to equal owner, then calls _approve. There is no code-size branch and no ERC-1271 call. approve (PendleERC20Upg.sol, lines 144-148) calls _approve for msg.sender with no signature, so the same allowance stays available by a direct call. Transfers pass _beforeTokenTransfer, which is whenNotPaused (SYBaseUpg.sol, line 179); paused() is false at the block. At the block the token has a supply of about 0.226 SY, backed by the same amount of Mellow vault shares that the proxy holds.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (PendleERC20PermitUpg.sol, lines 51-52).
- Ruled out: a pause that would block the direct path too: paused() is false at the block, and approve does not pass the pause.
- Ruled out: an unused address: the proxy is initialized (name() returns SY Mellow rstETH) and has a supply of about 0.226 SY at the block.
- Ruled out: a rated issue: permit forwards all gas to the recovery and no signature is held by another party for a later on-chain check; the dossier lists no replay for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
