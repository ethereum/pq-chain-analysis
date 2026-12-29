---
id: contract-00000fa7-fixed-caller-keys
format: 2
title: "EIP-7702 delegate lets 128 fixed ECDSA keys act for each account on it"
status: confirmed
severity: MEDIUM
justification: "Forging one of 128 fixed ECDSA keys moves a delegating account's funds; only re-delegating each account ends it."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26733000
contract:
  address: "0x00000fa7a1879c9f266841ded054cc4679d6913e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x00000fa7a1879c9f266841ded054cc4679d6913e#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Re-delegate each account to logic that a post-quantum signature controls; this delegate's 128 keys can't be changed."
evidence_level: executed
checks:
- id: "deleg"
  code: "0x99243feb3cc3b48df5960b22133a0fa6cf519e9b"
  is: delegation
  target: "0x00000fa7a1879c9f266841ded054cc4679d6913e"
  says: "account 0x99243feb delegates to this code"
  for: [what, evidence-2]
- id: "table-first"
  bytecode: "0x00000fa7a1879c9f266841ded054cc4679d6913e"
  has: "21f7e1c8b251920b08236f443b3dfbabcc0f7980"
  says: "the code holds caller 0x21f7e1c8, the first of its table"
  for: [what, evidence-1, notes]
- id: "table-last"
  bytecode: "0x00000fa7a1879c9f266841ded054cc4679d6913e"
  has: "21f7641267f9c90b2e3ccb2fa1d7b7b7a62e607f"
  says: "and caller 0x21f76412, the last of its 128"
  for: [what, evidence-1, notes]
- id: "key-0-acts"
  call: "0x99243feb3cc3b48df5960b22133a0fa6cf519e9b"
  data: "0x00016b175474e89094c44da98b954eedeac495271d0f00000418160ddd"
  from: "0x21f7e1c8b251920b08236f443b3dfbabcc0f7980"
  is: "0x"
  says: "table caller 0 makes the account call another contract, with no signature of the account's"
  for: [what, evidence-2, justification, action]
- id: "key-5-acts"
  call: "0x99243feb3cc3b48df5960b22133a0fa6cf519e9b"
  data: "0x00016b175474e89094c44da98b954eedeac495271d0f00000418160ddd"
  from: "0x21f7e004a6d628ff4716debd56dc6574c0ffda85"
  is: "0x"
  says: "so does table caller 5"
  for: [evidence-2, notes]
- id: "key-127-acts"
  call: "0x99243feb3cc3b48df5960b22133a0fa6cf519e9b"
  data: "0x00016b175474e89094c44da98b954eedeac495271d0f00000418160ddd"
  from: "0x21f7641267f9c90b2e3ccb2fa1d7b7b7a62e607f"
  is: "0x"
  says: "and table caller 127"
  for: [evidence-2, notes]
- id: "stranger-refused"
  call: "0x99243feb3cc3b48df5960b22133a0fa6cf519e9b"
  data: "0x00016b175474e89094c44da98b954eedeac495271d0f00000418160ddd"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "0x82b42900"
  says: "a caller outside the table is refused (Unauthorized)"
  for: [what, evidence-2, justification]
- id: "key-0-code"
  code: "0x21f7e1c8b251920b08236f443b3dfbabcc0f7980"
  is: empty
  says: "table caller 0 is an account without code, so an ECDSA key"
  for: [what, justification, notes]
- id: "key-0-nonce"
  nonce: "0x21f7e1c8b251920b08236f443b3dfbabcc0f7980"
  is: 85
  says: "and has sent 85 transactions"
  for: [notes]
- id: "key-127-code"
  code: "0x21f7641267f9c90b2e3ccb2fa1d7b7b7a62e607f"
  is: empty
  says: "table caller 127 is an account without code too"
  for: [notes]
sources:
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The delegate's code holds a 128-address table; table callers 0, 5 and 127 pass the gate on a delegating account and a stranger gets Unauthorized; key 0 has no code; PQ-12 MEDIUM fits."
  claims: "eba6c8b4add62fef4429abd93b119953b5015a3b62f46565ea86925e2f9ae065"
related: []
---

## What happens

This EIP-7702 delegate holds a table of 128 caller addresses in its code. Any of them can make a delegating account call any contract with no signature of the account's. Each is a plain ECDSA key, so a quantum attacker who derives one moves every delegating account's funds.

## Evidence

- The [delegate's code](https://etherscan.io/address/0x00000fa7a1879c9f266841ded054cc4679d6913e#code), unverified, ends in a table of 128 caller addresses, from [0x21f7e1c8](https://etherscan.io/address/0x21f7e1c8b251920b08236f443b3dfbabcc0f7980) to [0x21f76412](https://etherscan.io/address/0x21f7641267f9c90b2e3ccb2fa1d7b7b7a62e607f).
- Called by a table address, account [0x99243feb](https://etherscan.io/address/0x99243feb3cc3b48df5960b22133a0fa6cf519e9b) makes a call it never signed; a caller outside the table is refused.

## Reviewer notes

### Mechanism

The fallback reads the caller, looks up the table entry at its last 7 bits (CALLER & 0x7f) with EXTCODECOPY from the delegate's own code, and lets that caller, or the account itself, have the account call a target with the data it passes (calldata 0x00, 0x01, the 20-byte target, 0x00, a 2-byte length, the call). The table is code: nothing in it is stored, so no account can change or remove the keys; an account fixes it only by delegating elsewhere.

### Checks

- eth_getCode at block 26,733,000: 3,258 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,733,000: no answer
- Sourcify and Routescan for 0x00000fa7a1879c9f266841ded054cc4679d6913e: not verified
- value at block 26,733,000: 0.00 ETH + 0 priced tokens = $0
- Disassembled: the 698 bytes before the table hold no SSTORE and no SLOAD; storage writes are TSTORE only.
- 606 accounts delegate to exactly this code at block 26,733,000, every account that ever did (the first at block 26,645,238), from an index of mainnet's code changes; they hold 0 ETH (four read at the block) and only token dust in net transfers. copies stays 1 until a published list counts them.
- Callers 0, 5 and 127 and the account itself pass the call; 0x9999…9999 reverts 0x82b42900. Callers 0 and 5 have sent 85 transactions each, caller 127 none.
- The census ruled it PQ-12, not PQ-20 (#6284, 02:18 and 09:04): the table keys act without the account's signature.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26733000.
- 2026-12-29: judgment written for issue #6284. MEDIUM proposed (the census on #6284: the fix is each account re-delegating, owners migrating their accounts).
