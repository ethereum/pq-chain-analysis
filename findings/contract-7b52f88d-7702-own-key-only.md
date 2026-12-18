---
id: contract-7b52f88d-7702-own-key-only
format: 2
title: Relayed-batch account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x7b52f88d9b8617807713763e74f1604530bb0615"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7b52f88d9b8617807713763e74f1604530bb0615#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x7b52f88d9b8617807713763e74f1604530bb0615'
  is: delegation
  target: '0x544bd44095670162c88db945ecbc0d546388f86c'
  says: the account's code is an EIP-7702 delegation to the logic at 0x544bd440
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x7b52f88d9b8617807713763e74f1604530bb0615'
  is: 11
  says: 'the account''s transaction nonce is 11: an EOA key holder has signed for it'
  for:
  - evidence-2
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7b52f88d9b8617807713763e74f1604530bb0615'
  is: '621472288269750'
  says: the account holds 0.000621 ETH
  for:
  - evidence-2
- id: sel
  selector: '0x544bd44095670162c88db945ecbc0d546388f86c'
  fn: execute((address,uint256,bytes)[],uint256,uint256,bytes)
  says: the logic has the signed batch entry execute(calls, nonce, deadline, signature)
  for:
  - evidence-1
  - what
- id: relayer
  bytecode: '0x544bd44095670162c88db945ecbc0d546388f86c'
  has: 7f000000000000000000000000818532efadb34f4751f0c9f9d7efa4d7e281b0d86001600160a01b031633036104e457
  says: the fixed relayer 0x818532ef pushed, masked and subtracted from CALLER, then a branch when they differ
  for:
  - what
- id: own
  bytecode: '0x544bd44095670162c88db945ecbc0d546388f86c'
  has: 5f51306001600160a01b039091160361048157
  says: the ecrecover result loaded, masked and subtracted from ADDRESS, then a branch to 0x0481 when they differ
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x544bd44095670162c88db945ecbc0d546388f86c'
  has: 82805260015afa1561049057
  says: PUSH1 0x01 GAS STATICCALL, a call to the ecrecover precompile with all gas
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: relayer, recover and own show execute (0x74b506ec) runs only for the fixed relayer and a recovery equal to ADDRESS; deleg, nonce and bal back the account facts"
  claims: "915e33441fa448499cae512c64f13ea77bbc3d2538ce34933b2b0490a377394f"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. A fixed relayer runs a batch only with a signature recovering the account itself. As real code its key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [logic's code](https://etherscan.io/address/0x544bd44095670162c88db945ecbc0d546388f86c#code) runs a signed batch only when the signature recovers the account itself.
- The [account](https://etherscan.io/address/0x7b52f88d9b8617807713763e74f1604530bb0615) delegates to this logic, has nonce 11 and holds 0.000621 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0x544bd44095670162c88db945ecbc0d546388f86c. Its only entry that changes state, execute(calls, nonce, deadline, signature) (0x74b506ec), requires CALLER to equal the immutable relayer 0x818532efadb34f4751f0c9f9d7efa4d7e281b0d8 (pc 0x17b-0x1aa), a deadline, and an unused digest (executed mapping), then ecrecovers the digest (STATICCALL pc 0x228) and requires the result to equal ADDRESS (pc 0x22e-0x240), marks the digest used and runs the calls (CALL pc 0x3b9). The other entries are views: executionDigest (0x97ea1b16), executed (0xa9fcfb33) and executor (0xc34c08e5). The relayer only submits; it cannot act without the account's signature. There is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x544bd44095670162c88db945ecbc0d546388f86c)
- the delegate 0x544bd44095670162c88db945ecbc0d546388f86c is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x7b52f88d9b8617807713763e74f1604530bb0615: not verified
- Sourcify/Blockscout/Routescan for 0x544bd44095670162c88db945ecbc0d546388f86c: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $1
- Etherscan's getsourcecode for the delegate returned no source at 2026-12-18.
- Bytecode read (disassembly of the runtime code at the block): four dispatched selectors (0x74b506ec, 0x97ea1b16, 0xa9fcfb33, 0xc34c08e5); the ORIGIN and CALLER bytes past pc 0x758 are metadata. Each checked byte sequence occurs once in the code.
- Ruled out: another key, owner or module: the only storage is the executed mapping.
- Ruled out: a fixed gas amount: the ecrecover call forwards GAS.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it.
