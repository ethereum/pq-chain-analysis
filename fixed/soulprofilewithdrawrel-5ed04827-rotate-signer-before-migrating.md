---
id: soulprofilewithdrawrel-5ed04827-rotate-signer-before-migrating
format: 2
title: 'SoulProfileWithdrawRel: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ed0482750e6686a0a90e35f5a6b616f94ca6bd0'
  name: SoulProfileWithdrawRel
  code: verified
  code_url: https://etherscan.io/address/0x5ed0482750e6686a0a90e35f5a6b616f94ca6bd0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeeeee2c6884e4811af3864552b64372dd953f54b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setMinter so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x5ed0482750e6686a0a90e35f5a6b616f94ca6bd0'
  file: contracts/relation/SoulProfileWithdrawRel.sol
  line: 66
  has: require(minters[recoverAddress(msg.sender, deadline, _withdrawAmount, _totalWithdrawnAmount, signature)],
    "Inv
  says: withdraw recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5ed0482750e6686a0a90e35f5a6b616f94ca6bd0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5ed0482750e6686a0a90e35f5a6b616f94ca6bd0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5ed0482750e6686a0a90e35f5a6b616f94ca6bd0'
  file: contracts/relation/SoulProfileWithdrawRel.sol
  line: 39
  has: function setMinter
  says: setMinter changes who may sign
  for:
  - action
  - evidence-2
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: withdraw (line 66) needs minters[ECDSA recover]; no 1271 selector in code; setMinter (line 39) is onlyOwner and owner 0xeeee\u2026 is a live EOA (nonce 19)."
  claims: "e3493b00950325ad892de7a638717da6d0fa801d95ae767d8c4894b18e825fbb"
related: []
---

## What happens

SoulProfileWithdrawRel accepts a call to withdraw only with an ECDSA signature of an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setMinter changes who may sign.

## Evidence

- [withdraw](https://etherscan.io/address/0x5ed0482750e6686a0a90e35f5a6b616f94ca6bd0#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [setMinter](https://etherscan.io/address/0x5ed0482750e6686a0a90e35f5a6b616f94ca6bd0#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

withdraw (contracts/relation/SoulProfileWithdrawRel.sol, line 64) recovers a signer on line 66 and tests it on line 66 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setMinter (contracts/relation/SoulProfileWithdrawRel.sol, line 39) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
