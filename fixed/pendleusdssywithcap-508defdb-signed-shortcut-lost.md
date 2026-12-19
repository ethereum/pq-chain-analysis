---
id: pendleusdssywithcap-508defdb-signed-shortcut-lost
format: 2
title: SY-USDS holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x508defdb5dd2adeefe36f58fdcd75d6efa36697b'
  name: PendleUSDSSYWithCap
  label: 'Pendle: SY-USDS Token'
  code: verified
  code_url: https://etherscan.io/address/0x6bcfb216cee6241640c51ce035161b05fc9eaa13#code
  proxy_of: '0x6bcfb216cee6241640c51ce035161b05fc9eaa13'
  copies: 2
  family: 71c3a38adeb2d3761ed962d149e0d7a7
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 55463
  whose: users
  basis: held
activity:
  txs_90d: 35
impact: liveness
action: Tell SY-USDS holders whose accounts will take real code to call approve instead of signing permits; an EIP-7702
  delegation keeps permit.
evidence_level: source
checks:
- id: symbol
  call: '0x508defdb5dd2adeefe36f58fdcd75d6efa36697b'
  fn: symbol()(string)
  is: SY-USDS
  says: the token at this address is SY-USDS and is initialized
  for:
  - what
- id: supply
  call: '0x508defdb5dd2adeefe36f58fdcd75d6efa36697b'
  fn: totalSupply()(uint256)
  is: '55463856261461242084593'
  says: 55,463.86 SY-USDS are in supply, held by users
  for:
  - what
  - whose
- id: paused
  call: '0x508defdb5dd2adeefe36f58fdcd75d6efa36697b'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: impl
  storage: '0x508defdb5dd2adeefe36f58fdcd75d6efa36697b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006bcfb216cee6241640c51ce035161b05fc9eaa13'
  says: the proxy runs PendleUSDSSYWithCap 0x6bcfb216
  for:
  - what
- id: permit
  source: '0x6bcfb216cee6241640c51ce035161b05fc9eaa13'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer and reverts unless it equals the holder named in the call, then sets that holder's
    allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x6bcfb216cee6241640c51ce035161b05fc9eaa13'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x6bcfb216cee6241640c51ce035161b05fc9eaa13'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 148
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0x6bcfb216cee6241640c51ce035161b05fc9eaa13'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running implementation has permit
  for:
  - what
- id: sel-approve
  selector: '0x6bcfb216cee6241640c51ce035161b05fc9eaa13'
  fn: approve(address,uint256)
  says: the running implementation has approve
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x6bcfb216cee6241640c51ce035161b05fc9eaa13'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x6bcfb216cee6241640c51ce035161b05fc9eaa13'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-508defdb, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle''s SY-USDS (upgradeable proxy): permit accepts only an ECDSA signature recovered to the
    holder named in the call, approve sets the caller''s own allowance with no signature; the token is unpaused
    and in use, and its USDS backing equals the SY supply (users'' funds). A holder whose account takes real code
    loses only permit: a migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL. No ERC-1271 path.
    The project slug stays empty: no check here names the team. The refuter agreed. Read by the reader against the
    sheet; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (PendleERC20PermitUpg.sol:51-54) requires ECDSA.recover == owner with no ERC-1271 path; approve (PendleERC20Upg.sol:144-148), not overridden, sets the caller's allowance."
  claims: "c209f6f17c1da4a1c590e871f7df71758982927bb9eb03f3b40749e511dc0be1"
related: []
---

## What happens

The SY-USDS token lets a holder approve a spender by signed permit, which accepts only an ECDSA signature that recovers to the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve works for all. The token is unpaused and in use.

## Evidence

- [permit](https://etherscan.io/address/0x6bcfb216cee6241640c51ce035161b05fc9eaa13#code) recovers the signer with ecrecover and reverts unless it equals the holder named in the call.
- [approve](https://etherscan.io/address/0x6bcfb216cee6241640c51ce035161b05fc9eaa13#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20PermitUpg.sol lines 36-55) builds the EIP-712 permit hash, recovers the signer with OpenZeppelin ECDSA.recover (plain ecrecover, ECDSA.sol line 139, no fixed gas), requires signer == owner and calls _approve. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so the require fails. approve (PendleERC20Upg.sol lines 144-148) sets msg.sender's allowance with no signature. No ERC-1271 path exists in the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover calls ecrecover with all gas (ECDSA.sol line 139).
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the implementation's bytecode.
- Ruled out: dormancy: paused() is false at the block and the dossier counts 35 calls in the 90 days to it (last block 26,434,691); totalSupply is 55,463.86 SY-USDS.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
