---
id: relaymanagereth-2e6f7e74-rotate-signer-before-migrating
format: 2
title: 'RelayManagerETH: replace a signer before its account moves to real code'
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e6f7e74490567a830ee133c4fd2038038a07989'
  name: RelayManagerETH
  code: verified
  code_url: https://etherscan.io/address/0x2e6f7e74490567a830ee133c4fd2038038a07989#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8142409931f554d99013de129cddc70ea016d62d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use addSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x2e6f7e74490567a830ee133c4fd2038038a07989'
  file: RelayManagerETH.sol
  line: 1279
  has: currentSigner = h.recover( _signatures[i]);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2e6f7e74490567a830ee133c4fd2038038a07989'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2e6f7e74490567a830ee133c4fd2038038a07989'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2e6f7e74490567a830ee133c4fd2038038a07989'
  file: RelayManagerETH.sol
  line: 1051
  has: function addSigner
  says: addSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pay-gate
  source: '0x2e6f7e74490567a830ee133c4fd2038038a07989'
  file: RelayManagerETH.sol
  lines: [1220, 1226]
  has: onlyOperator
  says: send, the only release of bridged IDO, is gated by onlyOperator, so only an operator sends it
  for:
  - notes
- id: still-runs
  call: '0x2e6f7e74490567a830ee133c4fd2038038a07989'
  data: '0xc59b09290000000000000000000000007e57000000000000000000000000000000000abc0000000000000000000000007e57000000000000000000000000000000000abc00000000000000000000000000000000000000000000003635c9adc5dea00000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x8142409931f554d99013de129cddc70ea016d62d'
  reverts_with: 'RelayManager2Secure: INVALID_SIGNATURE'
  says: 'a payout sent by the operator with a wrong signature passes the tests before it and stops at the signature'
  for: [notes]
- id: signer-runs
  call: '0x2e6f7e74490567a830ee133c4fd2038038a07989'
  data: '0xd9ce0dd70000000000000000000000007e57000000000000000000000000000000000abc0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x8142409931f554d99013de129cddc70ea016d62d'
  reverts_with: 'RelayManager2Secure: INVALID_SIGNATURE'
  says: 'so does adding a signer'
  for: [notes]
- id: ido-held
  call: '0xf9c53268e9de692ae1b2ea5216e24e1c3ad7cb1e'
  fn: balanceOf(address)(uint256)
  args: ['0x2e6f7e74490567a830ee133c4fd2038038a07989']
  is: '826498726760600000'
  says: 'the IDO the contract holds'
  for: [notes]
- id: send-fee
  call: '0x2e6f7e74490567a830ee133c4fd2038038a07989'
  fn: adminFee()(uint256)
  is: '768000000000000000000'
  says: 'the fee send takes, in IDO'
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (line 1279-1284) recovers with ECDSA and checks _signers, no 1271 selector; addSigner (line 1051) adds signers, callable by live operator 0x8142\u2026 (hasRole true, no code)"
  claims: "25639ac3de1faaa790fa22c2fd6f6b9d6847ec619ef3210e8e76ffd3bad1ac29"
related: []
---

## What happens

RelayManagerETH checks an ECDSA signature in _verify and accepts only an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. addSigner changes who may sign.

## Evidence

- [_verify](https://etherscan.io/address/0x2e6f7e74490567a830ee133c4fd2038038a07989#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [addSigner](https://etherscan.io/address/0x2e6f7e74490567a830ee133c4fd2038038a07989#code) changes who may sign.

## Reviewer notes

### Mechanism

_verify (RelayManagerETH.sol, line 1270) recovers a signer on line 1279 and tests it on line 1279 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addSigner (RelayManagerETH.sol, line 1051) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed functions can still run: the operator, the plain account 0x81424099, gets as far as the signature test in send and in addSigner. A payout needs a new deposit first: the contract holds 0.83 IDO, less than the fee of 768 IDO that send takes; deposit is open to anyone. No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053), re-read under the census's ruling on #6162 and the lead's rule on #6053 (8156445080): send is onlyOperator, so only the operator sends the call that releases IDO: covered.
- 2026-12-29: census (owner merge of #6171): status back to candidate, as nobody has checked the card as it now stands.
