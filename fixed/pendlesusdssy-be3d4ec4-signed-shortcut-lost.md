---
id: pendlesusdssy-be3d4ec4-signed-shortcut-lost
format: 2
title: SY-sUSDS permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe3d4ec488a0a042bb86f9176c24f8cd54018ba7'
  name: PendleSUSDSSY
  project: pendle
  label: 'Pendle: SY-sUSDS Token'
  code: verified
  code_url: https://etherscan.io/address/0xbe3d4ec488a0a042bb86f9176c24f8cd54018ba7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 64105804
  whose: users
  basis: held
activity:
  txs_90d: 3290
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0xbe3d4ec488a0a042bb86f9176c24f8cd54018ba7'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 49
  - 50
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xbe3d4ec488a0a042bb86f9176c24f8cd54018ba7'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 52
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xbe3d4ec488a0a042bb86f9176c24f8cd54018ba7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result reverts
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0xbe3d4ec488a0a042bb86f9176c24f8cd54018ba7'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 131
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-mint
  source: '0xbe3d4ec488a0a042bb86f9176c24f8cd54018ba7'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 47
  - 52
  has: _mint(receiver, amountSharesOut);
  says: deposits take the depositor's tokens and mint shares to the receiver
  for:
  - what
  - whose
- id: supply
  call: '0xbe3d4ec488a0a042bb86f9176c24f8cd54018ba7'
  fn: totalSupply()(uint256)
  is: '57406377161488906563155549'
  says: the shares outstanding at the block
  for:
  - whose
- id: backing
  call: '0xa3931d71877c0e7a3148cb7eb4463524fec27fbd'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbe3d4ec488a0a042bb86f9176c24f8cd54018ba7'
  is: '57406377161488906563155549'
  says: 'the sUSDS held equals the shares outstanding: it backs the holders'' shares'
  for:
  - whose
- id: not-paused
  call: '0xbe3d4ec488a0a042bb86f9176c24f8cd54018ba7'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: no-1271
  bytecode: '0xbe3d4ec488a0a042bb86f9176c24f8cd54018ba7'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: permit-sel
  selector: '0xbe3d4ec488a0a042bb86f9176c24f8cd54018ba7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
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
- who: r-be3d4ec4, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY-sUSDS token (verified, not upgradeable): permit (PendleERC20Permit lines 49-50) requires
    ECDSA.recover == owner with no ERC-1271 path; approve sets the same allowance from the caller with no signature,
    and the pause does not block approve. Re-rated LOW -> INFORMATIONAL PQ-19 migration notice: only a holder that
    moves its own account to real code loses permit, the direct approve stays open, nothing locks; an EIP-7702 delegation
    keeps permit. The 57,406,377 sUSDS held equal the shares outstanding: users'' funds. Action: holders with real
    code call approve directly. Refuter agreed with no objection; reader read the sheet, no correction.'
related: []
---

## What happens

This Pendle token wraps sUSDS and lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xbe3d4ec488a0a042bb86f9176c24f8cd54018ba7#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol lines 34-53) hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol line 139; a zero result reverts) and requires it to equal the owner named in the call, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; a 7702 delegation still recovers. approve (PendleERC20.sol lines 129-133) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. The token is SY Savings USDS: deposit (SYBase.sol 38-54) takes DAI, USDS or sUSDS and mints shares to the receiver; at the block its supply equals the sUSDS it holds, 57,406,377 sUSDS.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas, and the scan found no constant gas on the call.
- Ruled out: a pause that closes permit or approve: neither is gated by whenNotPaused (only token transfers are), and paused() is false at the block.
- Ruled out: a proxy or upgrade: the tool reads no proxy and the address is not upgradeable; the notice is about this address alone (one copy).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
