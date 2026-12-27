---
id: mytokenv1-f4144118-signed-shortcut-lost
format: 2
title: Token holders with real code lose permit unless their wallet vouches
status: confirmed
severity: INFORMATIONAL
justification: Only the signed path stops for a holder that moves to real code; direct transfer and approve still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4144118cbf952f7d73985b60808ccb216cae609'
  name: MyTokenV1
  code: verified
  code_url: https://etherscan.io/address/0xf4144118cbf952f7d73985b60808ccb216cae609#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6ba00129241dae053a54659fe220011fcb828475'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a holder's account takes real code, switch that holder to transfer and approve instead of permit
  or signed authorizations.
evidence_level: source
checks:
- id: permit
  source: '0xf4144118cbf952f7d73985b60808ccb216cae609'
  file: MyTokenV1.sol
  lines:
  - 373
  - 374
  has: require(signer == owner, "Invalid signature");
  says: permit approves only when the ECDSA-recovered address equals the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: auth-recover
  source: '0xf4144118cbf952f7d73985b60808ccb216cae609'
  file: MyTokenV1.sol
  line: 529
  has: address recovered = ecrecover(digest, v, r, s);
  says: signed authorizations are recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xf4144118cbf952f7d73985b60808ccb216cae609'
  file: MyTokenV1.sol
  lines:
  - 327
  - 333
  has: _transfer(msg.sender, to, amount);
  says: transfer moves the caller's tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0xf4144118cbf952f7d73985b60808ccb216cae609'
  file: MyTokenV1.sol
  lines:
  - 334
  - 340
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowlist
  source: '0xf4144118cbf952f7d73985b60808ccb216cae609'
  file: MyTokenV1.sol
  line: 263
  has: require(isRegulatedAccount(from) && isRegulatedAccount(to), "Address not in allowlist");
  says: transfers and approvals need both parties on the allowlist
  for:
  - evidence-2
  - what
- id: supply
  call: '0xf4144118cbf952f7d73985b60808ccb216cae609'
  fn: totalSupply()(uint256)
  is: 123
  says: the total supply is 123 tokens
  for:
  - what
  - whose
- id: owner
  call: '0xf4144118cbf952f7d73985b60808ccb216cae609'
  fn: owner()(address)
  is: '0x6ba00129241dae053a54659fe220011fcb828475'
  says: the owner at the block
  for:
  - what
  - whose
- id: owner-balance
  call: '0xf4144118cbf952f7d73985b60808ccb216cae609'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6ba00129241dae053a54659fe220011fcb828475'
  is: 123
  says: the owner holds the whole supply
  for:
  - what
  - whose
- id: owner-eoa
  code: '0x6ba00129241dae053a54659fe220011fcb828475'
  is: empty
  says: the owner is an account with no code at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-f4144118, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-19 is ''Fixed by: vouch'' and the card has no unfixed; the one who loses is the holder,
    whose own wallet can vouch (any sender may submit permit, transferWithAuthorization and cancelAuthorization;
    receiveWithAuthorization''s sender is the receiver, who gains), so the amended text covers it and the card belongs
    in fixed/; what-2 and title: ''loses both'' / ''lose permit and signed transfers'' is false under the amended
    text; the card should say the signed paths work again when the holder''s w (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MyTokenV1, a test token: permit and signed transfers are ECDSA-only, transfer and approve stay open.
    PQ-19, INFORMATIONAL. The refuter: a vouching wallet keeps the signed path; the title and text say so now. Its
    other objection, that the card belongs in fixed/, is the lead''s sweep, not this filing.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and signed authorizations are ECDSA-only; transfer and approve stay open; the owner holds all 123 tokens: PQ-19, INFORMATIONAL."
  claims: "2b9c82fba015277add9be4f839a46842589dbdf5a61e4fe52d5acd14ac39d08c"
related: []
---

## What happens

This allowlisted token lets a holder approve by permit and move tokens by a signed authorization, both checked with ECDSA. Real code on a holder's account stops both unless its wallet vouches; direct calls and EIP-7702 delegations still work. Its owner holds all 123 tokens.

## Evidence

- [permit](https://etherscan.io/address/0xf4144118cbf952f7d73985b60808ccb216cae609#code) requires the ECDSA-recovered address to equal the owner; signed authorizations recover with ecrecover.
- [transfer and approve](https://etherscan.io/address/0xf4144118cbf952f7d73985b60808ccb216cae609#code) act for the caller with no signature, for allowlisted accounts.

## Reviewer notes

### Mechanism

permit (lines 358-376) recovers the EIP-712 digest with ECDSAUpgradeable.recover, which calls ecrecover (line 160), and requires the result to equal owner. transferWithAuthorization, receiveWithAuthorization and cancelAuthorization recover through _recover (lines 515-532, ecrecover at 529) and require the result to equal from or authorizer. Under EIP-8151 an account with real code recovers nothing, so these calls revert for it. transfer (327-333) and approve (334-340) act for msg.sender with no signature, gated only by the allowlist (both parties must be allowlisted). An authorization signed before the holder migrates also stops verifying, so cancelAuthorization is not needed for it. The contract is not a proxy and has no upgrade function; owner() is an EOA with no code that holds all 123 tokens of the supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: permit and _recover have none (lines 358-376, 515-532).
- Ruled out: a fixed gas amount: the recovery uses the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: a rated issue: no signature that another party holds is rechecked later; the contract holds no ETH or priced tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
