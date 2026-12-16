---
id: l1token-00d8379a-signed-shortcut-lost
format: 2
title: NEa token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00d8379afe59f9ef3c88c090e34092900a248fe5'
  name: L1Token
  code: verified
  code_url: https://etherscan.io/address/0xf54945349778d84cdcf387727b80c2e5113e8cc6#code
  proxy_of: '0xf54945349778d84cdcf387727b80c2e5113e8cc6'
  copies: 18
  family: 628a7b1c54a109df228d89d8b5a09005
  upgradeable: 'yes'
  admin: '0x1726cf86da996bc4b2f393e713f6f8ef83f2e4f6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call approve directly instead of signing a permit for any holder account that moves to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xf54945349778d84cdcf387727b80c2e5113e8cc6'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xf54945349778d84cdcf387727b80c2e5113e8cc6'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 69
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the holder, then sets the allowance
  for:
  - evidence-1
  - what
- id: ecdsa-only
  source: '0xf54945349778d84cdcf387727b80c2e5113e8cc6'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with no ERC-1271 fallback
  for:
  - what
- id: approve
  source: '0xf54945349778d84cdcf387727b80c2e5113e8cc6'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-nopause
  source: '0xf54945349778d84cdcf387727b80c2e5113e8cc6'
  file: src/L1Token.sol
  lines:
  - 163
  - 168
  has: public virtual override returns (bool) {
  says: L1Token's approve override has no whenNotPaused modifier
  for:
  - action
  - evidence-2
  - what
- id: not-paused
  call: '0x00d8379afe59f9ef3c88c090e34092900a248fe5'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: supply
  call: '0x00d8379afe59f9ef3c88c090e34092900a248fe5'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000'
  says: the proxy is initialized and 1,000 tokens exist
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-00d8379a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: L1Token (NEa, ALJ) behind this proxy accepts only ECDSA-signed permits with no ERC-1271 path;
    a holder whose account takes real code loses permit but keeps approve, which is not paused. Breaks only if a
    holder migrates: a migration notice, PQ-19 INFORMATIONAL (was LOW). 1,000 of the 10,000 cap minted; the address
    holds 0. The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit uses ECDSA.recover only (ERC20PermitUpgradeable.sol:64-69, ECDSA.sol:190); approve (L1Token.sol:163-168) has no pause; paused() false at the block"
  claims: "7bd92bf83bca216b5a325c11252c93c6fd84115baf12672c958fb080117396e3"
related: []
---

## What happens

This token lets a holder grant an allowance by an ECDSA-signed permit, checked against the holder's address. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The holder can still call approve itself, and approve is not paused.

## Evidence

- [permit](https://etherscan.io/address/0xf54945349778d84cdcf387727b80c2e5113e8cc6#code) recovers the signer with ECDSA and reverts unless it equals the holder.
- [approve](https://etherscan.io/address/0xf54945349778d84cdcf387727b80c2e5113e8cc6#code) sets the caller's allowance with no signature and no pause check.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running L1Token, an OpenZeppelin ERC20PermitUpgradeable token. permit (ERC20PermitUpgradeable.sol, lines 47-70) builds the EIP-712 hash, calls ECDSA.recover (ECDSA.sol, line 190 calls ecrecover) and reverts with ERC2612InvalidSigner unless the recovered address equals owner, then calls _approve. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so ECDSA.recover reverts and permit fails for that holder. approve (L1Token.sol, lines 163-168, ERC20Upgradeable.sol, lines 143-147) sets the caller's own allowance without a signature and carries no whenNotPaused modifier. At the block the token is initialized (owner 0x1726cf86…, total supply 1,000 tokens of a 10,000 cap) and not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 18 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit calls ECDSA.recover only (ERC20PermitUpgradeable.sol, line 64), so there is none.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol, line 190), so nothing breaks with nobody migrating.
- Ruled out: a signature another party holds and the contract checks later: permit sets an allowance once and the holder can reset it with approve, so migrating takes back nothing a spender relies on.
- Ruled out: an unused implementation: this address is the initialized proxy itself (owner set, supply minted), not the implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
