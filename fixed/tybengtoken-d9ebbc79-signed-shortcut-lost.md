---
id: tybengtoken-d9ebbc79-signed-shortcut-lost
format: 2
title: TYBENG holders whose accounts take real code lose gasless permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only permit breaks, and only for a holder that moves to real code; approve by a direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9ebbc7970e26b4eced7323b9331763e8272d011'
  name: TYBENGToken
  code: verified
  code_url: https://etherscan.io/address/0xd9ebbc7970e26b4eced7323b9331763e8272d011#code
  copies: 2
  family: fab02bb2701c88d405ccd687803a5913
  upgradeable: 'no'
  admin: '0xcb94ec31743ac9d53f83e3232a0f62673fc9d340'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Tell holders to approve spenders by a direct call, not permit, once their account takes real code.
evidence_level: source
checks:
- id: permit-entry
  source: '0xd9ebbc7970e26b4eced7323b9331763e8272d011'
  file: '@animoca/ethereum-contracts/contracts/token/ERC20/base/ERC20PermitBase.sol'
  line: 16
  has: function permit(address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s) external override
  says: the token exposes an external permit function
  for:
  - what
- id: recover
  source: '0xd9ebbc7970e26b4eced7323b9331763e8272d011'
  file: '@animoca/ethereum-contracts/contracts/token/ERC20/libraries/ERC20PermitStorage.sol'
  lines:
  - 47
  - 48
  has: 'require(signer == owner, "ERC20: invalid permit");'
  says: permit recovers the signer with ecrecover and requires it to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve-lib
  source: '0xd9ebbc7970e26b4eced7323b9331763e8272d011'
  file: '@animoca/ethereum-contracts/contracts/token/ERC20/libraries/ERC20PermitStorage.sol'
  line: 50
  has: ERC20Storage.layout().approve(owner, spender, value);
  says: a valid permit approves a spender over the owner's own tokens
  for:
  - whose
- id: approve
  source: '0xd9ebbc7970e26b4eced7323b9331763e8272d011'
  file: '@animoca/ethereum-contracts/contracts/token/ERC20/base/ERC20Base.sol'
  lines:
  - 16
  - 17
  has: ERC20Storage.layout().approve(_msgSender(), spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-sel
  selector: '0xd9ebbc7970e26b4eced7323b9331763e8272d011'
  fn: approve(address,uint256)
  says: approve is in the runtime code
  for:
  - evidence-2
- id: no1271
  selector: '0xd9ebbc7970e26b4eced7323b9331763e8272d011'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271oz
  bytecode: '0xd9ebbc7970e26b4eced7323b9331763e8272d011'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is not in the code either
  for:
  - evidence-1
  - what
- id: supply
  call: '0xd9ebbc7970e26b4eced7323b9331763e8272d011'
  fn: totalSupply()(uint256)
  is: '2060000000000000000000000000'
  says: the token has a non-zero supply in its holders' accounts
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d9ebbc79, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TYBENG token (verified): permit checks the holder''s signature with ecrecover only (ERC20PermitStorage.sol
    lines 47-48), with no ERC-1271 selector in either form and all gas forwarded, beside a direct approve (ERC20Base.sol
    lines 16-17). A holder whose account takes real code loses only permit: a migration notice under PQ-19, INFORMATIONAL
    (re-rated from the study''s LOW). The meta-transaction path trusts only registered forwarders and recovers no
    signature. The refuter agreed on every part; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover==owner with no 1271 fallback (ERC20PermitStorage.sol:47-48); approve sets _msgSender()'s allowance directly (ERC20Base.sol:16-17); both 1271 selectors absent"
  claims: "e523ea88501259387160fa8e5d5c760cb408e7db59514e9bff372e235c67b9a1"
related: []
---

## What happens

The TYBENG token lets a holder approve a spender with a signed permit, checked with ecrecover against the holder's address. Once a holder's account takes real code, its permits fail; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0xd9ebbc7970e26b4eced7323b9331763e8272d011#code) recovers the signer with ecrecover and requires it to equal the owner, with no ERC-1271 fallback.
- [approve](https://etherscan.io/address/0xd9ebbc7970e26b4eced7323b9331763e8272d011#code) sets the same allowance for the caller without any signature.

## Reviewer notes

### Mechanism

permit (ERC20PermitBase.sol line 16) calls ERC20PermitStorage.permit (lines 41-51): it checks the deadline, builds the EIP-712 hash with the owner's nonce, recovers the signer with ecrecover (line 47), requires signer == owner (line 48), then approves owner -> spender. Under EIP-8151 ecrecover returns zero for an owner whose account has real code, so the require fails. approve (ERC20Base.sol lines 16-19) and increaseAllowance set the allowance for _msgSender() with no signature, so a holder with real code can still approve by calling directly. The token is not upgradeable; it holds no ETH or priced tokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 41-51), and neither 0x1626ba7e nor 0x0b135d3f appears in the runtime code.
- Ruled out: a signature check in the meta-transaction path: _msgSender trusts a forwarder approved in the forwarder registry; this token recovers no signature there.
- Ruled out: a break with nobody migrating: the recovery forwards all gas (plain ecrecover) and the dossier lists no failing replay.
- Ruled out: another copy of this code exists (the family has 2 addresses); this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
