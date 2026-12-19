---
id: aloepoolcapped-759704b2-signed-shortcut-lost
format: 2
title: Aloe V1 vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x759704b23a25bc8cdb90859d9d99fe45a58031a4'
  name: AloePoolCapped
  code: verified
  code_url: https://etherscan.io/address/0x759704b23a25bc8cdb90859d9d99fe45a58031a4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x759704b23a25bc8cdb90859d9d99fe45a58031a4'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 57
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x759704b23a25bc8cdb90859d9d99fe45a58031a4'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 58
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x759704b23a25bc8cdb90859d9d99fe45a58031a4'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 130
  - 131
  has: _approve(_msgSender(), spender, amount);
  says: approve is a direct call that sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  source: '0x759704b23a25bc8cdb90859d9d99fe45a58031a4'
  file: contracts/AloePoolERC20.sol
  line: 7
  has: ERC20("Aloe V1", "ALOE-V1")
  says: the vault's share token is named Aloe V1
  for:
  - what
- id: mint
  source: '0x759704b23a25bc8cdb90859d9d99fe45a58031a4'
  file: contracts/AloePool.sol
  line: 206
  has: _mint(msg.sender, shares);
  says: shares are minted to the depositor, so they belong to users
  for:
  - notes
- id: permit-fn
  selector: '0x759704b23a25bc8cdb90859d9d99fe45a58031a4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x759704b23a25bc8cdb90859d9d99fe45a58031a4'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x759704b23a25bc8cdb90859d9d99fe45a58031a4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x759704b23a25bc8cdb90859d9d99fe45a58031a4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x759704b23a25bc8cdb90859d9d99fe45a58031a4'
  fn: totalSupply()(uint256)
  is: '0'
  says: no vault shares are in issue at the block
  for:
  - what
- id: code-here-notes
  code: '0x759704b23a25bc8cdb90859d9d99fe45a58031a4'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-759704b2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. AloePoolCapped (verified); no shares at the block, so whose empty. Refuter agreed; card check ran on the
    final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (draft-ERC20Permit.sol:57-58), deadline its only guard; approve (ERC20.sol:130-131) is the direct path; no 1271; supply 0 read"
  claims: "d1f81053bfa3faa4699c3eda26295dc84ab96187f374cd4fa16e9da73aa7cdeb"
related: []
---

## What happens

The Aloe V1 vault lets a share holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No vault shares are in issue, so no holder has a permit to lose today.

## Evidence

- [permit](https://etherscan.io/address/0x759704b23a25bc8cdb90859d9d99fe45a58031a4#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x759704b23a25bc8cdb90859d9d99fe45a58031a4#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

AloePoolCapped inherits AloePool, which inherits AloePoolERC20 (OpenZeppelin ERC20Permit, token 'Aloe V1' / 'ALOE-V1'). ERC20Permit.permit (draft-ERC20Permit.sol, lines 40-61) checks only the deadline (line 42), builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (line 57) and requires it to equal the owner argument (line 58) before _approve. ECDSA.recover calls the ecrecover precompile with all remaining gas (ECDSA.sol line 79), so no gas amount is fixed. ERC20.approve (ERC20.sol, lines 130-131) sets the caller's own allowance with no signature. Neither isValidSignature selector is in the runtime code, so a holder with real code is never asked. Under EIP-8151 the recovery returns nothing for such an account and its permits are refused; a delegated account still recovers. Shares are minted to the depositor (AloePool.sol line 206) and withdraw burns the caller's own shares and pays the caller (AloePool.sol, withdraw, lines 261-297), with no signature on either path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and permit has no such branch (draft-ERC20Permit.sol lines 40-61).
- Ruled out: another signed function: the only recovery in the sources is ERC20Permit.permit (line 57); deposit, withdraw and rebalance take no signature.
- Ruled out: a pause or window closing permit: permit has only the deadline check (line 42).
- Ruled out: an upgrade path: the code has no upgradeTo selector and the tool read no proxy; the permit logic is fixed.
- Ruled out: a rated issue beside the notice: ecrecover gets all remaining gas (ECDSA.sol line 79); the dossier lists no replay and no recoveries.
- Ruled out: a closed path: totalSupply() is 0 at the block, but deposit is open to any caller in the code (AloePool.sol lines 176-208), so shares and permits can exist again; the address is kept as a dormant notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
