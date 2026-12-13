---
id: contract-9f4eb610-signed-shortcut-lost
format: 2
title: Draft3 token permits stop working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f4eb610bf9a35f64277d1d58c80b5778a27c54a'
  code: bytecode
  code_url: https://etherscan.io/address/0x9f4eb610bf9a35f64277d1d58c80b5778a27c54a#code
  copies: 9
  family: 6513c8d3445f4fafcd227d037cb1ec8b
  upgradeable: 'no'
  admin: '0x46382b95147ffcb6bc534bb7520cc5a0bcfb4bfe'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve and delegate by direct calls, not by signature, once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x9f4eb610bf9a35f64277d1d58c80b5778a27c54a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegatebysig-sel
  selector: '0x9f4eb610bf9a35f64277d1d58c80b5778a27c54a'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x9f4eb610bf9a35f64277d1d58c80b5778a27c54a'
  fn: approve(address,uint256)
  says: approve sets an allowance by a direct call
  for:
  - action
  - justification
  - what
- id: delegate-sel
  selector: '0x9f4eb610bf9a35f64277d1d58c80b5778a27c54a'
  fn: delegate(address)
  says: delegate is a direct call
  for:
  - action
  - what
- id: no1271
  bytecode: '0x9f4eb610bf9a35f64277d1d58c80b5778a27c54a'
  has: 1626ba7e
  absent: true
  says: the code never calls ERC-1271 isValidSignature
  for:
  - evidence-1
  - justification
  - what
- id: permit-ecdsa
  call: '0x9f4eb610bf9a35f64277d1d58c80b5778a27c54a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x46382b95147ffcb6bc534bb7520cc5a0bcfb4bfe'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: '0xf645eedf'
  says: a bad signature reverts with ECDSAInvalidSignature, so permit recovers the signer
  for:
  - evidence-1
  - what
- id: supply
  call: '0x9f4eb610bf9a35f64277d1d58c80b5778a27c54a'
  fn: totalSupply()(uint256)
  args: []
  is: '100'
  says: the token has 100 units
  for:
  - what
- id: not-paused
  call: '0x9f4eb610bf9a35f64277d1d58c80b5778a27c54a'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the token is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9f4eb610, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Draft3 token permits stop working for holders whose accounts take real code. A signed shortcut
    (permit, signed relay or vote) that recovers the holder with ECDSA only, with a direct call beside it: PQ-19
    INFORMATIONAL (a migration notice: it breaks only when a holder moves its own account to code), was LOW. Filed
    as candidate. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig selectors present, bad signature reverts ECDSAInvalidSignature, no 1626ba7e in 9,117 bytes, approve/delegate direct, not paused: fits PQ-19, no duplicate card."
  claims: "5734d5178dc78a85644c169cdd99c9426746a0c3219caf218e0c77b2bd827c59"
- who: "skylenet:T-01a264c0-4d6e-76d1-84f9-c207fa419123, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit passes for a fresh key's own signature, ERC2612InvalidSigner otherwise; no 1271 in either form; 100 units at decimals() 0, not paused; approve and delegate present"
  claims: "5734d5178dc78a85644c169cdd99c9426746a0c3219caf218e0c77b2bd827c59"
related: []
---

## What happens

Draft3 holders can approve a spender by an ECDSA-signed permit or by approve, and delegate votes by signature or directly. A holder whose account takes real code loses the signed paths and keeps the direct calls; EIP-7702 delegation keeps working. At the block the token is not paused, has 100 units.

## Evidence

- [Bytecode](https://etherscan.io/address/0x9f4eb610bf9a35f64277d1d58c80b5778a27c54a#code) has permit and delegateBySig with a signature recovery, and no ERC-1271 call.

## Reviewer notes

### Mechanism

The code is unverified. It is an OpenZeppelin v5 style token with permit (0xd505accf), delegateBySig (0xc3cda520), approve (0x095ea7b3) and delegate (0x5c19a95c). A permit call with an invalid signature reverts with ECDSAInvalidSignature (0xf645eedf), so the signature goes through ECDSA recovery. The code holds no ERC-1271 selector (0x1626ba7e), so a signer with real code is never asked. Under EIP-8151 recovery returns nothing for such a signer, so permit and delegateBySig fail for it while approve and delegate work. Judged from bytecode and calls only, not source.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a rated issue: no recovery is gas-fixed and no third party holds a signature that the contract checks later; the direct calls stay open.
- Ruled out: fund exposure: the token holds no ETH; its unpriced balances were not listed, and nothing here claims it holds nothing.

### Questions

- Source is not verified: permit's owner comparison and delegateBySig's signer comparison are inferred from the standard shape and the ECDSA revert, not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
