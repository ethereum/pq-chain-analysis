---
id: contract-b2da8c4c-rotate-signer-before-migrating
format: 2
title: Oracle key must be rotated before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop only if the oracle's account takes real code; its owner can swap the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2da8c4c89dcce8f113d6a4469287adf36169ace'
  code: bytecode
  code_url: https://etherscan.io/address/0xb2da8c4c89dcce8f113d6a4469287adf36169ace#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe47c3e290303feff8893b6cc49538c6757286450'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the oracle key with setOracle before the oracle's account moves to real code.
evidence_level: bytecode
checks:
- id: compare
  bytecode: '0xb2da8c4c89dcce8f113d6a4469287adf36169ace'
  has: 6001546001600160a01b03166001600160a01b0316
  says: a recovered address is compared with the address in storage slot 1 (in both claim functions)
  for:
  - evidence-1
  - justification
  - what
- id: oraclesig
  bytecode: '0xb2da8c4c89dcce8f113d6a4469287adf36169ace'
  has: 426164206f7261636c6520736967
  says: a failed comparison reverts with the text 'Bad oracle sig'
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0xb2da8c4c89dcce8f113d6a4469287adf36169ace'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash carries the Ethereum signed-message prefix, a plain ECDSA signature
  for:
  - what
- id: staticcall
  bytecode: '0xb2da8c4c89dcce8f113d6a4469287adf36169ace'
  has: 60015afa
  says: the ecrecover precompile (address 1) is called with all remaining gas
  for:
  - what
- id: setter
  selector: '0xb2da8c4c89dcce8f113d6a4469287adf36169ace'
  fn: setOracle(address)
  says: the contract has setOracle(address)
  for:
  - action
  - justification
- id: setter-body
  bytecode: '0xb2da8c4c89dcce8f113d6a4469287adf36169ace'
  has: 6000546001600160a01b031633036106ce57600180546001600160a01b0319166001600160a01b0392909216919091179055
  says: setOracle writes storage slot 1 only when the caller is the address in slot 0
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xb2da8c4c89dcce8f113d6a4469287adf36169ace'
  fn: owner()(address)
  is: '0xe47c3e290303feff8893b6cc49538c6757286450'
  says: the owner (storage slot 0) is the account 0xe47c3e29
  for:
  - action
  - justification
  - what
- id: oracle-slot
  call: '0xb2da8c4c89dcce8f113d6a4469287adf36169ace'
  data: '0x7dc0d1d0'
  is: '0x000000000000000000000000e47c3e290303feff8893b6cc49538c6757286450'
  says: the oracle (storage slot 1) is the same account
  for:
  - what
- id: signer-eoa
  code: '0xe47c3e290303feff8893b6cc49538c6757286450'
  is: empty
  says: that account holds no code at the block
  for:
  - what
- id: tx
  tx: '0xf83f986819b4b8bef89fabc340f9bc9cf48397c73bbb5b9808412ff94ac30dc9'
  to: '0xb2da8c4c89dcce8f113d6a4469287adf36169ace'
  ok: true
  says: a claim call from the owner's account succeeded
  for:
  - evidence-2
- id: no1271
  selector: '0xb2da8c4c89dcce8f113d6a4469287adf36169ace'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 isValidSignature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b2da8c4c, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: the card never says what a claim pays out (a self-made ''Tether USD'' token, nothing priced), a
    gap not an error'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Oracle key must be rotated before its account moves to real code. Its two claim functions accept
    a request only when the stored oracle key signed it with ECDSA. Today that key is the owner''s plain account,
    which can replace it with setOracle. If that account takes real code, its signatures stop counting; an EIP-7702
    delegation keeps working. Replace the oracle key with setOracle before the oracle''s account moves to real code.
    INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Its two claim functions accept a request only when the stored oracle key signed it with ECDSA. Today that key is the owner's plain account, which can replace it with setOracle. If that account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [The contract's code](https://etherscan.io/address/0xb2da8c4c89dcce8f113d6a4469287adf36169ace#code) compares the recovered signer with the oracle address in storage and reverts with "Bad oracle sig".
- [A claim sent on 2026-10-08](https://etherscan.io/tx/0xf83f986819b4b8bef89fabc340f9bc9cf48397c73bbb5b9808412ff94ac30dc9) from the owner's account succeeded.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. Both claim functions (selectors 0x030f06d5 and 0x89ae735c) hash the request, add the Ethereum signed-message prefix, recover the signer through the ecrecover precompile (all gas forwarded), and require it to equal the address in storage slot 1; otherwise they revert with 'Bad oracle sig'. On a match the first marks the id processed and credits a balance. setOracle(address) (0x7adbf973) writes slot 1 when the caller is the address in slot 0, the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the code has no 0x1626ba7e, so a signer with code is never asked.
- Ruled out: Fixed gas: the precompile call forwards all gas (PUSH1 1 GAS STATICCALL), so no gas amount breaks.
- Ruled out: Direct path: the 22 selectors are token reads, transfers, approve, setOracle and the two claims; none credits tokens without the oracle signature. Other copies of the code: none (scan: 1 address).
- Ruled out: Not checked: who holds tokens (needs logs); whose money this is, so `whose` is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
