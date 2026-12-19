---
id: sir-1278b112-signed-shortcut-lost
format: 2
title: SIR token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit fails for a holder whose account takes real code; approve by direct call still works, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1278b112943abc025a0df081ee42369414c3a834'
  name: SIR
  code: verified
  code_url: https://etherscan.io/address/0x1278b112943abc025a0df081ee42369414c3a834#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 160
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell SIR holders that permit stops for accounts moving to real code, and that approve by direct call keeps
  working.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1278b112943abc025a0df081ee42369414c3a834'
  file: src/Staker.sol
  line: 203
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the permit with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: owner-match
  source: '0x1278b112943abc025a0df081ee42369414c3a834'
  file: src/Staker.sol
  line: 227
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) revert InvalidSigner();
  says: permit reverts unless the recovered address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1278b112943abc025a0df081ee42369414c3a834'
  file: src/Staker.sol
  lines:
  - 144
  - 145
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1278b112943abc025a0df081ee42369414c3a834'
  has: 1626ba7e
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: claim
  source: '0x1278b112943abc025a0df081ee42369414c3a834'
  file: src/Staker.sol
  line: 352
  has: 'msg.sender.call{value: dividends_}("")'
  says: the ETH the contract holds is paid out to stakers as dividends
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1278b112943abc025a0df081ee42369414c3a834'
  is: '86699909242643977'
  says: the contract holds about 0.0867 ETH
  for:
  - whose
- id: vault
  storage: '0x1278b112943abc025a0df081ee42369414c3a834'
  slot: '0x0'
  is: '0x000000000000000000000000b91ae2c8365fd45030aba84a4666c4db074e53e7'
  says: the token is initialized with its Vault
  for:
  - notes
- id: vault-points
  bytecode: '0xb91ae2c8365fd45030aba84a4666c4db074e53e7'
  has: 1278b112943abc025a0df081ee42369414c3a834
  says: the Vault's code embeds this SIR address
  for:
  - notes
- id: vaults
  call: '0xb91ae2c8365fd45030aba84a4666c4db074e53e7'
  fn: numberOfVaults()(uint48)
  is: '22'
  says: the Vault has 22 vaults
  for:
  - notes
- id: supply
  call: '0x1278b112943abc025a0df081ee42369414c3a834'
  fn: totalSupply()(uint256)
  is: '166033491757723005253'
  says: about 166 million SIR (12 decimals) exist, staked and unstaked
  for:
  - notes
- id: retired-supply
  call: '0x9063ada4f810fdc40a9cd234572dbf64b1e9a8e2'
  fn: totalSupply()(uint256)
  is: '0'
  says: the retired copy has no SIR in existence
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
- who: r-1278b112, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SIR deployment in use (verified): permit (Staker.sol line 227) accepts only the owner''s ECDSA recovery,
    no ERC-1271, deadline its only guard; approve works directly (lines 144-145). Initialized with its Vault (22
    vaults); supply about 166 million SIR (12 decimals; the old ''166 SIR'' was off); 0.0867 ETH paid to stakers.
    The retired copy 0x9063ada4 was removed. PQ-19, INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SIR deployment in use (verified): permit (Staker.sol line 227) accepts only the owner's ECDSA recovery, no ERC-1271, deadline its only guard; approve works directly (lines 144-145). Initialized wit..."
  claims: "790d3fec7f7a6196bc1fa7f23a2f26e9d662eada9ef2003b06101d592aa84e4c"
- who: "skylenet:T-01a260d3-9ae5-755b-8608-cd8613e294f0, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SIR: permit recovers with ecrecover and requires the owner, while approve is direct; the token is in use with its Vault (22 vaults) and 166 million SIR."
  claims: "790d3fec7f7a6196bc1fa7f23a2f26e9d662eada9ef2003b06101d592aa84e4c"
related: []
---

## What happens

The SIR token lets a holder grant an allowance with a permit signed by ECDSA, or by calling approve directly. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1278b112943abc025a0df081ee42369414c3a834#code) recovers the signer with ecrecover and requires it to equal the owner; approve sets the caller's own allowance.

## Reviewer notes

### Mechanism

SIR inherits permit, approve and transferFrom from Staker (Staker.sol); SIR.sol overrides none of them. permit (lines 189-233) checks only the deadline (line 198), recovers the signer with ecrecover (line 203) and reverts unless it equals owner (line 227), then sets the allowance. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts with InvalidSigner for that holder. approve (lines 144-150) sets allowance[msg.sender] with no signature, so the same act stays open by a direct call. The contract is in use at the block: storage slot 0 holds its Vault, 0xb91ae2c8365fd45030aba84a4666c4db074e53e7, whose code embeds this SIR address and which reports 22 vaults; the token's totalSupply is about 166 million SIR (12 decimals), part of it staked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime code does not contain the isValidSignature selector 0x1626ba7e.
- Ruled out: a guard that closes permit: the only check before the recovery is the deadline (line 198); there is no pause, flag or setter on the signed path.
- Ruled out: a retired copy: 0x9063ada4f810fdc40a9cd234572dbf64b1e9a8e2 runs the same 18,319-byte code with totalSupply 0 at the block, its slot 0 pointing to Vault 0x549618c8e4b74f9eb519e459698b2caf53da0453; it was removed as not in use.
- Ruled out: a project name: the verified source has no @author or copyright line naming the team, so project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
