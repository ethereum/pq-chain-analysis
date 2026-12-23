---
id: contract-3eeaa85d-rotate-signer-before-migrating
format: 2
title: StockFi IDO sale signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Joins stop verifying once the signer's account takes real code; the owner can replace the key before
  that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3eeaa85daf1433db18b243f10df888128bdde6eb'
  code: bytecode
  code_url: https://etherscan.io/address/0x3eeaa85daf1433db18b243f10df888128bdde6eb#code
  copies: 2
  family: 63ae9ecfaa05e7be5cf9cc1bd09547f0
  upgradeable: 'no'
  admin: '0xf1462ede84636d1d31c1e62db28475b2345b4caf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: 'Owner: replace the signer key with the signer setter before the signer''s account moves to real code; an
  EIP-7702 delegation keeps working.'
evidence_level: executed
checks:
- id: ecrec
  bytecode: '0x3eeaa85daf1433db18b243f10df888128bdde6eb'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the code calls a precompile with GAS forwarded, the ecrecover call shape of OpenZeppelin ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: signercmp
  bytecode: '0x3eeaa85daf1433db18b243f10df888128bdde6eb'
  has: 6006546001600160a01b038381169116145b
  says: the recovered address is compared with the address stored in slot 6
  for:
  - evidence-1
  - justification
  - what
- id: signerslot
  storage: '0x3eeaa85daf1433db18b243f10df888128bdde6eb'
  slot: 6
  is: '0x59a6d3deeacc1124f2984caaec13d9aa35553178'
  says: the stored signer key (slot 6) is 0x59a6...3178
  for:
  - evidence-1
  - what
- id: signereoa
  code: '0x59a6d3deeacc1124f2984caaec13d9aa35553178'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: owneris
  call: '0x3eeaa85daf1433db18b243f10df888128bdde6eb'
  fn: owner()(address)
  is: '0xf1462ede84636d1d31c1e62db28475b2345b4caf'
  says: the owner is 0xf146...4caf
  for:
  - action
  - what
- id: ownereoa
  code: '0xf1462ede84636d1d31c1e62db28475b2345b4caf'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - what
- id: ownerlive
  nonce: '0xf1462ede84636d1d31c1e62db28475b2345b4caf'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: setterowner
  call: '0x3eeaa85daf1433db18b243f10df888128bdde6eb'
  data: '0xb28bbe4a000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xf1462ede84636d1d31c1e62db28475b2345b4caf'
  is: 0x
  says: the owner can call the 0xb28bbe4a setter with a new address without reverting
  for:
  - action
  - justification
  - what
- id: setterother
  call: '0x3eeaa85daf1433db18b243f10df888128bdde6eb'
  data: '0xb28bbe4a000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x118cdaa7'
  says: any other caller is refused with the owner-only error
  for:
  - action
  - justification
  - what
- id: setterstore
  bytecode: '0x3eeaa85daf1433db18b243f10df888128bdde6eb'
  has: 600680546001600160a01b038381166001600160a01b031983161790925560
  says: the code writes a new address into the low 160 bits of slot 6
  for:
  - justification
  - what
- id: paused
  call: '0x3eeaa85daf1433db18b243f10df888128bdde6eb'
  fn: paused()(bool)
  is: false
  says: the sale is not paused at the block
  for:
  - what
- id: no1271
  selector: '0x3eeaa85daf1433db18b243f10df888128bdde6eb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry point selector
  for:
  - what
- id: txjoin
  tx: '0xbd451a854e2dfa5fb614603c2128dced159c4dca2e5bcee3625b9b69df94ecf7'
  to: '0x3eeaa85daf1433db18b243f10df888128bdde6eb'
  ok: true
  says: a real call to the join function succeeded in block 26,416,054
  for:
  - evidence-2
  - what
- id: replaytoday
  replay: '0xbd451a854e2dfa5fb614603c2128dced159c4dca2e5bcee3625b9b69df94ecf7'
  run: eip8151
  ok: true
  says: the same transaction still succeeds under EIP-8151 when the signer has no code
  for:
  - evidence-2
  - what
- id: replaycode
  replay: '0xbd451a854e2dfa5fb614603c2128dced159c4dca2e5bcee3625b9b69df94ecf7'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer under EIP-8151 the same join reverts
  for:
  - evidence-2
  - what
- id: replaydeleg
  replay: '0xbd451a854e2dfa5fb614603c2128dced159c4dca2e5bcee3625b9b69df94ecf7'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer the same join still succeeds
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3eeaa85d, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: StockFi IDO sale signer must be replaced before it moves to real code. This StockFi sale contract
    admits a buyer on an ECDSA authorization signed by one stored signer key; it is not paused. Its owner, an ordinary
    account, can replace that key. If the signer''s account takes real code, joins revert. ''Owner: replace the
    signer key with the signer setter before the signer''''s account moves to real code; an INFORMATIONAL PQ-17
    (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check shows
    whose money it is).'
related: []
---

## What happens

This StockFi sale contract admits a buyer on an ECDSA authorization signed by one stored signer key; it is not paused. Its owner, an ordinary account, can replace that key. If the signer's account takes real code, joins revert.

## Evidence

- [The contract's code](https://etherscan.io/address/0x3eeaa85daf1433db18b243f10df888128bdde6eb#code) recovers the signer with ecrecover and compares it with the stored signer key.
- [A real join](https://etherscan.io/tx/0xbd451a854e2dfa5fb614603c2128dced159c4dca2e5bcee3625b9b69df94ecf7) succeeds; replayed with real code at the signer it reverts, with a delegation it passes.

## Reviewer notes

### Mechanism

The code is unverified; this is read from its bytecode and a local decompile. The join function (selector 0xc82324e8: amount, tier, deadline, signature) rejects a repeat joiner, checks the deadline and that the amount is a tier, rebuilds the EIP-712 hash, and recovers the signer with ecrecover (a staticcall forwarding all gas, the usual OpenZeppelin ECDSA shape). It then requires the recovered address to equal the address in storage slot 6, else reverts 'Invalid IDO signature'. There is no isValidSignature branch. The owner-only function with selector 0xb28bbe4a overwrites slot 6 (the zero address is refused). Under EIP-8151 ecrecover returns nothing for an account with real code, so the compare fails and the join reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 for a signer with code: the selector isValidSignature(bytes32,bytes) is absent from the code and the join has no code-size branch.
- Ruled out: Direct path: the join, the only function that pulls USDT from a buyer, needs the signature; the other functions are owner setters and getters.
- Ruled out: Key state: the signer 0x59a6...3178 is an account with no code and nonce 0 at the block, so it is presumed live; the owner 0xf146...4caf is an account with no code and 7 sent transactions, not renounced.
- Ruled out: Breaks by itself: the real join replayed under EIP-8151 alone still succeeds (161,057 gas against a gas limit of 287,215), so no sender-gas-limits or fixed-gas issue.
- Ruled out: Dormancy: not paused at the block, one join in the last 90 days (block 26,416,054); the contract holds no ETH and no USDT, buyers pay USDT straight to the recipient in slot 5.
- Ruled out: A second address runs the same code (family of 2); its state is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
