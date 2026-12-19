---
id: contract-1bd882f8-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Permit stops working for a holder whose account takes real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1bd882f89ec86ab34b08fdae90901cdac4701d25'
  code: bytecode
  code_url: https://etherscan.io/address/0x1bd882f89ec86ab34b08fdae90901cdac4701d25#code
  copies: 2
  family: b384441f98561d8ca3a9173f9d312a50
  upgradeable: 'no'
  admin: '0x38ee9aedcfde28a8198d8c0ce2e47c7f84f24172'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Use approve from the holder's own account instead of permit once that account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x1bd882f89ec86ab34b08fdae90901cdac4701d25'
  fn: name()(string)
  is: Name Whisper
  says: the token's name on chain is Name Whisper
  for:
  - what
- id: ecdsa
  bytecode: '0x1bd882f89ec86ab34b08fdae90901cdac4701d25'
  has: 60015afa1561034d575f516001600160a01b031681900361033e575f52600560205260405f
  says: permit calls the ecrecover precompile with all gas, reverts unless the recovered address equals the owner,
    then reads the owner's nonce
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1bd882f89ec86ab34b08fdae90901cdac4701d25'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: permit-approve
  bytecode: '0x1bd882f89ec86ab34b08fdae90901cdac4701d25'
  has: '610328945561120556'
  says: after the nonce update permit jumps to the allowance routine at 0x1205
  for:
  - evidence-2
  - justification
  - what
- id: approve
  bytecode: '0x1bd882f89ec86ab34b08fdae90901cdac4701d25'
  has: 5b602435903361120556
  says: approve passes the caller as owner to the same allowance routine at 0x1205
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x1bd882f89ec86ab34b08fdae90901cdac4701d25'
  fn: owner()(address)
  is: '0x38ee9aedcfde28a8198d8c0ce2e47c7f84f24172'
  says: the token's owner
  for:
  - what
  - whose
- id: owner-bal
  call: '0x1bd882f89ec86ab34b08fdae90901cdac4701d25'
  fn: balanceOf(address)(uint256)
  args:
  - '0x38ee9aedcfde28a8198d8c0ce2e47c7f84f24172'
  is: '9999999999999999999999999'
  says: the owner holds the supply less one smallest unit (1e-18 token)
  for:
  - what
  - whose
- id: supply
  call: '0x1bd882f89ec86ab34b08fdae90901cdac4701d25'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000'
  says: the supply is ten million tokens
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1bd882f8, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Name Whisper token: permit accepts only an ECDSA signature of the owner, no ERC-1271
    path; approve works directly. A migration notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-19). whose
    operator: the owner holds the whole supply but 1 wei. Refuter agreed. Candidate on bytecode evidence.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "e35475671c69c4abb453ac30d69959123f0ee68d6210f9ce5f21dd958abcf1d1"
related: []
---

## What happens

The Name Whisper token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its owner holds the whole supply of ten million tokens except one smallest unit.

## Evidence

- The [contract code](https://etherscan.io/address/0x1bd882f89ec86ab34b08fdae90901cdac4701d25#code) requires the recovered address to equal the owner named in permit, and has no ERC-1271 call.
- In the same [code](https://etherscan.io/address/0x1bd882f89ec86ab34b08fdae90901cdac4701d25#code), approve and permit write the allowance through one routine; approve uses the caller as owner.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. permit (0xd505accf) builds the EIP-712 digest with the Permit type hash, calls the ecrecover precompile with all remaining gas (offset 0x2eb), and reverts with a custom error (offset 0x33e) unless the recovered address equals the owner argument. It then increments the owner's nonce (mapping slot 5) and jumps to the allowance routine at 0x1205, which writes allowance[owner][spender] (mapping slot 4). approve (0x095ea7b3, offset 0x1070) jumps to the same routine with CALLER as owner. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for it; approve from its own account still sets the allowance.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the selector 0x1626ba7e is not in the runtime code.
- Ruled out: a fixed gas amount for the recovery: the staticcall to the precompile forwards GAS (offset 0x2ed).
- Ruled out: a rated issue: permit only sets an allowance that approve also sets, so nothing is locked; no replay is listed for this code.
- Ruled out: transfer and transferFrom ask an external contract (0xb04463df06d6bf997b0491044a9afea0f66576a2) about the sender; that check takes no signature and is outside this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
