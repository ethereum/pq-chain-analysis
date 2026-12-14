---
id: dictatordao-454bd9e2-signed-shortcut-lost
format: 2
title: DOMODAO share holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Only a signing shortcut is lost: holders can still call approve themselves, and nothing is locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x454bd9e2b29eb5963048cc1a8bd6fd44e89899cb'
  name: DictatorDAO
  code: verified
  code_url: https://etherscan.io/address/0x454bd9e2b29eb5963048cc1a8bd6fd44e89899cb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Call approve directly instead of signing a permit once a holder's account takes real code; an EIP-7702 delegation
  keeps permit.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x454bd9e2b29eb5963048cc1a8bd6fd44e89899cb'
  file: DAO.sol
  lines:
  - 338
  - 339
  has: ecrecover(
  says: permit recovers the signer of the permit digest with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x454bd9e2b29eb5963048cc1a8bd6fd44e89899cb'
  file: DAO.sol
  lines:
  - 355
  - 358
  has: allowance[owner_][spender] = value;
  says: the recovered address must equal owner_, and then the allowance is set
  for:
  - evidence-1
  - what
- id: guards
  source: '0x454bd9e2b29eb5963048cc1a8bd6fd44e89899cb'
  file: DAO.sol
  lines:
  - 336
  - 337
  has: require(block.timestamp < deadline, "Expired");
  says: permit's only guards are a non-zero owner and an unexpired deadline
  for:
  - what
- id: approve
  source: '0x454bd9e2b29eb5963048cc1a8bd6fd44e89899cb'
  file: DAO.sol
  lines:
  - 303
  - 311
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x454bd9e2b29eb5963048cc1a8bd6fd44e89899cb'
  file: DAO.sol
  lines:
  - 411
  - 416
  has: token.transferFrom(msg.sender, address(this), amount);
  says: mint pulls the staker's FOLD into the contract and credits shares to the staker
  for:
  - what
  - whose
- id: held
  call: '0xd084944d3c05cd115c09d072b9f44ba3e0e45921'
  fn: balanceOf(address)(uint256)
  args:
  - '0x454bd9e2b29eb5963048cc1a8bd6fd44e89899cb'
  is: '68979680532927249522486'
  says: the contract holds about 68,980 FOLD staked by its share holders
  for:
  - what
  - whose
- id: supply
  call: '0x454bd9e2b29eb5963048cc1a8bd6fd44e89899cb'
  fn: totalSupply()(uint256)
  is: '68957531565099651663037'
  says: about 68,958 XFOLD shares are outstanding
  for:
  - whose
- id: op-shares
  call: '0x454bd9e2b29eb5963048cc1a8bd6fd44e89899cb'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa0766b65a4f7b1da79a1af79ac695456efa28644'
  is: '1002000000000000000000'
  says: the operator account holds 1,002 of the shares; the rest are other stakers'
  for:
  - whose
- id: permit-tx
  tx: '0x2f81c0ca88a0d7c4f9db18966170ca299527981705a02ce250dbf4b60562a653'
  to: '0x454bd9e2b29eb5963048cc1a8bd6fd44e89899cb'
  ok: true
  says: a holder called permit successfully at block 17,639,453 (July 2023)
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x454bd9e2b29eb5963048cc1a8bd6fd44e89899cb'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-454bd9e2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: DOMODAO permit is ECDSA-only, direct approve open; the refuter agrees
    with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "13411905999926b52ec062e7b177916659d96b2b7df584f705907023d46056fe"
related: []
---

## What happens

DOMODAO issues XFOLD shares for staked FOLD. A holder approves a spender by calling approve or by an ECDSA-signed permit, which only checks a deadline and was used in 2023. A holder whose account takes real code loses permit; approve still works, and so does permit under an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0x454bd9e2b29eb5963048cc1a8bd6fd44e89899cb#code) sets an allowance only when ecrecover returns the owner; approve sets it for the caller with no signature.
- A holder [used permit](https://etherscan.io/tx/0x2f81c0ca88a0d7c4f9db18966170ca299527981705a02ce250dbf4b60562a653) in July 2023.

## Reviewer notes

### Mechanism

permit (lines 327-360) requires a non-zero owner and an unexpired deadline, then requires ecrecover of the EIP-712 digest to equal owner_ and sets allowance[owner_][spender]. There is no pause, no signer setting and no ERC-1271 call. approve (lines 303-311) sets allowance[msg.sender][spender] with no signature, so a holder whose account takes real code keeps the same act by calling it. mint (lines 390-420) pulls FOLD from the caller and credits shares; burn pays out FOLD pro rata (lines 444-450). transferFrom and burnFrom spend the allowance either way sets. The contract has no proxy and no upgrade path; the operator can run timelocked calls (queueTransaction/executeTransaction) while it holds a majority of votes, which does not touch permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the runtime code has no isValidSignature selector, and permit compares the recovered address only.
- Ruled out: a lost right: approve gives the same allowance by a direct call, so nothing is locked.
- Ruled out: a rated issue under EIP-8151 alone: the recovery is a plain ecrecover with all gas forwarded, and no replay is listed for this code.
- Ruled out: funds owned by the operator: the operator account holds 1,002 of the 68,957.5 XFOLD shares; the rest belong to other stakers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
