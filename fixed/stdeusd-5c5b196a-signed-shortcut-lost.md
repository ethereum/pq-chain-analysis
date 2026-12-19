---
id: stdeusd-5c5b196a-signed-shortcut-lost
format: 2
title: Staked deUSD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c5b196abe0d54485975d1ec29617d42d9198326'
  name: stdeUSD
  project: elixir
  code: verified
  code_url: https://etherscan.io/address/0x00fd77dd04d56e1abcd81b432a96f6cf8eda46f0#code
  proxy_of: '0x00fd77dd04d56e1abcd81b432a96f6cf8eda46f0'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd7cdbde6c9da34fcb2917390b491193b54c24f24'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0x5c5b196abe0d54485975d1ec29617d42d9198326'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000000fd77dd04d56e1abcd81b432a96f6cf8eda46f0'
  says: the address is an ERC-1967 proxy running the stdeUSD implementation
  for:
  - what
- id: symbol
  call: '0x5c5b196abe0d54485975d1ec29617d42d9198326'
  fn: name()(string)
  is: Staked deUSD
  says: the token at this address is Staked deUSD
  for:
  - what
- id: supply
  call: '0x5c5b196abe0d54485975d1ec29617d42d9198326'
  fn: totalSupply()(uint256)
  is: 20358942847939354727312228
  says: the vault has shares in circulation, held by its stakers
  for:
  - what
  - whose
- id: permit-sel
  selector: '0x00fd77dd04d56e1abcd81b432a96f6cf8eda46f0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: recover
  source: '0x00fd77dd04d56e1abcd81b432a96f6cf8eda46f0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-eq
  source: '0x00fd77dd04d56e1abcd81b432a96f6cf8eda46f0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered address must equal the holder
  for:
  - evidence-1
- id: permit-guards
  source: '0x00fd77dd04d56e1abcd81b432a96f6cf8eda46f0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 49
  - 72
  has: if (block.timestamp > deadline) {
  says: permit's only guards are the deadline, the nonce and the signer match; no pause or role
  for:
  - what
- id: approve-body
  source: '0x00fd77dd04d56e1abcd81b432a96f6cf8eda46f0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 157
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x00fd77dd04d56e1abcd81b432a96f6cf8eda46f0'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x00fd77dd04d56e1abcd81b432a96f6cf8eda46f0'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: deposit-mint
  source: '0x00fd77dd04d56e1abcd81b432a96f6cf8eda46f0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC4626Upgradeable.sol
  line: 276
  has: _mint(receiver, shares);
  says: shares are minted to the stakers who deposit deUSD
  for:
  - whose
- id: team
  source: '0x00fd77dd04d56e1abcd81b432a96f6cf8eda46f0'
  file: src/stdeUSD.sol
  line: 21
  has: Elixir Foundation
  says: the verified source names the Elixir Foundation as the team behind the vault
  for:
  - project
- id: admin-role
  call: '0x5c5b196abe0d54485975d1ec29617d42d9198326'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xd7cdbde6c9da34fcb2917390b491193b54c24f24'
  is: true
  says: the owner Safe holds DEFAULT_ADMIN_ROLE, which authorises upgrades
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-5c5b196a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Staked deUSD (sdeUSD) ERC-1967 proxy running stdeUSD 0x00fd77dd (Elixir, stdeUSD.sol line 21): permit
    recovers with ECDSA only, no ERC-1271 path, while a direct approve does the same act. INFORMATIONAL PQ-19: a
    holder whose account takes real code loses permit only. Path live at the block (only deadline, nonce and signer
    match guard it). Fix: DEFAULT_ADMIN_ROLE, held by a threshold-3 Safe, can upgrade to add ERC-1271. The vault
    holds about 21.8M deUSD for stakers, an unpriced token, so value.usd is $0. Refuter agreed; no corrections.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer == owner (ERC20PermitUpgradeable.sol:66-67), no 1271 selector; approve (ERC20Upgradeable.sol:155-157) remains; no pause on path"
  claims: "3ed635d3e16ef08150b8a1e13ad9da4a2d8bb6dd62dccd05ed5087577ca0d5ac"
related: []
---

## What happens

The Staked deUSD vault token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Permit has no pause and is open at this block. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x00fd77dd04d56e1abcd81b432a96f6cf8eda46f0#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x00fd77dd04d56e1abcd81b432a96f6cf8eda46f0#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot holds 0x00fd77dd (stdeUSD), so users call the proxy and its state is read there. permit (ERC20PermitUpgradeable.sol, lines 49-72) checks the deadline, uses the owner's nonce, recovers the signer with ECDSA.recover (line 66) and reverts unless it equals the owner (line 67), then sets the allowance. Its only guards are the deadline and the nonce: no pause, role or cooldown applies to it, and _approve (ERC20Upgradeable.sol, lines 308-316) checks only zero addresses. approve (ERC20Upgradeable.sol, lines 155-157) sets the caller's own allowance. Neither ERC-1271 selector is in the implementation's code. Under EIP-8151 recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The proxy can be upgraded by the DEFAULT_ADMIN_ROLE holder (_authorizeUpgrade, stdeUSD.sol line 409), a Safe with threshold 3 at this block, which could add an ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the implementation's code, and permit has no such branch.
- Ruled out: another signed function: the only recovery in the implementation's source is permit's (ERC20PermitUpgradeable.sol, line 66).
- Ruled out: an unused address: this proxy points at the implementation and has a supply of 20,358,942,847,939,354,727,312,228 base units; the implementation itself is not the address users call.
- Ruled out: a closed path: permit has no pause, phase or cap; the vault's 7-day unstaking cooldown (cooldownDuration 604800) governs withdrawals, not approvals.
- Ruled out: a rated issue: nothing here fails under EIP-8151 unless a holder moves its own account to real code; the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
