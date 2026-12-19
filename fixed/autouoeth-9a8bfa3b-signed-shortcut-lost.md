---
id: autouoeth-9a8bfa3b-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve still works by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a8bfa3b63d06c849305eb6ebd22934143c97841'
  name: AutoUoEth
  code: verified
  code_url: https://etherscan.io/address/0x9a8bfa3b63d06c849305eb6ebd22934143c97841#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3aaf155528f4bb417f2fe2ff22728a3f542c6998'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell share holders whose accounts take real code to approve by a direct call instead of permit.
evidence_level: source
checks:
- id: vault
  source: '0x9a8bfa3b63d06c849305eb6ebd22934143c97841'
  file: contracts/AutoUoEth.sol
  line: 19
  has: contract AutoUoEth is Ownable2Step, ERC4626 {
  says: the contract is an ERC-4626 vault whose shares are its own ERC-20
  for:
  - what
- id: recover
  source: '0x9a8bfa3b63d06c849305eb6ebd22934143c97841'
  file: https://github.com/transmissions11/solmate/blob/main/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-match
  source: '0x9a8bfa3b63d06c849305eb6ebd22934143c97841'
  file: https://github.com/transmissions11/solmate/blob/main/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the share holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x9a8bfa3b63d06c849305eb6ebd22934143c97841'
  file: https://github.com/transmissions11/solmate/blob/main/src/tokens/ERC20.sol
  line: 125
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: permit checks the deadline given by the caller
  for:
  - what
- id: nonce
  source: '0x9a8bfa3b63d06c849305eb6ebd22934143c97841'
  file: https://github.com/transmissions11/solmate/blob/main/src/tokens/ERC20.sol
  line: 143
  has: nonces[owner]++,
  says: permit uses and advances the holder's own nonce
  for:
  - what
- id: approve
  source: '0x9a8bfa3b63d06c849305eb6ebd22934143c97841'
  file: https://github.com/transmissions11/solmate/blob/main/src/tokens/ERC20.sol
  lines:
  - 68
  - 74
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the same allowance by a direct call from the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sel
  selector: '0x9a8bfa3b63d06c849305eb6ebd22934143c97841'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: approve-sel
  selector: '0x9a8bfa3b63d06c849305eb6ebd22934143c97841'
  fn: approve(address,uint256)
  says: the deployed code has approve
  for:
  - what
- id: no-1271
  bytecode: '0x9a8bfa3b63d06c849305eb6ebd22934143c97841'
  has: 1626ba7e
  absent: true
  says: the code never asks an ERC-1271 signer
  for:
  - what
- id: no-1271-shifted
  bytecode: '0x9a8bfa3b63d06c849305eb6ebd22934143c97841'
  has: 2c4d74fc
  absent: true
  says: nor the one-bit-shifted ERC-1271 selector some compilers emit
  for:
  - what
- id: no-upgrade
  selector: '0x9a8bfa3b63d06c849305eb6ebd22934143c97841'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: supply
  call: '0x9a8bfa3b63d06c849305eb6ebd22934143c97841'
  fn: totalSupply()(uint256)
  is: 0
  says: no vault shares exist at the block
  for:
  - what
- id: uoeth
  call: '0x9a8bfa3b63d06c849305eb6ebd22934143c97841'
  fn: uoEth()(address)
  is: '0x49fb4b1a4f1f7e25695c7d311108ed8107656f36'
  says: the owner has wired the vault to a staking contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9a8bfa3b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Vault share holders whose accounts take
    real code lose permit. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner (ERC20.sol:130,154); approve sets the same allowance directly (68-74); AutoUoEth overrides neither; no 1271; totalSupply 0 read"
  claims: "7656195fffb21305434be27f466691fd84ff296619ac9a81a9e0e7f5ba036da4"
related: []
---

## What happens

This vault issues ERC-4626 shares that accept approvals signed with ECDSA (permit), which nothing pauses. A holder whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working, and approve still works by a direct call. No shares exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0x9a8bfa3b63d06c849305eb6ebd22934143c97841#code) recovers the signer with ecrecover and requires the owner; approve sets the same allowance by a direct call.

## Reviewer notes

### Mechanism

AutoUoEth (contracts/AutoUoEth.sol line 19) is a solmate ERC4626 vault whose shares are a solmate ERC20. permit (ERC20.sol lines 116-160) requires deadline >= block.timestamp (line 125), recovers the signer with ecrecover over the EIP-712 Permit hash with nonces[owner]++ (lines 130-152), requires the recovered address to be non-zero and equal to owner (line 154) and sets allowance[owner][spender] (line 156). approve (lines 68-74) sets allowance[msg.sender][spender] by a direct call. AutoUoEth overrides transfer and transferFrom only (lines 228-250); it does not override permit or approve. The allowance is what withdraw and redeem spend for a caller other than the owner (ERC4626.sol lines 80-84, 100-104). Under EIP-8151 a holder whose account has real code recovers to nothing, so permit reverts for it; approve keeps working. permit has no pause, phase or owner switch; its guards are the caller's deadline and the holder's own nonce. At the block totalSupply is 0, so no holder is affected yet; permit stays live for any future holder. uoEth is set to 0x49fb4b1a4f1f7e25695c7d311108ed8107656f36, so the owner did configure the vault.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20.sol lines 130-154), and the runtime code holds neither 0x1626ba7e nor its one-bit-shifted form.
- Ruled out: an owner switch that closes or reopens permit: the owner-only setters (AutoUoEth.sol lines 75-105) set uoEth, the penalty, the fee and the platform, none of which permit reads.
- Ruled out: an upgrade that changes permit: the code has no upgradeTo and the address is not a proxy.
- Ruled out: an implementation never used alone: the contract is set up by its constructor (lines 59-69) with no initializer, so it is a standalone vault, not code behind a proxy.
- Ruled out: a rated issue: no gas amount is fixed for the recovery (ecrecover in Solidity forwards all gas), and no signature is checked later on chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
