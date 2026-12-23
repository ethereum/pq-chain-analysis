---
id: emancip8-e5bbe58c-signed-shortcut-lost
format: 2
title: Emancip8 holders whose accounts take real code lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe5bbe58c90b8d3941e0c800920fd1f3cb78f2f17'
  name: Emancip8
  code: verified
  code_url: https://etherscan.io/address/0xe5bbe58c90b8d3941e0c800920fd1f3cb78f2f17#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd9363d70566387b7b554c04cb9913aa7d208c2b8'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  keep working.
evidence_level: source
checks:
- id: permit-recover
  source: '0xe5bbe58c90b8d3941e0c800920fd1f3cb78f2f17'
  file: Emancip8.sol
  lines:
  - 4519
  - 4523
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deleg-recover
  source: '0xe5bbe58c90b8d3941e0c800920fd1f3cb78f2f17'
  file: Emancip8.sol
  lines:
  - 5757
  - 5765
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates its votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xe5bbe58c90b8d3941e0c800920fd1f3cb78f2f17'
  file: Emancip8.sol
  lines:
  - 427
  - 431
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-body
  source: '0xe5bbe58c90b8d3941e0c800920fd1f3cb78f2f17'
  file: Emancip8.sol
  lines:
  - 5738
  - 5741
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0xe5bbe58c90b8d3941e0c800920fd1f3cb78f2f17'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - evidence-2
- id: delegate-fn
  selector: '0xe5bbe58c90b8d3941e0c800920fd1f3cb78f2f17'
  fn: delegate(address)
  says: the code has delegate
  for:
  - evidence-2
- id: no-1271
  bytecode: '0xe5bbe58c90b8d3941e0c800920fd1f3cb78f2f17'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe5bbe58c90b8d3941e0c800920fd1f3cb78f2f17'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xe5bbe58c90b8d3941e0c800920fd1f3cb78f2f17'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: one billion tokens exist, held by their holders
  for:
  - whose
- id: mint
  source: '0xe5bbe58c90b8d3941e0c800920fd1f3cb78f2f17'
  file: Emancip8.sol
  line: 6073
  has: _mint(recipient, 1e9 * 10 ** decimals());
  says: the supply was minted to a recipient, not kept by the contract
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e5bbe58c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Emancip8 token (OpenZeppelin 5.5.0): permit (lines 4519-4524) and delegateBySig (5757-5765) check
    the signer with ecrecover only, no ERC-1271 selector; approve and delegate act for the caller without a signature.
    A holder whose account takes real code loses only the signed paths. Re-rated LOW to INFORMATIONAL PQ-19. Not
    upgradeable; owner holds an EIP-7702 delegation but has only ownership powers. Project left empty (a company
    name in a comment only). Refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks and header facts hold: permit and delegateBySig recover with ECDSA only, approve and delegate are direct, no ERC-1271 selector. INFORMATIONAL PQ-19 fits."
  claims: "4455f35fa8aa7d65735b364f64e043e56e17a00ecb6306f70387b1a54c4dc381"
related: []
---

## What happens

The Emancip8 token lets a holder approve a spender or delegate votes by an ECDSA signature, or by a direct call. A holder whose account takes real code can no longer sign either; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xe5bbe58c90b8d3941e0c800920fd1f3cb78f2f17#code) and delegateBySig recover the signer with ECDSA; the code has no ERC-1271 check.
- [approve and delegate](https://etherscan.io/address/0xe5bbe58c90b8d3941e0c800920fd1f3cb78f2f17#code) act for the caller with no signature.

## Reviewer notes

### Mechanism

permit (OpenZeppelin ERC20Permit, lines 4502-4525) recovers the signer with ECDSA.recover and requires it to equal the named owner before _approve. delegateBySig (Votes, lines 5746-5769) recovers the signer with ECDSA.recover, spends its nonce and delegates its votes. Under EIP-8151 recovery returns nothing for an account with real code, so both revert for such holders. approve (line 427) and delegate (line 5738) act for msg.sender and stay open. The token has 1e9 tokens minted once to a recipient; the Ownable owner has no token functions beyond ownership.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the runtime code.
- Ruled out: a rated issue: ECDSA.recover forwards all gas to the precompile, and no signature held by another party is checked later; the dossier lists no replays and no copies.
- Ruled out: an unused address: the dossier counts 9 transactions calling it in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
