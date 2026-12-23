---
id: flooptoken-dffdbee2-signed-shortcut-lost
format: 2
title: FLOOP permit stops for accounts that take real code; direct approve still works
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing is locked: a holder that moves to real code loses only the permit path and can still approve
  by a direct call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdffdbee20967942487ac2527fe5bdf7963f7ce76'
  name: FloopToken
  project: floop
  code: verified
  code_url: https://etherscan.io/address/0xdffdbee20967942487ac2527fe5bdf7963f7ce76#code
  copies: 2
  family: 250de22fe3b05785d5c6f9104fc47160
  upgradeable: 'no'
  admin: '0xffe225e89e22a3a694bdd52ae0912348943fdb3a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve directly, or keep an EIP-7702 delegation, before moving a holding account to real
  code.
evidence_level: source
checks:
- id: permit
  source: '0xdffdbee20967942487ac2527fe5bdf7963f7ce76'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 64
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer,
    owner); } _approve(owner, spender, value);
  says: permit recovers the signature with ECDSA and sets the allowance only when the recovered address is the owner
    named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xdffdbee20967942487ac2527fe5bdf7963f7ce76'
  file: node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 122
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value);
  says: approve sets the caller's own allowance by direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0xdffdbee20967942487ac2527fe5bdf7963f7ce76'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no ERC-1271 selector, so a holder with code is never asked for a signature verdict
  for:
  - what
- id: supply
  call: '0xdffdbee20967942487ac2527fe5bdf7963f7ce76'
  fn: totalSupply()(uint256)
  is: '2615549926119460556802'
  says: about 2,616 FLOOP exist in accounts at the block
  for:
  - what
- id: allgas
  source: '0xdffdbee20967942487ac2527fe5bdf7963f7ce76'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the Solidity builtin with no gas argument, so the precompile call forwards all gas
  for:
  - notes
- id: precompile
  bytecode: '0xdffdbee20967942487ac2527fe5bdf7963f7ce76'
  has: '0x0000000000000000000000000000000000000001'
  says: the deployed code holds the ecrecover precompile address, so the verified source matches what runs
  for:
  - notes
- id: team
  source: '0xdffdbee20967942487ac2527fe5bdf7963f7ce76'
  file: src/FloopToken.sol
  line: 4
  has: '@custom:project FLOOP - Floor Loop Protocol'
  says: 'the verified source names the project: FLOOP, the Floor Loop Protocol'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dffdbee2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — FloopToken: permit is the only signed path and its OZ builtin ecrecover
    forwards all gas (no fixed-gas break), so a holder whose account takes real code loses permit while direct approve
    keeps working; no ERC-1271 selector in the code; the token is quiet (0 calls in the 90-day read at the block,
    against a stale untrusted study row of 1 tx family-wide) with about 2,616 FLOOP in accounts but value 0; confirmed
    INFORMATIONAL PQ-19 migration notice. No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed PQ-19 migration notice: every reader-facing claim is backed by a check re-run at the block (permit source lines, approve source lines, the real ERC-1271 selector 0x1626ba7e absent from the runtime code, supply, all-gas builtin ecrecover, precompile address in the deployed code), the project name carries a verified-source check, and value.usd is 0 so whose may stay empty. A migration notice is INFORMATIONAL."
  claims: "2113770935b4e38ee793cf821011244151544c74da84bfeceadbe41d72f435f3"
related: []
---

## What happens

FLOOP holders set a spender's allowance with a permit signature or by calling approve directly. A holder whose account takes real code fails the permit check and loses that path; an EIP-7702 delegation keeps working. About 2,616 FLOOP exist in accounts.

## Evidence

- [permit](https://etherscan.io/address/0xdffdbee20967942487ac2527fe5bdf7963f7ce76#code) recovers the signature with ECDSA and sets the allowance only when the recovered address is the holder named in the call.
- [approve](https://etherscan.io/address/0xdffdbee20967942487ac2527fe5bdf7963f7ce76#code) sets the caller's own allowance by a direct call, with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 42-65) hashes the EIP-712 struct, recovers the signer with ECDSA.recover and, when the recovered address differs from the owner named in the call, reverts; on a match it sets that owner's allowance (line 64). ECDSA.tryRecover (ECDSA.sol, lines 190-193) calls Solidity's builtin ecrecover with no gas argument, so the precompile call forwards all gas; under EIP-8151 ecrecover returns no address when the recovered account has real code, the wrapper reverts, and that holder's permit stops (an EIP-7702 delegation still recovers). approve (ERC20.sol, lines 120-122) sets the caller's allowance with no signature, so the same act stays open by a direct call. The token is not a proxy and not upgradeable, so this code cannot change; the deployed code calls the ecrecover precompile once, and permit's recovery is the only one in the verified source (FloopToken itself adds only minting and burning, which recover nothing).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit compares only the recovered address (lines 59-64), the verified source calls no isValidSignature, and the runtime code holds no ERC-1271 selector.
- Ruled out: a break with nobody migrating: the recovery is Solidity's builtin with no gas argument (ECDSA.sol line 190), so it forwards all gas; nothing fails until a holder's account takes real code.
- Ruled out: a second recovery beside permit's: the verified source's only ecrecover use is permit's, and the deployed code calls the precompile once.
- Ruled out: a proxy or an upgrade path that could change this: the scaffold reads no proxy and upgradeable no.
- Ruled out: that the direct path is not the same act: approve sets the caller's own allowance (ERC20.sol lines 120-122), which is what permit does for the named owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
