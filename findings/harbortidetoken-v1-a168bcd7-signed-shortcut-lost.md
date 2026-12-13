---
id: harbortidetoken-v1-a168bcd7-signed-shortcut-lost
format: 2
title: Harbor Tide TEST token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa168bcd74ca8cb279dc3eecb9e152709cf777450'
  name: HarborTideToken_v1
  code: verified
  code_url: https://etherscan.io/address/0x8aa0f638375c96358165f90a424feb400487de45#code
  proxy_of: '0x8aa0f638375c96358165f90a424feb400487de45'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9babfc1a1952a6ed2cac1922bffe80c0506364a2'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Before moving an account to real code, use approve instead of permit; an EIP-7702 delegation keeps permit
  working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x8aa0f638375c96358165f90a424feb400487de45'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x8aa0f638375c96358165f90a424feb400487de45'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x8aa0f638375c96358165f90a424feb400487de45'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0xa168bcd74ca8cb279dc3eecb9e152709cf777450'
  fn: name()(string)
  is: Harbor Tide TEST
  says: the token at this address is initialized and named Harbor Tide TEST
  for:
  - what
- id: supply
  call: '0xa168bcd74ca8cb279dc3eecb9e152709cf777450'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: one billion tokens are in circulation
  for:
  - whose
- id: safe-balance
  call: '0xa168bcd74ca8cb279dc3eecb9e152709cf777450'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9babfc1a1952a6ed2cac1922bffe80c0506364a2'
  is: '700000000000000000000000000'
  says: the owner Safe holds 700 million of them
  for:
  - whose
- id: eoa-balance
  call: '0xa168bcd74ca8cb279dc3eecb9e152709cf777450'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2f1567c4a651ed93db0fc6d9df1ea9196054f63e'
  is: '300000000000000000000000000'
  says: the account that received the initial mint holds the other 300 million, so the owner side holds the whole
    supply
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a168bcd7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the whole supply is held by the owner Safe (700M) and the initial-mint EOA that funded
    it (300M); whose should be operator, and the check note ''the rest is held by others'' should name that operator
    EOA (the card was edited after this answer)'
- who: reader-65, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Harbor Tide TEST: ECDSA-only permit, direct approve stays. PQ-19 migration notice, INFORMATIONAL
    (was LOW): nothing breaks unless a holder moves its account to real code; the direct call stays. Correction
    from the refuter: the owner Safe and the minting account hold the whole supply, so whose is operator (added
    check eoa-balance). Check accepted.'
- who: "reader-65"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the owner, no ERC-1271 branch, approve is direct; the owner side holds the whole supply (supply, two balances)"
  claims: "92a2f65d978c1c711abe018ae495ef56a4d639d15aca515d4c1dfb33030eece7"
related: []
---

## What happens

This upgradeable token, named Harbor Tide TEST on chain, lets a holder grant an allowance by an ECDSA-signed permit. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by a direct call still works.

## Evidence

- [permit](https://etherscan.io/address/0x8aa0f638375c96358165f90a424feb400487de45#code) recovers the signer with ECDSA and requires it to equal the owner; it never asks the owner's account (ERC-1271).
- [approve](https://etherscan.io/address/0x8aa0f638375c96358165f90a424feb400487de45#code) sets the caller's allowance by a direct call, with no signature.

## Reviewer notes

### Mechanism

The proxy at 0xa168…7450 delegates to HarborTideToken_v1 (0x8aa0…de45), a UUPS ERC-20 with OpenZeppelin ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol, lines 47-70) hashes the EIP-712 permit, calls ECDSA.recover (which calls ecrecover, ECDSA.sol line 190) and reverts unless the recovered address equals owner, then calls _approve. There is no ERC-1271 branch. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner; approve (ERC20Upgradeable.sol, lines 143-147) sets the caller's allowance directly. The token is initialized (totalSupply 1e27, name Harbor Tide TEST); the owner, a Safe with threshold 2 of 6 owners, holds 7e26 of it and can upgrade via _authorizeUpgrade (onlyOwner).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: none; the verified source of the implementation has no isValidSignature.
- Ruled out: an unused implementation: the row's address is the initialized proxy (totalSupply 1e27 at the block), not the implementation.
- Ruled out: a break with nobody migrating: permit forwards all gas to ECDSA.recover, no fixed gas amount; no replays or traces were listed in the dossier.
- Ruled out: other signed paths: mint, burn, burnFrom and rescueERC20 are role- or owner-gated by msg.sender, with no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
