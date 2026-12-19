---
id: launchpadtoken-08951518-signed-shortcut-lost
format: 2
title: LaunchpadToken holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x08951518567893e1fe1b5ac61f995691bd6feead'
  name: LaunchpadToken
  code: verified
  code_url: https://etherscan.io/address/0x6f3f603febe25a18380797b0035255274c461bc2#code
  proxy_of: '0x6f3f603febe25a18380797b0035255274c461bc2'
  copies: 7
  family: e8ab70ab07389a88f7033e5faa801215
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; permit stops working for
  them.
evidence_level: source
checks:
- id: recover
  source: '0x08951518567893e1fe1b5ac61f995691bd6feead'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x08951518567893e1fe1b5ac61f995691bd6feead'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 71
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x08951518567893e1fe1b5ac61f995691bd6feead'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 157
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecdsa-gas
  source: '0x08951518567893e1fe1b5ac61f995691bd6feead'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ecrecover is called with all remaining gas, no fixed amount
  for:
  - notes
- id: decimals
  source: '0x08951518567893e1fe1b5ac61f995691bd6feead'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  line: 104
  has: return 18;
  says: the token has 18 decimals
  for:
  - evidence-3
  - what
- id: clone
  bytecode: '0x08951518567893e1fe1b5ac61f995691bd6feead'
  has: 363d3d373d3d3d363d736f3f603febe25a18380797b0035255274c461bc25af43d82803e903d91602b57fd5bf3
  says: the address is an EIP-1167 clone whose target is fixed in its code
  for:
  - what
- id: supply
  call: '0x08951518567893e1fe1b5ac61f995691bd6feead'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000000000000'
  says: 1e27 base units, 1,000,000,000 tokens, exist at the block
  for:
  - evidence-3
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
- who: r-08951518, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-1167 clone of LaunchpadToken, set up at its own address (1,000,000,000 supply): permit checked
    by ECDSA only, approve the twin, live. PQ-19 migration notice, INFORMATIONAL (was LOW), impact liveness. Refuter
    agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and must equal the owner (66-67), approve direct; EIP-1167 clone code read; supply 1e9 tokens"
  claims: "01e719c77d3dc76473203b754c6477caed71dc5e291291cfcc8c9f452c4d18d6"
related: []
---

## What happens

This token, a clone of fixed code, sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working. 1,000,000,000 tokens exist.

## Evidence

- [permit](https://etherscan.io/address/0x08951518567893e1fe1b5ac61f995691bd6feead#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x08951518567893e1fe1b5ac61f995691bd6feead#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0x08951518567893e1fe1b5ac61f995691bd6feead#readContract) has 1,000,000,000 tokens in supply.

## Reviewer notes

### Mechanism

This address is an EIP-1167 clone of LaunchpadToken (implementation 0x6f3f603f…1bc2), created and initialized by the Launchpad factory; initialize mints the supply (LaunchpadToken.sol line 133), and totalSupply is 1e27 base units (18 decimals) at the block, so the clone was set up and is the address in use. permit (ERC20PermitUpgradeable v5.0.0, lines 49-72) checks the deadline, uses the holder's next nonce, recovers with ECDSA.recover (line 66) and reverts unless the signer is the owner argument (line 67), then sets that owner's allowance. Those are its only guards: LaunchpadToken overrides neither permit nor approve and declares no pause, so the signed path is live. approve (ERC20Upgradeable lines 155-159) sets the caller's own allowance with no signature, the direct twin.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit calls ECDSA.recover only (ERC20PermitUpgradeable line 66).
- Ruled out: implementation code unused on its own: this address is the clone, not the implementation, and holds a supply of 1e27 base units.
- Ruled out: a failure with nobody migrating: ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol line 142).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
