---
id: saeth-f1617882-signed-shortcut-lost
format: 2
title: saETH holders and depositors lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder or depositor loses only the signed ways, and only by moving the account to real code; the
  direct calls remain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf1617882a71467534d14eee865922de1395c9e89'
  name: saETH
  project: aspida
  code: verified
  code_url: https://etherscan.io/address/0xc69809947e6edaf21ff7f2e3784727a15a09de3d#code
  proxy_of: '0xc69809947e6edaf21ff7f2e3784727a15a09de3d'
  copies: 1
  upgradeable: 'yes'
  admin: '0xff39f76ebde476343a60fb19501d8fef982c87a6'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders and depositors that permit stops once their account takes real code; the direct approve and
  deposit calls keep working.
evidence_level: source
checks:
- id: permit-source
  source: '0xc69809947e6edaf21ff7f2e3784727a15a09de3d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: 'address signer = ECDSAUpgradeable.recover(hash, v, r, s); require(signer == owner, "ERC20Permit: invalid
    signature");'
  says: the vault's permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - evidence-1
  - what
- id: ecrecover-call
  source: '0xc69809947e6edaf21ff7f2e3784727a15a09de3d'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a direct call of the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc69809947e6edaf21ff7f2e3784727a15a09de3d'
  has: 1626ba7e
  absent: true
  says: the vault's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xc69809947e6edaf21ff7f2e3784727a15a09de3d'
  has: 20c13b0b
  absent: true
  says: the vault's code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0xc69809947e6edaf21ff7f2e3784727a15a09de3d'
  fn: approve(address,uint256)
  says: the vault's code has a direct approve
  for:
  - action
  - evidence-3
  - justification
  - what
- id: deposit-fn
  selector: '0xc69809947e6edaf21ff7f2e3784727a15a09de3d'
  fn: deposit(uint256,address)
  says: the vault's code has a direct deposit
  for:
  - action
  - evidence-3
  - what
- id: dwp-source
  source: '0xc69809947e6edaf21ff7f2e3784727a15a09de3d'
  file: contracts/saETH.sol
  lines:
  - 276
  - 287
  has: IaETH(asset()).permit(msg.sender, address(this), _amount, _deadline, _v, _r, _s);
  says: depositWithPermit asks the asset token for the depositor's permit before depositing
  for:
  - evidence-2
  - what
- id: asset
  call: '0xf1617882a71467534d14eee865922de1395c9e89'
  fn: asset()(address)
  is: '0xfc87753df5ef5c368b5fba8d4c5043b77e8c5b39'
  says: the permit in depositWithPermit is asked of the vault's asset token
  for:
  - evidence-2
  - what
- id: asset-symbol
  call: '0xfc87753df5ef5c368b5fba8d4c5043b77e8c5b39'
  fn: symbol()(string)
  is: aETH
  says: the asset token is aETH
  for:
  - what
- id: aeth-impl
  storage: '0xfc87753df5ef5c368b5fba8d4c5043b77e8c5b39'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005f898dc62d699ecbed578e4a9bef46009ea8424b'
  says: the aETH token's code is the implementation this storage slot names
  for:
  - evidence-2
- id: aeth-permit-source
  source: '0x5f898dc62d699ecbed578e4a9bef46009ea8424b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: 'address signer = ECDSAUpgradeable.recover(hash, v, r, s); require(signer == owner, "ERC20Permit: invalid
    signature");'
  says: the aETH token's permit recovers with ECDSA and requires the signer to be the owner
  for:
  - evidence-2
- id: aeth-no-1271
  bytecode: '0x5f898dc62d699ecbed578e4a9bef46009ea8424b'
  has: 1626ba7e
  absent: true
  says: the aETH token's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: aeth-no-1271-legacy
  bytecode: '0x5f898dc62d699ecbed578e4a9bef46009ea8424b'
  has: 20c13b0b
  absent: true
  says: the aETH token's code holds no legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: supply
  call: '0xf1617882a71467534d14eee865922de1395c9e89'
  fn: totalSupply()(uint256)
  is: 1101091443521798016
  says: 'the vault token has a supply at this address: it is in use here'
  for:
  - whose
- id: asset-bal
  call: '0xfc87753df5ef5c368b5fba8d4c5043b77e8c5b39'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf1617882a71467534d14eee865922de1395c9e89'
  is: 1154869243543966248
  says: the vault holds aETH, the deposits its share holders can redeem
  for:
  - whose
- id: paused
  call: '0xf1617882a71467534d14eee865922de1395c9e89'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block, so the direct calls work today
  for:
  - notes
- id: team
  source: '0xc69809947e6edaf21ff7f2e3784727a15a09de3d'
  file: contracts/saETH.sol
  line: 14
  has: '@title Aspida''s vault token for staked aETH'
  says: 'the verified source names the team: Aspida''s vault token'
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
- who: r-f1617882, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — the in-use saETH proxy''s permit and depositWithPermit recover with
    plain ecrecover and neither token carries an ERC-1271 selector, while approve and deposit stay direct; supply
    1.101e18 with 1.1548 aETH backing redeemable shares, so users'' deposits sit behind the signed path but nothing
    locks (direct paths remain). This is the family''s PQ-19 row, redirected from the implementation row settled
    removed (initializers disabled there).'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 17 checks re-ran clean at the block, read through the proxy as the rules require: the EIP-1967 slot names the implementation, permit on both tokens recovers with plain ECDSA and neither carries an ERC-1271 selector, deposit and approve stay direct, the vault holds 1.1548 aETH of redeemable user deposits behind a 1.101e18 supply, and the Aspida project claim carries the verified-source title check."
  claims: "4fb80d5a2c12cefc3e127427c9f5f9330a7d724565b399c25104350af4650f05"
related: []
---

## What happens

The saETH vault token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A depositor can also bring aETH in by permit instead of an approval. An account that takes real code loses the permit ways and keeps the direct calls; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc69809947e6edaf21ff7f2e3784727a15a09de3d#code) recovers the signer with ECDSA and requires it to equal the holder, with no ERC-1271 fallback in the code.
- [depositWithPermit](https://etherscan.io/address/0xc69809947e6edaf21ff7f2e3784727a15a09de3d#code) asks the aETH token for the depositor's permit, and the aETH token checks that signature with ECDSA too.
- [approve and deposit](https://etherscan.io/address/0xc69809947e6edaf21ff7f2e3784727a15a09de3d#code) work by direct calls that need no signature.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol, lines 56-75) builds the EIP-712 digest and recovers the signer with ECDSAUpgradeable.recover; the library calls the ecrecover precompile directly (ECDSAUpgradeable.sol, line 139) and the permit requires the recovered address to equal the owner (line 72) before setting the allowance. No branch asks the owner's account, and the code holds neither ERC-1271 selector. approve (ERC20Upgradeable.sol, line 141) and transfer (line 118) work without a signature. depositWithPermit (saETH.sol, lines 276-287) asks the asset token for a permit from msg.sender (line 286) before depositing. That token is aETH, a proxy whose implementation carries the same OpenZeppelin permit: it recovers with ECDSA (ERC20PermitUpgradeable.sol, lines 71-72 of its verified source) and holds no ERC-1271 selector. Under EIP-8151 the precompile returns nothing for an account with real code, so both permits refuse that account, and a 7702 delegation still recovers. The vault is not paused at the block, and approve and deposit are open to any caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for accounts with code: the permits only compare the recovered address with the holder, and neither isValidSignature selector is in the vault's or aETH's code.
- Ruled out: Another signed function: the only recovery in either token's verified source is the permit's ECDSA library.
- Ruled out: A closed path: the vault is not paused at the block (paused() is false), and approve, deposit and transfer are open.
- Ruled out: An unused address: the token has a supply of 1,101,091,443,521,798,016 base units at the block and the vault holds 1,154,869,243,543,966,248 base units of aETH.
- Ruled out: A fixed gas amount: both recoveries are plain ecrecover calls that run with the gas left, not assembly with a stipend, so no call fails for everyone on activation day.
- Ruled out: A replay: the study's tables hold no replay for this family, and the card cites none.
- Ruled out: The $0 the header counts covers ETH and priced tokens only: aETH is unpriced, so the vault's deposits of it are not in that figure.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
