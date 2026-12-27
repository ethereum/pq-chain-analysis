---
id: usdk-694eeeb4-signed-shortcut-lost
format: 2
title: USDK permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder whose account takes real code loses permit; approving by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x694eeeb463f2dd3308dcd075743b29acefd62aa4'
  name: USDK
  code: verified
  code_url: https://etherscan.io/address/0x694eeeb463f2dd3308dcd075743b29acefd62aa4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcee44904a6aa94dea28754373887e07d4b6f4968'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders with a direct approve call once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x694eeeb463f2dd3308dcd075743b29acefd62aa4'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 61
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA and reverts unless it is the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x694eeeb463f2dd3308dcd075743b29acefd62aa4'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 123
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by a direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x694eeeb463f2dd3308dcd075743b29acefd62aa4'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000000
  says: the total supply is 10 billion USDK
  for:
  - what
  - whose
- id: ownerbal
  call: '0x694eeeb463f2dd3308dcd075743b29acefd62aa4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcee44904a6aa94dea28754373887e07d4b6f4968'
  is: 10000000000000000000000000000
  says: the owner holds the whole supply
  for:
  - what
  - whose
- id: owner
  call: '0x694eeeb463f2dd3308dcd075743b29acefd62aa4'
  fn: owner()(address)
  is: '0xcee44904a6aa94dea28754373887e07d4b6f4968'
  says: the owner of the token
  for:
  - what
  - whose
- id: pnonce
  call: '0x694eeeb463f2dd3308dcd075743b29acefd62aa4'
  fn: nonces(address)(uint256)
  args:
  - '0xcee44904a6aa94dea28754373887e07d4b6f4968'
  is: 0
  says: the owner has never used permit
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
- who: r-694eeeb4, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USDK: permit is ECDSA-only, approve stays open. The owner holds the whole supply. PQ-19, INFORMATIONAL.
    The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only; approve stays open; the owner holds the whole supply and its permit nonce is zero at the block: PQ-19, INFORMATIONAL."
  claims: "f7045d8a0beba890edb7b17f3f613ae3f5a70ee157e795ec347c23a64adead82"
related: []
---

## What happens

USDK's permit sets an allowance only when the ECDSA signer recovered from the signature is the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve by a direct call still works. The owner holds the whole supply and has never used permit.

## Evidence

- [permit](https://etherscan.io/address/0x694eeeb463f2dd3308dcd075743b29acefd62aa4#code) recovers the signer with ECDSA and reverts unless it is the holder; approve needs no signature.

## Reviewer notes

### Mechanism

USDK inherits OpenZeppelin ERC20Permit. permit (ERC20Permit.sol, lines 42-65) builds the EIP-712 hash, recovers the signer with ECDSA.recover (line 59) and reverts with ERC2612InvalidSigner unless it equals the owner argument (lines 60-62), then calls _approve. There is no ERC-1271 branch. ERC20.approve (ERC20.sol, lines 120-124) sets the caller's allowance with no signature, so the same act stays open by a direct call. _approve does not pass through _update, so the pause does not block either path. At the block the contract is not paused, the owner 0xcee4...4968 (an account without code) holds 1e28, the whole supply, and its permit nonce is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: ERC20Permit.permit has none (lines 42-65).
- Ruled out: a gas amount fixed in the code: ECDSA.recover calls the precompile through ecrecover with all gas, so nothing breaks without a holder migrating.
- Ruled out: a signature another party holds and the contract checks later: a permit is used in the transaction that submits it, and the holder can already revoke an allowance by approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
