---
id: allodial-11d1c93e-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11d1c93efc14923dadf99299e32a3f3e5b169226'
  name: Allodial
  code: verified
  code_url: https://etherscan.io/address/0x09239ca993401bfbc63d96ed6a6ad5be0d854e4c#code
  proxy_of: '0x09239ca993401bfbc63d96ed6a6ad5be0d854e4c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4ca7c96f967af06cbf57a4b31de068957d6cb869'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x11d1c93efc14923dadf99299e32a3f3e5b169226'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000009239ca993401bfbc63d96ed6a6ad5be0d854e4c'
  says: the proxy's EIP-1967 implementation slot points at the Allodial code
  for:
  - evidence-3
  - what
- id: supply
  call: '0x11d1c93efc14923dadf99299e32a3f3e5b169226'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply at this address, so the proxy was initialized
  for:
  - what
- id: paused
  call: '0x11d1c93efc14923dadf99299e32a3f3e5b169226'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: owner
  call: '0x11d1c93efc14923dadf99299e32a3f3e5b169226'
  fn: owner()(address)
  is: '0x4ca7c96f967af06cbf57a4b31de068957d6cb869'
  says: the owner, who can pause, unpause and authorize upgrades, is set
  for:
  - evidence-3
- id: permit-fn
  selector: '0x09239ca993401bfbc63d96ed6a6ad5be0d854e4c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x09239ca993401bfbc63d96ed6a6ad5be0d854e4c'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x09239ca993401bfbc63d96ed6a6ad5be0d854e4c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x09239ca993401bfbc63d96ed6a6ad5be0d854e4c'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x09239ca993401bfbc63d96ed6a6ad5be0d854e4c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x09239ca993401bfbc63d96ed6a6ad5be0d854e4c'
  file: '@openzeppelin/contracts-upgradeable@5.0.2/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x09239ca993401bfbc63d96ed6a6ad5be0d854e4c'
  file: '@openzeppelin/contracts-upgradeable@5.0.2/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x09239ca993401bfbc63d96ed6a6ad5be0d854e4c'
  file: '@openzeppelin/contracts-upgradeable@5.0.2/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x09239ca993401bfbc63d96ed6a6ad5be0d854e4c'
  file: '@openzeppelin/contracts-upgradeable@5.0.2/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: _approve(owner, spender, value);
  says: permit sets the allowance through _approve
  for:
  - what
- id: ecrecover
  source: '0x09239ca993401bfbc63d96ed6a6ad5be0d854e4c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve-body
  source: '0x09239ca993401bfbc63d96ed6a6ad5be0d854e4c'
  file: '@openzeppelin/contracts-upgradeable@5.0.2/token/ERC20/ERC20Upgradeable.sol'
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
- id: approve-store
  source: '0x09239ca993401bfbc63d96ed6a6ad5be0d854e4c'
  file: '@openzeppelin/contracts-upgradeable@5.0.2/token/ERC20/ERC20Upgradeable.sol'
  line: 316
  has: $._allowances[owner][spender] = value;
  says: _approve writes the allowance directly and never calls _update
  for:
  - what
- id: pause-gate
  source: '0x09239ca993401bfbc63d96ed6a6ad5be0d854e4c'
  file: '@openzeppelin/contracts-upgradeable@5.0.2/token/ERC20/extensions/ERC20PausableUpgradeable.sol'
  line: 37
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused {
  says: the pause gate sits on _update, which moves tokens, not on approvals
  for:
  - what
- id: pause-fn
  source: '0x09239ca993401bfbc63d96ed6a6ad5be0d854e4c'
  file: contract-c8fff23671.sol
  line: 30
  has: function pause() public onlyOwner {
  says: the owner can pause transfers
  for:
  - evidence-3
- id: upgrade-auth
  source: '0x09239ca993401bfbc63d96ed6a6ad5be0d854e4c'
  file: contract-c8fff23671.sol
  lines:
  - 42
  - 46
  has: onlyOwner
  says: only the owner can authorize an upgrade
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-11d1c93e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Allodial proxy, set up (supply 1e27), not paused: permit ECDSA-only, approve the direct twin,
    live; pause covers transfers only. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed.'
- who: "reader-116"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must be the holder, no 1271; approve direct; impl slot, supply and paused() read; pause gate only on _update"
  claims: "c03485d75477cf7930867f80796823995cbdc92193aba96b16163059d34bbb31"
related: []
---

## What happens

This token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses permit; approve and EIP-7702 delegations keep working. Permit is live: the token is not paused, and pausing does not block it.

## Evidence

- [permit](https://etherscan.io/address/0x09239ca993401bfbc63d96ed6a6ad5be0d854e4c#code) recovers the signer with ECDSA and reverts unless it is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x09239ca993401bfbc63d96ed6a6ad5be0d854e4c#code) sets the caller's own allowance without a signature.
- [The token](https://etherscan.io/address/0x11d1c93efc14923dadf99299e32a3f3e5b169226#code) runs this code through its proxy slot; its owner can pause transfers and authorize upgrades.

## Reviewer notes

### Mechanism

The proxy delegates every call to Allodial (OpenZeppelin contracts-upgradeable 5.0.2). permit (ERC20PermitUpgradeable, lines 49-72) checks the deadline (58), uses the holder's nonce (62), recovers the signer with ECDSA (66, precompile call in ECDSA line 142), requires it to equal the holder (67) and sets the allowance through _approve (71), which writes the allowance directly (ERC20Upgradeable line 316). approve (lines 155-157) sets the caller's own allowance. The pause gate sits only on _update (ERC20PausableUpgradeable line 37), which transfers, mints and burns use, so pausing blocks spending an allowance (transferFrom, lines 179-180) but not permit or approve. The owner can pause, unpause and authorize upgrades (Allodial lines 30-46). Under EIP-8151 the recovery returns no address for a holder with real code, so its permits revert; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: the source has no isValidSignature or SignatureChecker, and neither selector (nor the shifted form) is in the code.
- Ruled out: another signed function: the only recovery in the source is permit's (the other match is a comment in EIP712Upgradeable).
- Ruled out: a stored signer: the recovered address is compared with the holder named in the call, so no key setter applies.
- Ruled out: dormancy by the pause: permit and approve never reach the whenNotPaused gate on _update.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
