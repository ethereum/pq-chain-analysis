---
id: stablecoin-56fc5b48-signed-shortcut-lost
format: 2
title: Forte AUD holders whose accounts take real code lose permit, not approve
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit, and it can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56fc5b4807a84dcedd6c27535b7455de2254ecd1'
  name: Stablecoin
  code: verified
  code_url: https://etherscan.io/address/0xcc0cefad75aa5fbca0d35db8c87979dfb0a3d6da#code
  proxy_of: '0xcc0cefad75aa5fbca0d35db8c87979dfb0a3d6da'
  copies: 2
  family: bb339f39889cddc3b897a8826c0e31ab
  upgradeable: 'yes'
  admin: '0xc4ab38bb8b00098bfa16e987c6201fff8161fd17'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; an EIP-7702 delegation keeps permit
  working.
evidence_level: source
checks:
- id: permit-recover
  source: '0xcc0cefad75aa5fbca0d35db8c87979dfb0a3d6da'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the request with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0xcc0cefad75aa5fbca0d35db8c87979dfb0a3d6da'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 67
  - 69
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-deadline
  source: '0xcc0cefad75aa5fbca0d35db8c87979dfb0a3d6da'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 58
  - 60
  has: if (block.timestamp > deadline) {
  says: the only time guard on permit is the signer's own deadline
  for:
  - what
- id: approve-store
  source: '0xcc0cefad75aa5fbca0d35db8c87979dfb0a3d6da'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 316
  has: $._allowances[owner][spender] = value;
  says: the last state change of permit and approve stores the allowance, with no pause or blacklist check
  for:
  - what
- id: ecrecover
  source: '0xcc0cefad75aa5fbca0d35db8c87979dfb0a3d6da'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - action
  - evidence-1
  - what
- id: approve
  source: '0xcc0cefad75aa5fbca0d35db8c87979dfb0a3d6da'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 157
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-gate
  source: '0xcc0cefad75aa5fbca0d35db8c87979dfb0a3d6da'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PausableUpgradeable.sol'
  line: 37
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused {
  says: the pause gates transfers through _update, not approvals
  for:
  - what
- id: blacklist-gate
  source: '0xcc0cefad75aa5fbca0d35db8c87979dfb0a3d6da'
  file: contracts/ERC20BlacklistableUpgradable.sol
  line: 19
  has: ) internal virtual override notBlacklisted(from) notBlacklisted(to) {
  says: the blacklist gates transfers through _update, not approvals
  for:
  - what
- id: token-name
  source: '0xcc0cefad75aa5fbca0d35db8c87979dfb0a3d6da'
  file: contracts/Stablecoin.sol
  line: 37
  has: string memory name = "Forte AUD";
  says: initialize names the token Forte AUD
  for:
  - what
- id: impl-slot
  storage: '0x56fc5b4807a84dcedd6c27535b7455de2254ecd1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000cc0cefad75aa5fbca0d35db8c87979dfb0a3d6da'
  says: the proxy runs the Stablecoin code at 0xcc0c…d6da
  for:
  - evidence-2
  - what
- id: name
  call: '0x56fc5b4807a84dcedd6c27535b7455de2254ecd1'
  fn: name()(string)
  is: Forte AUD
  says: the proxy was initialized as the Forte AUD token
  for:
  - what
- id: supply
  call: '0x56fc5b4807a84dcedd6c27535b7455de2254ecd1'
  fn: totalSupply()(uint256)
  is: 30000000
  says: 30 AUDF (6 decimals) exist, so the token is set up and used at this address
  for:
  - notes
- id: paused
  call: '0x56fc5b4807a84dcedd6c27535b7455de2254ecd1'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-56fc5b48, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): the Forte AUD Stablecoin proxy''s permit
    checks only an ECDSA signature from the holder; approve sets the same allowance directly. Live: pause and blacklist
    gate transfers, not approvals, and it is not paused. The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit ECDSA-only (ERC20PermitUpgradeable.sol:66-69, no isValidSignature in source), approve is the direct twin (ERC20Upgradeable.sol:155-157), pause/blacklist sit on _update; impl slot and paused read ok"
  claims: "c157a9fd9f825cb4276ad79fe68218afc0b86dfacae59ece572ef7f192d67d36"
related: []
---

## What happens

This Forte AUD token lets a holder approve a spender by calling approve, or by a permit signed with ECDSA. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working. Permit is live: pause and blacklist gate transfers, not approvals.

## Evidence

- [permit](https://etherscan.io/address/0xcc0cefad75aa5fbca0d35db8c87979dfb0a3d6da#code) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0xcc0cefad75aa5fbca0d35db8c87979dfb0a3d6da#code) sets the caller's own allowance without a signature; the token proxy runs this code.

## Reviewer notes

### Mechanism

The address is a transparent proxy; its EIP-1967 implementation slot points at the Stablecoin code. permit (ERC20PermitUpgradeable.sol, lines 49-72) checks the deadline, hashes the request with the owner's next nonce, recovers the signer with ECDSA.recover (which calls ecrecover, ECDSA.sol line 142) and reverts unless it equals the owner, then calls _approve. _approve (ERC20Upgradeable.sol, lines 308-320) only rejects zero addresses and stores the allowance. approve (lines 155-159) sets the caller's own allowance with no signature: the direct twin. Pause (ERC20PausableUpgradeable.sol line 37) and the blacklist (ERC20BlacklistableUpgradable.sol line 19) sit on _update, the transfer path, so neither gates permit or approve; a pause still stops transferFrom using a permitted allowance.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit compares the ECDSA result with the owner directly (lines 66-69) and the verified source has no isValidSignature.
- Ruled out: another recovery: ECDSA.recover in permit is the only call site in the verified source.
- Ruled out: a not-in-use implementation: this address is the proxy users call, initialized as Forte AUD with 30 AUDF issued; the implementation's constructor disables its initializers (Stablecoin.sol line 29).
- Ruled out: a rated issue: no gas amount is fixed on the path and no party relies on a signature checked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
