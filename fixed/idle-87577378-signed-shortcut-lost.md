---
id: idle-87577378-signed-shortcut-lost
format: 2
title: IDLE holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x875773784af8135ea0ef43b5a374aad105c5d39e'
  name: Idle
  label: 'Idle.finance: IDLE Token'
  code: verified
  code_url: https://etherscan.io/address/0x875773784af8135ea0ef43b5a374aad105c5d39e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 181
  basis: held
activity:
  txs_90d: 132
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  keep working.
evidence_level: source
checks:
- id: permit-match
  source: '0x875773784af8135ea0ef43b5a374aad105c5d39e'
  file: /home/bugman/Projects/idle-governance/contracts/ERC20Permit.sol
  line: 44
  has: require(owner == _recover(digest, v, r, s), "ERR_INVALID_SIG");
  says: permit requires the recovered address to be the holder before it sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-recover
  source: '0x875773784af8135ea0ef43b5a374aad105c5d39e'
  file: /home/bugman/Projects/idle-governance/contracts/ERC20Permit.sol
  lines:
  - 67
  - 68
  has: address signer = ecrecover(hash, v, r, s);
  says: permit's helper recovers the signer with ecrecover and rejects an empty result
  for:
  - evidence-1
  - what
- id: dbs-recover
  source: '0x875773784af8135ea0ef43b5a374aad105c5d39e'
  file: /home/bugman/Projects/idle-governance/contracts/Idle.sol
  line: 123
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signatory with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dbs-zero
  source: '0x875773784af8135ea0ef43b5a374aad105c5d39e'
  file: /home/bugman/Projects/idle-governance/contracts/Idle.sol
  line: 124
  has: 'require(signatory != address(0), "IDLE::delegateBySig: invalid signature");'
  says: delegateBySig rejects an empty recovery
  for:
  - what
- id: dbs-delegate
  source: '0x875773784af8135ea0ef43b5a374aad105c5d39e'
  file: /home/bugman/Projects/idle-governance/contracts/Idle.sol
  line: 127
  has: return _delegate(signatory, delegatee);
  says: delegateBySig delegates the recovered address's votes
  for:
  - evidence-1
  - what
- id: delegate-direct
  source: '0x875773784af8135ea0ef43b5a374aad105c5d39e'
  file: /home/bugman/Projects/idle-governance/contracts/Idle.sol
  lines:
  - 62
  - 64
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  source: '0x875773784af8135ea0ef43b5a374aad105c5d39e'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 137
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0x875773784af8135ea0ef43b5a374aad105c5d39e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has permit
  for:
  - what
- id: sel-dbs
  selector: '0x875773784af8135ea0ef43b5a374aad105c5d39e'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has delegateBySig
  for:
  - what
- id: sel-approve
  selector: '0x875773784af8135ea0ef43b5a374aad105c5d39e'
  fn: approve(address,uint256)
  says: the runtime code has approve
  for:
  - what
- id: sel-delegate
  selector: '0x875773784af8135ea0ef43b5a374aad105c5d39e'
  fn: delegate(address)
  says: the runtime code has delegate
  for:
  - what
- id: no-1271
  bytecode: '0x875773784af8135ea0ef43b5a374aad105c5d39e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x875773784af8135ea0ef43b5a374aad105c5d39e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0x875773784af8135ea0ef43b5a374aad105c5d39e'
  fn: symbol()(string)
  is: IDLE
  says: the token's symbol is IDLE
  for:
  - what
- id: supply
  call: '0x875773784af8135ea0ef43b5a374aad105c5d39e'
  fn: totalSupply()(uint256)
  is: 13000000000000000000000000
  says: the token has 13,000,000 IDLE in supply at this address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-87577378, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IDLE token: permit and delegateBySig check only ECDSA (no ERC-1271); a holder whose account takes
    real code keeps approve and delegate as direct calls. INFORMATIONAL PQ-19 notice; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig need ecrecover to return the holder (ERC20Permit.sol:44,67; Idle.sol:123-127); approve and delegate stay direct; no 1271 selector; all checks ok"
  claims: "6a1d10e6d5dcd2aefdda4353a20bce2d12af88e7afa77705135347cd709c6096"
related: []
---

## What happens

The IDLE token lets a holder approve a spender by an ECDSA-signed permit or by approve, and delegate its votes by signature or by delegate. A holder whose account takes real code loses both signed ways; an EIP-7702 delegation keeps working.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x875773784af8135ea0ef43b5a374aad105c5d39e#code) recover the signer with ecrecover and act for that address; the code never asks the holder's account.
- [approve and delegate](https://etherscan.io/address/0x875773784af8135ea0ef43b5a374aad105c5d39e#code) act for the caller directly, without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 35-46) builds an EIP-712 digest and requires owner == _recover(digest, v, r, s); _recover (lines 48-71) calls ecrecover and rejects address(0). delegateBySig (Idle.sol, lines 75-128) recovers the signatory with ecrecover, rejects address(0), checks the nonce and expiry, and calls _delegate(signatory, delegatee). Under EIP-8151 ecrecover returns nothing for an account with real code, so both require checks fail for such a holder; an EIP-7702 delegation still recovers. approve (OpenZeppelin ERC20.sol, line 137) sets the caller's allowance and delegate (Idle.sol, line 63) delegates the caller's votes, so the same acts stay open by a direct call. No function calls the holder's account (no isValidSignature selector in the code).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit and delegateBySig have no such branch in the source.
- Ruled out: another signed function left out: the source holds only two ecrecover calls, in _recover (ERC20Permit.sol, line 67) and delegateBySig (Idle.sol, line 123).
- Ruled out: an unused address: totalSupply() is 13,000,000 IDLE at the block and the dossier counts 132 transactions to it in the 90 days before it.
- Ruled out: a proxy: the EIP-1967 implementation slot reads 0 at the block, and the source has no upgrade function.
- Ruled out: something that breaks with nobody migrating: both recoveries use Solidity's ecrecover, which forwards the gas it needs; the scan found no fixed gas amount and the family has no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
