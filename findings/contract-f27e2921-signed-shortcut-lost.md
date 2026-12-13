---
id: contract-f27e2921-signed-shortcut-lost
format: 2
title: StudyCoin holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf27e292179acefecf3d194e15e56a80385e821eb'
  code: bytecode
  code_url: https://etherscan.io/address/0xf27e292179acefecf3d194e15e56a80385e821eb#code
  copies: 26
  family: f5eac00290167603b942911044fa1836
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xf27e292179acefecf3d194e15e56a80385e821eb'
  fn: symbol()(string)
  args: []
  is: StudyCoin
  says: the token's symbol is StudyCoin
  for:
  - what
- id: permit
  selector: '0xf27e292179acefecf3d194e15e56a80385e821eb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0xf27e292179acefecf3d194e15e56a80385e821eb'
  fn: approve(address,uint256)
  says: the code has approve, a direct call that sets the same allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: typehash
  bytecode: '0xf27e292179acefecf3d194e15e56a80385e821eb'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash
  for:
  - what
- id: precompile
  bytecode: '0xf27e292179acefecf3d194e15e56a80385e821eb'
  has: 5f6001888888886040515f81526020016040526040516111bb9493929190611bea565b6020604051602081039080840390855afa
  says: the signer is recovered by a staticcall to precompile 0x01 that forwards all gas
  for:
  - evidence-1
  - what
- id: invalid-signer
  bytecode: '0xf27e292179acefecf3d194e15e56a80385e821eb'
  has: 4b800e46
  says: the code has the ERC2612InvalidSigner error raised when the recovered signer is not the owner
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xf27e292179acefecf3d194e15e56a80385e821eb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code makes no ERC-1271 call
  for:
  - evidence-2
  - justification
  - what
- id: no1271oz
  bytecode: '0xf27e292179acefecf3d194e15e56a80385e821eb'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is not in the code either
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f27e2921, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StudyCoin Cyberphant (unverified OpenZeppelin ERC20Permit, read from bytecode, stays a candidate):
    the signer is recovered by a staticcall to 0x01 with all gas and must be the holder (ERC2612InvalidSigner);
    no ERC-1271 selector in either form; approve stays direct; no owner, no pause, not a proxy. Migration notice
    under PQ-19, INFORMATIONAL (re-rated from the study''s LOW). The refuter agreed on every part.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode has permit with Permit typehash, all-gas staticcall to 0x01 and ERC2612InvalidSigner; approve present; 1626ba7e/0b135d3f absent"
  claims: "2af21ed27f041604d442c0d62b331b2352b2ac0f19f33fe282bd44939ce7acf2"
related: []
---

## What happens

StudyCoin is a token whose permit lets a holder approve a spender by an ECDSA signature instead of a transaction. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- The [contract code](https://etherscan.io/address/0xf27e292179acefecf3d194e15e56a80385e821eb#code) is unverified; it has permit, recovers the signer with ecrecover and reverts when it is not the owner.
- The same [code](https://etherscan.io/address/0xf27e292179acefecf3d194e15e56a80385e821eb#code) has approve, and no ERC-1271 signature check for holders with real code.

## Reviewer notes

### Mechanism

Unverified code with the selectors and errors of an OpenZeppelin ERC20 + ERC20Burnable + ERC20Permit token. permit (0xd505accf) builds the EIP-2612 digest (Permit typehash in the code), recovers the signer by a staticcall to precompile 0x01 that forwards all remaining gas (no fixed amount), and reverts with ERC2612InvalidSigner (0x4b800e46) when the recovered address is not the owner. Under EIP-8151 an owner whose account has real code recovers to nothing, so permit reverts for it; an EIP-7702 delegation still recovers. approve (0x095ea7b3) sets the same allowance by a direct call from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 26 addresses run this code.
- Ruled out: an ERC-1271 path: neither selector 0x1626ba7e nor its shifted form 0x0b135d3f is in the code.
- Ruled out: a fixed gas amount: the staticcall to 0x01 passes GAS, so it forwards all gas.
- Ruled out: a proxy: the tool read no proxy, and the code has no owner() or upgrade selector.
- Ruled out: another copy: this card covers this address only; the family's other 25 addresses are separate rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
