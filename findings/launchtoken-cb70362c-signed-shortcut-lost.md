---
id: launchtoken-cb70362c-signed-shortcut-lost
format: 2
title: SMOKE token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb70362cc4d70c5cfa5cbf5d549713b582734310'
  name: LaunchToken
  code: verified
  code_url: https://etherscan.io/address/0x341d69f1e4991cd430b3b406c4d47fc83b57e5b9#code
  proxy_of: '0x341d69f1e4991cd430b3b406c4d47fc83b57e5b9'
  copies: 1
  upgradeable: 'no'
  admin: '0xae27dc892f4e1c3eee2fb4c0acd88e9b3671e0eb'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell SMOKE holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: recover
  source: '0x341d69f1e4991cd430b3b406c4d47fc83b57e5b9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x341d69f1e4991cd430b3b406c4d47fc83b57e5b9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 69
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x341d69f1e4991cd430b3b406c4d47fc83b57e5b9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  selector: '0x341d69f1e4991cd430b3b406c4d47fc83b57e5b9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x341d69f1e4991cd430b3b406c4d47fc83b57e5b9'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: clone
  bytecode: '0xcb70362cc4d70c5cfa5cbf5d549713b582734310'
  has: 363d3d373d3d3d363d73341d69f1e4991cd430b3b406c4d47fc83b57e5b95af43d82803e903d91602b57fd5bf3
  says: the address is an EIP-1167 clone whose target is fixed in its code
  for:
  - evidence-3
  - upgradeable
- id: no-upgrade
  selector: '0x341d69f1e4991cd430b3b406c4d47fc83b57e5b9'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no upgradeToAndCall
  for:
  - upgradeable
- id: no-upgrade-uups
  selector: '0x341d69f1e4991cd430b3b406c4d47fc83b57e5b9'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo
  for:
  - upgradeable
- id: supply
  call: '0xcb70362cc4d70c5cfa5cbf5d549713b582734310'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1,000,000,000 tokens (18 decimals) exist at the block
  for:
  - evidence-3
  - what
  - whose
- id: owner
  call: '0xcb70362cc4d70c5cfa5cbf5d549713b582734310'
  fn: owner()(address)
  is: '0xae27dc892f4e1c3eee2fb4c0acd88e9b3671e0eb'
  says: the token's owner is the launchpad contract
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0xae27dc892f4e1c3eee2fb4c0acd88e9b3671e0eb'
  is: contract
  says: the owner is a contract
  for:
  - notes
- id: owner-balance
  call: '0xcb70362cc4d70c5cfa5cbf5d549713b582734310'
  fn: balanceOf(address)(uint256)
  args:
  - '0xae27dc892f4e1c3eee2fb4c0acd88e9b3671e0eb'
  is: '250000000000000000000000000'
  says: the owner holds 250,000,000 tokens
  for:
  - evidence-3
  - what
  - whose
- id: guard
  call: '0xcb70362cc4d70c5cfa5cbf5d549713b582734310'
  fn: guardActive()(bool)
  is: 'true'
  says: the guard on transfers to the future pool is still active
  for:
  - notes
- id: symbol
  call: '0xcb70362cc4d70c5cfa5cbf5d549713b582734310'
  fn: symbol()(string)
  is: SMOKE
  says: the token's symbol is SMOKE
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-cb70362c, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-19): the ''ath smoke'' LaunchToken clone (EIP-1167, not upgradeable)
    uses OpenZeppelin''s ECDSA-only permit, with no ERC-1271 path; approve sets the same allowance directly. Supply
    1e9, of which the launchpad owner holds 2.5e8. Refuter agreed; no corrections.'
- who: "reader-77"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "6d184c8d394e0137483857418ac2dcdbdf22dd706f56ba4dd85095a1838170ea"
related: []
---

## What happens

The SMOKE token sets an allowance by approve, or by permit when an ECDSA signature recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. 1,000,000,000 tokens exist; the launchpad that owns it holds 250,000,000.

## Evidence

- [permit](https://etherscan.io/address/0x341d69f1e4991cd430b3b406c4d47fc83b57e5b9#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x341d69f1e4991cd430b3b406c4d47fc83b57e5b9#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0xcb70362cc4d70c5cfa5cbf5d549713b582734310#readProxyContract) has 1,000,000,000 tokens in supply; its owner holds 250,000,000.

## Reviewer notes

### Mechanism

This address is a 45-byte EIP-1167 clone whose target, LaunchToken 0x341d69f1, is fixed in its code. LaunchToken inherits OpenZeppelin ERC20PermitUpgradeable and overrides neither permit nor approve. permit (ERC20PermitUpgradeable.sol, lines 47-70) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover, which calls ecrecover with all remaining gas (ECDSA.sol line 148), reverts unless the signer equals the owner argument, and sets that owner's allowance. There is no ERC-1271 branch. approve (ERC20Upgradeable.sol, lines 143-147) sets the caller's own allowance with no signature. At block 26,438,999 the clone is initialized as 'ath smoke' (SMOKE), its owner is the launchpad contract 0xae27dc89, which holds 250,000,000 of the 1,000,000,000 tokens, and the guard that blocks transfers to the future Uniswap pool 0x760aee9e is still active.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20PermitUpgradeable.sol lines 47-70) and the implementation's runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ECDSA.recover calls ecrecover with all remaining gas, no fixed gas amount.
- Ruled out: implementation code unused on its own: this address is the clone, initialized with its own name, owner and supply.
- Ruled out: an upgrade path: the clone's target is fixed in its 45 bytes and the implementation has no upgradeTo or upgradeToAndCall selector.
- Ruled out: a second signed path: LaunchToken adds only initialize, the owner-only burn and unguard, and a transfer guard; none recovers a signature.
- Ruled out: who holds the other 750,000,000 tokens was not read (it needs logs); the card does not say.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
