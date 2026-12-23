---
id: spectra-6a892280-signed-shortcut-lost
format: 2
title: SPECTRA holders whose accounts take real code lose permit; approve stays
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code loses permit, and it can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a89228055c7c28430692e342f149f37462b478b'
  name: Spectra
  project: spectra
  code: verified
  code_url: https://etherscan.io/address/0x100f22121d8c86367b14ba67968dca8001c9fa79#code
  proxy_of: '0x100f22121d8c86367b14ba67968dca8001c9fa79'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa8e7a4f5abca7f5e34792d5894c2db6498bfe35b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell SPECTRA holders to approve by a direct call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x100f22121d8c86367b14ba67968dca8001c9fa79'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 71
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA and approves only if it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x100f22121d8c86367b14ba67968dca8001c9fa79'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - what
- id: approve
  source: '0x100f22121d8c86367b14ba67968dca8001c9fa79'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 150
  - 153
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0x100f22121d8c86367b14ba67968dca8001c9fa79'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x100f22121d8c86367b14ba67968dca8001c9fa79'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x6a89228055c7c28430692e342f149f37462b478b'
  fn: totalSupply()(uint256)
  is: '14283622490885333635474112'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
  - whose
- id: symbol
  call: '0x6a89228055c7c28430692e342f149f37462b478b'
  fn: symbol()(string)
  is: SPECTRA
  says: the token's symbol is SPECTRA
  for:
  - what
- id: team
  source: '0x100f22121d8c86367b14ba67968dca8001c9fa79'
  file: contracts/Spectra.sol
  line: 11
  has: spectra.finance
  says: the verified source names spectra.finance as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6a892280, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SPECTRA token proxy: ECDSA-only OpenZeppelin permit; approve stays open. INFORMATIONAL PQ-19, project
    spectra from the source''s author line. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires signer == owner (ERC20PermitUpgradeable.sol:66-71, ECDSA.sol:148), no 1271 selector; approve (ERC20Upgradeable.sol:150-153) stays; no other card"
  claims: "b2fa183e87764cdfdbae4f82e75657c6b340ba72781d321dd01abe73c8928c08"
related: []
---

## What happens

The SPECTRA token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x100f22121d8c86367b14ba67968dca8001c9fa79#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x100f22121d8c86367b14ba67968dca8001c9fa79#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a transparent proxy whose EIP-1967 implementation is the verified Spectra token. Spectra inherits OpenZeppelin's ERC20PermitUpgradeable: permit (ERC20PermitUpgradeable.sol, lines 49-72) builds the EIP-712 hash, recovers the signer with ECDSA.recover, which calls the ecrecover precompile with all remaining gas (ECDSA.sol, line 148), and reverts unless the signer equals the owner before _approve. approve (ERC20Upgradeable.sol, lines 150-153) sets the caller's own allowance directly. Under EIP-8151 a holder whose account has real code no longer recovers, so only permit stops working for it; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the implementation's code, and permit compares the recovered address with the owner only.
- Ruled out: a signature other parties already rely on: the permit is checked in the same call that sets the allowance.
- Ruled out: another signed function: Spectra.sol adds only initialize and a restricted mint; no other recovery is in the token's own code.
- Ruled out: a gas amount fixed in the code: the recovery uses Solidity's ecrecover with all remaining gas.
- Ruled out: an unused proxy: totalSupply() through this address is 14,283,622,490,885,333,635,474,112 base units, while the implementation itself has none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
