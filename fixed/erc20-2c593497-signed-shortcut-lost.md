---
id: erc20-2c593497-signed-shortcut-lost
format: 2
title: Token holders lose signed permits once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve stays open, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2c593497d5e2959409f08269a2ed45da59c30976'
  name: ERC20
  code: verified
  code_url: https://etherscan.io/address/0x2c593497d5e2959409f08269a2ed45da59c30976#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not a permit, once their accounts take real
  code.
evidence_level: bytecode
checks:
- id: code
  code: '0x2c593497d5e2959409f08269a2ed45da59c30976'
  is: contract
  bytes: 2716
  says: the address holds 2,716 bytes of contract code at the block
  for:
  - notes
- id: permit-sel
  selector: '0x2c593497d5e2959409f08269a2ed45da59c30976'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x2c593497d5e2959409f08269a2ed45da59c30976'
  fn: approve(address,uint256)
  says: the code dispatches approve
  for:
  - action
  - evidence-2
  - what
- id: recover
  bytecode: '0x2c593497d5e2959409f08269a2ed45da59c30976'
  has: 5afa15801561071957
  says: permit calls the ecrecover precompile with all remaining gas and reverts if the call fails
  for:
  - evidence-1
  - what
- id: permit-owner
  bytecode: '0x2c593497d5e2959409f08269a2ed45da59c30976'
  has: 8873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: permit compares the recovered address with the owner argument before setting the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  bytecode: '0x2c593497d5e2959409f08269a2ed45da59c30976'
  has: 6103c133848461083256
  says: approve sets the allowance with the caller as owner, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x2c593497d5e2959409f08269a2ed45da59c30976'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - notes
- id: no-upgrade
  selector: '0x2c593497d5e2959409f08269a2ed45da59c30976'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: name
  source: '0x2c593497d5e2959409f08269a2ed45da59c30976'
  file: contracts/ERC.sol
  line: 18
  has: contract ERC20 {
  says: the verified source declares the contract ERC20
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2c593497, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC20 (a test token): permit requires the recovered owner, with no ERC-1271 path, beside approve
    for the caller. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; a candidate. The refuter agreed;
    the reader then added the contract name from source verified since the review began.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the recovered owner (recover, permit-owner); approve direct (approve-direct); no ERC-1271 (no-1271); not upgradeable (no-upgrade); name backed (name)"
  claims: "10749fd1599fd6b2d80b8e8c161243ab1fdfb403cc130a20d55f7703f6053d9d"
related: []
---

## What happens

This ERC-20 token lets a holder approve a spender by an ECDSA-signed permit or by calling approve directly. Permit accepts only a signature that recovers to the holder named in the call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x2c593497d5e2959409f08269a2ed45da59c30976#code) has permit, which recovers the signer with ecrecover and requires it to equal the holder.
- The same [code](https://etherscan.io/address/0x2c593497d5e2959409f08269a2ed45da59c30976#code) has approve, which sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Unverified code (2,716 bytes, solc 0.6.6 metadata), laid out as the Uniswap V2 ERC-20 with permit. permit (0xd505accf, entry 0x0549) reverts EXPIRED when the deadline has passed, increments nonces[owner], builds the EIP-712 digest from the stored DOMAIN_SEPARATOR (slot 3) and the PERMIT_TYPEHASH, and STATICCALLs precompile 0x01 with all remaining gas (0x0707 GAS STATICCALL). It reverts INVALID_SIGNATURE unless the recovered address is non-zero and equals the owner argument (0x0765-0x0793), then calls the internal _approve(owner, spender, value) at 0x0832. approve (0x095ea7b3) calls the same _approve with CALLER as owner (0x03b7). The only guards on the signed path are the deadline, the nonce and the owner match; the code has no pause flag, owner role or setter.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to 0x01 forwards GAS (bytes 5afa15801561071957).
- Ruled out: an ERC-1271 path for holders with code: the bytes 1626ba7e are absent, so the signed path never asks the account.
- Ruled out: a signature another party holds and acts on later: permit sets the allowance in the same call and consumes the nonce, so it is a signed shortcut, not a recheck.
- Ruled out: an upgrade or admin path: no upgradeTo(address) and no owner() selector in the dispatcher; the dispatcher lists only the 13 ERC-20 and permit functions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
