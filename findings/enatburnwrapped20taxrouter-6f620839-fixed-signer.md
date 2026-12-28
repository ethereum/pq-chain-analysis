---
id: enatburnwrapped20taxrouter-6f620839-fixed-signer
format: 2
title: 'This contract: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, bridge users lose the wrapped tokens and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f6208392bc229344f87b954e53463122ba20303'
  name: eNATBurnWrapped20TaxRouter
  code: verified
  code_url: https://etherscan.io/address/0x6f6208392bc229344f87b954e53463122ba20303#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x6f6208392bc229344f87b954e53463122ba20303'
  file: src/wrappers/eNATBurnWrapped20TaxRouter.sol
  line: 141
  has: address signer = ECDSA.recover(_hashTypedDataV4(_structHash(receipt)), routerSignature);
  says: _claimDeposit recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6f6208392bc229344f87b954e53463122ba20303'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6f6208392bc229344f87b954e53463122ba20303'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x6f6208392bc229344f87b954e53463122ba20303'
  file: src/wrappers/eNATBurnWrapped20TaxRouter.sol
  line: 142
  has: if (signer != PROTOCOL_OPERATOR) revert BadOperatorSig();
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x6f6208392bc229344f87b954e53463122ba20303'
  file: src/wrappers/eNATBurnWrapped20TaxRouter.sol
  line: 74
  has: PROTOCOL_OPERATOR = operator_;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6f6208392bc229344f87b954e53463122ba20303'
  fn: PROTOCOL_OPERATOR()(address)
  is: '0x342bf88482af5e58c8e2868cd8366d4e571c0a21'
  says: A signer fixed at deployment is 0x342bf88482af5e58c8e2868cd8366d4e571c0a21 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x342bf88482af5e58c8e2868cd8366d4e571c0a21'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0x6f6208392bc229344f87b954e53463122ba20303"
  file: "src/wrappers/eNATBurnWrapped20TaxRouter.sol"
  line: 99
  has: "function claimDeposit("
  says: "claimDeposit doesn't limit who sends it: any account can bring the signature"
  for:
  - what
  - justification
  - notes
- id: "deposit"
  tx: "0xd6b3dbfd48b78fe98d9631562dbfe166e8d21b6ed02897212ab2890a9f40e2e8"
  to: "0x342bf88482af5e58c8e2868cd8366d4e571c0a21"
  ok: true
  says: "a claimer's deposit went to the operator's own account, not to this contract"
  for:
  - notes
  - what
- id: deadline
  source: '0x6f6208392bc229344f87b954e53463122ba20303'
  file: src/wrappers/eNATBurnWrapped20TaxRouter.sol
  line: 136
  has: if (receipt.deadline <= block.timestamp) revert ReceiptExpired();
  says: a claim needs a receipt whose deadline is still in the future; no other guard
  for:
  - what
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _claimDeposit compares ECDSA.recover to PROTOCOL_OPERATOR written at deployment (lines 74, 141-142), no 1271 or writer; refused claim leaves deposit with operator; signer no code; bridge users lose, unfixed third-party"
  claims: "5770ec2ffac7bfaca0e53263789d8f0625d9c7b6f44622fb918ffedc632c1ff5"
related: []
---

## What happens

This contract checks an ECDSA signature in _claimDeposit and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Bridge users cannot make it vouch; an EIP-7702 delegation keeps working. The verified source has no function that replaces the signer.

## Evidence

- [_claimDeposit](https://etherscan.io/address/0x6f6208392bc229344f87b954e53463122ba20303#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x6f6208392bc229344f87b954e53463122ba20303#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x342b…0a21](https://etherscan.io/address/0x342bf88482af5e58c8e2868cd8366d4e571c0a21), an account without code.

## Reviewer notes

### Mechanism

_claimDeposit (src/wrappers/eNATBurnWrapped20TaxRouter.sol, line 126) recovers a signer on line 141 and tests it on line 142 against a signer fixed at deployment (PROTOCOL_OPERATOR() returns 0x342bf88482af5e58c8e2868cd8366d4e571c0a21). Neither isValidSignature selector is in the code, so that account is never asked. PROTOCOL_OPERATOR is written on line 74 of src/wrappers/eNATBurnWrapped20TaxRouter.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: bridge users need the key's signature and lose the wrapped tokens when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). A claimer first sends the eNAT to the operator's own account, which can send it back by a plain transfer, with or without code: a refused claim leaves the deposit with the operator, not locked here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed path is live: _claimDeposit checks the receipt's deadline (deadline), an unused replay key and the operator's signature, with no pause, cap or end time in the source; 0 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
