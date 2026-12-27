---
id: susdtoken-d12feb66-signed-shortcut-lost
format: 2
title: Staked DUSD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit but keeps approve by a direct call; nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd12feb665be1557a159bc0ace37db2f6a40b7308'
  name: sUSDToken
  code: verified
  code_url: https://etherscan.io/address/0xd12feb665be1557a159bc0ace37db2f6a40b7308#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcbfd84a84466c06c4faaf1510e2750ceb66827bd'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve by a direct call, not permit, once their accounts take real code; an EIP-7702
  delegation keeps permit.
evidence_level: source
checks:
- id: recover
  source: '0xd12feb665be1557a159bc0ace37db2f6a40b7308'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit hash with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xd12feb665be1557a159bc0ace37db2f6a40b7308'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 60
  - 64
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered signer is the owner, then sets the allowance
  for:
  - evidence-1
  - what
- id: approve
  source: '0xd12feb665be1557a159bc0ace37db2f6a40b7308'
  file: node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 124
  has: address owner = _msgSender();
  says: approve sets an allowance for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0xd12feb665be1557a159bc0ace37db2f6a40b7308'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry point
  for:
  - action
  - evidence-1
  - what
- id: mint
  source: '0xd12feb665be1557a159bc0ace37db2f6a40b7308'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC4626.sol
  line: 248
  has: _mint(receiver, shares);
  says: vault shares are minted to the depositors' chosen receivers
  for:
  - whose
- id: name
  call: '0xd12feb665be1557a159bc0ace37db2f6a40b7308'
  fn: name()(string)
  is: Staked DUSD
  says: the token's name is Staked DUSD
  for:
  - what
- id: supply
  call: '0xd12feb665be1557a159bc0ace37db2f6a40b7308'
  fn: totalSupply()(uint256)
  is: 0
  says: no vault shares exist at the block
  for:
  - what
- id: bal
  call: '0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd12feb665be1557a159bc0ace37db2f6a40b7308'
  is: 0
  says: the vault holds no DUSD, its asset
  for:
  - what
- id: silobal
  call: '0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1e143ed0c4ff05faac076460a3bdb3103ba1e361'
  is: 0
  says: the vault's cooldown silo holds no DUSD
  for:
  - what
- id: asset
  call: '0xd12feb665be1557a159bc0ace37db2f6a40b7308'
  fn: asset()(address)
  is: '0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a'
  says: the vault's asset is the DUSD token
  for:
  - what
- id: silo
  call: '0xd12feb665be1557a159bc0ace37db2f6a40b7308'
  fn: silo()(address)
  is: '0x1e143ed0c4ff05faac076460a3bdb3103ba1e361'
  says: the vault's cooldown silo address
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
- who: r-d12feb66, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: permit is ECDSA-only and approve stays open; the vault is empty at the block'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the share's permit is ECDSA-only; approve stays open; no shares and no DUSD at the block: PQ-19, INFORMATIONAL."
  claims: "80222c1aa0debfe862c00acbd97164438e6010bf4fd9c6ae1f13f637eadcc799"
related: []
---

## What happens

Staked DUSD is a vault share token whose permit sets an allowance when an ECDSA signature recovers to the holder. A holder whose account takes real code loses permit and keeps approve by a direct call. At this block no shares exist and the vault holds no DUSD.

## Evidence

- [permit](https://etherscan.io/address/0xd12feb665be1557a159bc0ace37db2f6a40b7308#code) recovers the signer with ECDSA and requires it to equal the owner; the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0xd12feb665be1557a159bc0ace37db2f6a40b7308#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

sUSDToken inherits OpenZeppelin ERC20Permit. permit (ERC20Permit.sol lines 42-65) builds the EIP-712 hash, calls ECDSA.recover (line 59), reverts unless the recovered address equals owner (line 60), then calls _approve(owner, spender, value). ECDSA.recover uses the ecrecover precompile (ECDSA.sol line 148). approve (ERC20.sol lines 120-124) sets the same allowance for msg.sender with no signature, so the act stays open by a direct call. Shares are minted to the depositor's receiver (ERC4626.sol line 248). At block 26,438,999: totalSupply is 0, the vault and its silo hold 0 DUSD, paused() is false, cooldownDuration is 0, and DEFAULT_ADMIN_ROLE is held by 0xcbfd84a84466c06c4faaf1510e2750ceb66827bd, an account with no code and nonce 42.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none, and the selector isValidSignature(bytes32,bytes) is absent from the runtime code.
- Ruled out: a locked exit: withdraw, redeem and unstake take no signature (sUSDToken.sol lines 272-314); nothing depends on permit to leave.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover as a Solidity builtin, forwarding all gas, so nothing breaks with nobody migrating.
- Ruled out: not in use: the address is the deployed vault itself (not an implementation behind a proxy) and is not paused, though no shares exist at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
