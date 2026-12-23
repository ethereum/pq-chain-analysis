---
id: hackataoburn-c2a3fe66-rotate-signer-before-migrating
format: 2
title: 'HackataoBurn: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc2a3fe66d9f576b3afee811c2b38ae0f8dc99bd2'
  name: HackataoBurn
  code: verified
  code_url: https://etherscan.io/address/0xc2a3fe66d9f576b3afee811c2b38ae0f8dc99bd2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x139c8919ce2b7fb8a04f929d83b8c54c116c692b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc2a3fe66d9f576b3afee811c2b38ae0f8dc99bd2'
  file: contracts/Burn.sol
  line: 89
  has: address recoveredWallet = ECDSA.recover(messageHash, _signature);
  says: burn recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc2a3fe66d9f576b3afee811c2b38ae0f8dc99bd2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc2a3fe66d9f576b3afee811c2b38ae0f8dc99bd2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc2a3fe66d9f576b3afee811c2b38ae0f8dc99bd2'
  file: contracts/Burn.sol
  line: 92
  has: recoveredWallet == signerAddress,
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc2a3fe66d9f576b3afee811c2b38ae0f8dc99bd2'
  file: contracts/Burn.sol
  line: 181
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc2a3fe66d9f576b3afee811c2b38ae0f8dc99bd2'
  fn: signerAddress()(address)
  is: '0xcca01763bc9be95f0dc07851c6bf61273d47b5a1'
  says: The signer it keeps in storage is 0xcca01763bc9be95f0dc07851c6bf61273d47b5a1 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xcca01763bc9be95f0dc07851c6bf61273d47b5a1'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: burn uses ECDSA.recover (Burn.sol:89) and requires it to equal the stored signerAddress (92). The owner can rotate it with setSignerAddress (181), and the signer 0xcca0\u2026b5a1 has no code."
  claims: "77bf87ad11be3a95286c7474cf447009f009e4f3e17778362d9aa2e92a366ade"
related: []
---

## What happens

HackataoBurn accepts a call to burn only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddress changes the signer.

## Evidence

- [burn](https://etherscan.io/address/0xc2a3fe66d9f576b3afee811c2b38ae0f8dc99bd2#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0xc2a3fe66d9f576b3afee811c2b38ae0f8dc99bd2#code) changes the signer; only the owner can call it.
- The signer at the block is [0xcca0…b5a1](https://etherscan.io/address/0xcca01763bc9be95f0dc07851c6bf61273d47b5a1), an account without code.

## Reviewer notes

### Mechanism

burn (contracts/Burn.sol, line 77) recovers a signer on line 89 and tests it on line 92 against the signer it keeps in storage (signerAddress() returns 0xcca01763bc9be95f0dc07851c6bf61273d47b5a1). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/Burn.sol, line 181) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
