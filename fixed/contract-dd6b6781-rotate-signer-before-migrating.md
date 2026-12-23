---
id: contract-dd6b6781-rotate-signer-before-migrating
format: 2
title: Signer key must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the stored signer moves to real code; the live owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd6b67814ee5d834083c29b52eddb9d602402100'
  code: bytecode
  code_url: https://etherscan.io/address/0xdd6b67814ee5d834083c29b52eddb9d602402100#code
  proxy_of: '0xef8107c59e3159933f2ce1cbaf02ebbb765f7c4d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7ab1341a0179d450a7403e6456ecc51631688e95'
value:
  usd: 3210
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xef8107c59e3159933f2ce1cbaf02ebbb765f7c4d'
  has: 5afa158015610832
  says: the recovery is a STATICCALL given all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xef8107c59e3159933f2ce1cbaf02ebbb765f7c4d'
  has: 6098546001600160a01b0390811691161490506108
  says: the recovered address is compared with the signer in slot 0x98
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xdd6b67814ee5d834083c29b52eddb9d602402100'
  fn: signer()(address)
  args: []
  is: '0x4386dEC038D1100cA39Ee2b10c804B0a193b0aa9'
  says: the proxy's stored signer
  for:
  - evidence-2
  - justification
  - what
- id: signercode
  code: '0x4386dec038d1100ca39ee2b10c804b0a193b0aa9'
  is: empty
  says: the signer has no code today
  for:
  - what
- id: setsigner
  selector: '0xef8107c59e3159933f2ce1cbaf02ebbb765f7c4d'
  fn: setSigner(address)
  says: the code has setSigner
  for:
  - action
  - justification
  - what
- id: ownergate
  bytecode: '0xef8107c59e3159933f2ce1cbaf02ebbb765f7c4d'
  has: 33546001600160a01b031633146101ef
  says: owner-only check against slot 0x33
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xdd6b67814ee5d834083c29b52eddb9d602402100'
  fn: owner()(address)
  args: []
  is: '0xBEf40dCBD9d19449ba7b4d09f339b14c913A6679'
  says: the proxy's owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  nonce: '0xbef40dcbd9d19449ba7b4d09f339b14c913a6679'
  is: 74
  says: the owner account is live and has sent transactions
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-dd6b6781-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified implementation 0xef8107c5 (read from bytecode and a decompiler). A function recovers
    an address via a STATICCALL to the ecrecover precompile with all remaining gas (offset 0x821), loads storage
    slot 0x98 (signer(), 0x238ac933) and requires equality, else reverts. setSigner(address) (0x6c19e783) writes
    slot 0x98 and requires msg.sender to equal the owner in slot 0x33 (Ownable). At the block the signer is an account
    with no code that has sent no transaction; the owner is an account with no code and nonce 74. INFORMATIONAL
    PQ-17 (was LOW); a candidate on bytecode evidence, as the author found and the refuter agrees.'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs as the card says: the recovered address is compared directly with the stored signer, and setSigner is gated by a live owner. Under the rules this is an INFORMATIONAL PQ-17 migration notice, and the card stays a candidate because who holds the funds is an open question."
  claims: "46e094295b80a1307d88d00b9782e4cf14297d6c63d27ac026edf4d1478ed8d3"
related: []
---

## What happens

This proxy accepts a signed call only when ECDSA recovers the signer address it stores. If that signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- The [running code](https://etherscan.io/address/0xef8107c59e3159933f2ce1cbaf02ebbb765f7c4d#code) compares the recovered address with the stored signer and reverts on a mismatch.
- The [proxy](https://etherscan.io/address/0xdd6b67814ee5d834083c29b52eddb9d602402100#readProxyContract) stores signer 0x4386dec038d1100ca39ee2b10c804b0a193b0aa9 and owner 0xbef40dcbd9d19449ba7b4d09f339b14c913a6679.

## Reviewer notes

### Mechanism

Unverified implementation 0xef8107c5 (read from bytecode and a decompiler). A function recovers an address via a STATICCALL to the ecrecover precompile with all remaining gas (offset 0x821), loads storage slot 0x98 (signer(), 0x238ac933) and requires equality, else reverts. setSigner(address) (0x6c19e783) writes slot 0x98 and requires msg.sender to equal the owner in slot 0x33 (Ownable). At the block the signer is an account with no code that has sent no transaction; the owner is an account with no code and nonce 74.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or code-size branch for the signer: none seen; the recovered address is compared directly with slot 0x98.
- Ruled out: Fixed gas: the recovery forwards all remaining gas (GAS before STATICCALL).
- Ruled out: Unset key: slot 0x98 holds a nonzero address.
- Ruled out: Copy 0x15af685f's code runs here only through this proxy's own state; this card covers this proxy only.

### Questions

- What the signed function pays out and to whom is read only from a decompiler; whose the held tokens are is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
