---
id: fwaphouseethv3-00000000-signed-shortcut-lost
format: 2
title: FWAP House ETH share holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving its account to real code loses permit; approve stays open, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000000001f24b1ddf746e36417b092cea2b4ac'
  name: FWAPHouseEthV3
  code: verified
  code_url: https://etherscan.io/address/0x00000000001f24b1ddf746e36417b092cea2b4ac#code
  copies: 2
  family: 3ed0ef861678d37578cb10dd71e5cc7a
  upgradeable: 'no'
  admin: '0x3561b02bb427fb5aba9af0ea005b12a49246df21'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Tell share holders whose accounts will take real code to set allowances with approve; an EIP-7702 delegation
  keeps permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0x00000000001f24b1ddf746e36417b092cea2b4ac'
  file: dependencies/solady-0.1.26/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ecrecover precompile, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x00000000001f24b1ddf746e36417b092cea2b4ac'
  file: dependencies/solady-0.1.26/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x00000000001f24b1ddf746e36417b092cea2b4ac'
  file: dependencies/solady-0.1.26/src/tokens/ERC20.sol
  lines:
  - 186
  - 202
  has: mstore(0x00, caller())
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x00000000001f24b1ddf746e36417b092cea2b4ac'
  file: src/FWAPHouseEthV3.sol
  line: 118
  has: function mint(address account, uint256 amount) external onlyHouse {
  says: the house mints shares to depositors' accounts
  for:
  - whose
- id: claim
  source: '0x00000000001f24b1ddf746e36417b092cea2b4ac'
  file: src/FWAPHouseEthV3.sol
  line: 153
  has: if (msg.sender != house && msg.sender != holder) revert Unauthorized();
  says: a holder claims its own rewards
  for:
  - whose
- id: supply
  call: '0x00000000001f24b1ddf746e36417b092cea2b4ac'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: house
  call: '0x00000000003febf72c59cd41408700c5def2fd31'
  fn: SHARE_TOKEN()(address)
  is: '0x00000000001f24b1ddf746e36417b092cea2b4ac'
  says: the live house points back to this share token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-0000001f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FwapHouseEthV3 share token (verified): permit recovers with ecrecover (all gas) and reverts unless
    the result is the owner, no ERC-1271 path, beside a direct approve. Re-rated LOW to INFORMATIONAL, PQ-19: only
    a holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. totalSupply is 0
    at the block, but house() is set and points back to the token and the dossier counts 9 calls in 90 days, so
    it stays an address in use; whose: users from the mint-to-depositor and claimFor lines. Permit2''s default allowance
    is out of scope. Refuter agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks re-run ok; claims match the source or bytecode and node reads; replays, where cited, from the study record"
  claims: "48ac1a0bf94b5eab3c2e6c2187caa9a92ca418ae4c87ff019be3c00c37c75efa"
related: []
---

## What happens

This share token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working. At this block no shares exist.

## Evidence

- [permit](https://etherscan.io/address/0x00000000001f24b1ddf746e36417b092cea2b4ac#code) recovers the signer with ecrecover and reverts unless it equals the owner; approve sets the caller's allowance.

## Reviewer notes

### Mechanism

FWAPHouseEthV3 inherits Solady 0.1.26 ERC20. permit (ERC20.sol line 389 on) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (line 448) and reverts with InvalidPermit unless the recovered address equals owner (line 454); it has no ERC-1271 branch. approve (line 186 on) writes the allowance of caller() (line 202) without a signature. Shares are minted by the house (mint, line 118) to depositors, who claim FWA rewards themselves through claimFor (line 153). At block 26,438,999 house() is 0x0000...3febf72c59cd41408700c5def2fd31, whose SHARE_TOKEN() is this address, and totalSupply() is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the recovery forwards gas() (line 448), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path for holders with real code: permit has none; approve is the direct path for the same act.
- Ruled out: Permit2 allowance: the token gives Permit2 an infinite allowance by default; Permit2's own signature handling is another contract, not this one.
- Ruled out: not in use: house() is set and points back to this token, and the dossier counts 9 calling transactions in the 90 days to the block; supply is 0 at the block but the house can mint again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
