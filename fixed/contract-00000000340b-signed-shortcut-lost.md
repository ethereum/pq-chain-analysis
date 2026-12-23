---
id: contract-00000000340b-signed-shortcut-lost
format: 2
title: NOOP token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000000340b65bdcca75305c1b31eec63c1aa8e'
  code: bytecode
  code_url: https://etherscan.io/address/0x00000000340b65bdcca75305c1b31eec63c1aa8e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x00000000340b65bdcca75305c1b31eec63c1aa8e'
  fn: name()(string)
  is: NoopBot
  says: the token is named NoopBot
  for:
  - what
- id: symbol
  call: '0x00000000340b65bdcca75305c1b31eec63c1aa8e'
  fn: symbol()(string)
  is: NOOP
  says: the token's symbol is NOOP
  for:
  - what
- id: supply
  call: '0x00000000340b65bdcca75305c1b31eec63c1aa8e'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: permit-fn
  selector: '0x00000000340b65bdcca75305c1b31eec63c1aa8e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x00000000340b65bdcca75305c1b31eec63c1aa8e'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0x00000000340b65bdcca75305c1b31eec63c1aa8e'
  has: 60015afa15
  says: the code calls precompile 1 (ecrecover) with a STATICCALL that forwards all gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x00000000340b65bdcca75305c1b31eec63c1aa8e'
  has: 1b03168481036104d657
  says: the recovered address (masked to 160 bits) is subtracted from the holder argument and a difference jumps
    to the revert
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x00000000340b65bdcca75305c1b31eec63c1aa8e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x00000000340b65bdcca75305c1b31eec63c1aa8e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000000, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NoopBot (NOOP, unverified, bytecode): permit requires the ECDSA-recovered address to equal the holder,
    no ERC-1271 path, direct approve beside it; the recovery helper has one caller (permit); candidate INFORMATIONAL
    PQ-19; refuter agreed. The id the tool generated (contract-00000000-signed-shortcut-lost) collides with others:
    rename at filing.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode has permit and approve selectors, an ecrecover STATICCALL compared to the holder, and no 1271 selector; all checks passed; a candidate on bytecode."
  claims: "81aef8d1f2908444635e8ced0e93400dcc658a70ca82a0f39cee5a4ce2622003"
related: []
---

## What happens

The NoopBot (NOOP) token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x00000000340b65bdcca75305c1b31eec63c1aa8e#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x00000000340b65bdcca75305c1b31eec63c1aa8e#code) is a direct call that sets the caller's own allowance, with no signature.

## Reviewer notes

### Mechanism

The code is unverified (4,238 bytes), read as bytecode. permit(address,address,uint256,uint256,uint8,bytes32,bytes32) (selector d505accf) checks the deadline, increments the holder's nonce, builds the EIP-2612 digest under the EIP-712 domain, and calls the ecrecover precompile (address 1, forwarding all gas) in the code's single STATICCALL. The recovered address, masked to 160 bits, is compared with the holder argument; on a difference the code reverts with a custom error that carries both addresses (selector 25c00723), on a match it sets the allowance. The helper that recovers is entered only from permit. Under EIP-8151 the recovery returns nothing for a holder whose account has real code, so the comparison fails and permit reverts; an EIP-7702 delegation still recovers. approve (095ea7b3) is in the dispatcher beside permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the code, and the only call opcode is the ecrecover STATICCALL (no CALL, DELEGATECALL or CALLCODE).
- Ruled out: a fixed gas amount at the recovery: the call is PUSH1 1, GAS, STATICCALL, which forwards all remaining gas, so no PQ-14 fault.
- Ruled out: another signed function: the recovery helper has one caller, permit. The dispatcher has other selectors that I did not decode; none of them reaches the recovery.
- Ruled out: an unused contract: totalSupply() is 1e27 base units at the block. The dossier's lead of 7 calls in the 90 days to block 26,438,999, the last at block 26,149,695, was not read transaction by transaction.
- Ruled out: whose money: the contract holds no ETH or priced token (dossier facts), and no check shows who holds the supply, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
