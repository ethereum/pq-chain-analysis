---
id: contract-8e3a4a72-custody-wallets-fixed-signers
format: 2
title: Wallet with fixed signers locks funds if all three move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if signers move their accounts to real code; two signers can first move the funds out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e3a4a7208aa489cc0a1c7290070811b07e60c87'
  code: bytecode
  code_url: https://etherscan.io/address/0x8e3a4a7208aa489cc0a1c7290070811b07e60c87#code
  copies: 83
  family: 6e908382fcad6bef9b51edcc38f32eae
  upgradeable: 'no'
value:
  usd: 9675269
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before all signers move to real code, have one signer send the funds, with another's signature, to a wallet
  whose signers can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x8e3a4a7208aa489cc0a1c7290070811b07e60c87'
  has: 632079fb9a1461011d5780637df73e271461018a578063959f9114146101e557806397f6c448146101fc57806398f44b9a146102dc578063a0b7967b146103a3578063abe3219c146103ce575b
  says: the code has seven functions, none of which writes the signers
  for:
  - justification
  - what
- id: callersigner
  bytecode: '0x8e3a4a7208aa489cc0a1c7290070811b07e60c87'
  has: 5b60006108903361043b565b151561089b57600080fd5b
  says: a send reverts unless the caller is a signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: otherthancaller
  bytecode: '0x8e3a4a7208aa489cc0a1c7290070811b07e60c87'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415610b3557600080fd5b
  says: the recovered signer must differ from the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x8e3a4a7208aa489cc0a1c7290070811b07e60c87'
  has: 60206040516020810390808403906000865af11580
  says: the signature goes to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0x8e3a4a7208aa489cc0a1c7290070811b07e60c87'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x8e3a4a7208aa489cc0a1c7290070811b07e60c87'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: s0
  call: '0x8e3a4a7208aa489cc0a1c7290070811b07e60c87'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xb1e92d369c6816726797ef3d2c85a78eea305cf7'
  says: signer 0
  for:
  - action
  - evidence-2
  - what
- id: s1
  call: '0x8e3a4a7208aa489cc0a1c7290070811b07e60c87'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x6791a83771016bc79672ee1a03575b1fc76b13d5'
  says: signer 1
  for:
  - action
  - evidence-2
  - what
- id: s2
  call: '0x8e3a4a7208aa489cc0a1c7290070811b07e60c87'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x26a7426c42965505e4dcc6e2b35c7657565103c4'
  says: signer 2
  for:
  - action
  - evidence-2
  - what
- id: s3
  call: '0x8e3a4a7208aa489cc0a1c7290070811b07e60c87'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - what
- id: c0
  code: '0xb1e92d369c6816726797ef3d2c85a78eea305cf7'
  is: empty
  says: signer 0 has no code
  for:
  - evidence-2
- id: c1
  code: '0x6791a83771016bc79672ee1a03575b1fc76b13d5'
  is: empty
  says: signer 1 has no code
  for:
  - evidence-2
- id: c2
  code: '0x26a7426c42965505e4dcc6e2b35c7657565103c4'
  is: empty
  says: signer 2 has no code
  for:
  - evidence-2
- id: sendtx
  tx: '0x3df7d18fe222b0e5914012f187449f355bf8adf0106b7b26f309dd9d0682fe1e'
  to: '0x8e3a4a7208aa489cc0a1c7290070811b07e60c87'
  ok: true
  says: signer 1 sent a signed transfer from this wallet in December 2020
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-8e3a4a72, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified custody wallet (83 copies): a send needs a fixed signer as caller plus another fixed
    signer''s ECDSA signature; no direct call sends funds without that second signature. Re-rated HIGH to INFORMATIONAL,
    PQ-17 (custody-wallets-fixed-signers): funds lock only when every signer has real code. Candidate (bytecode).
    The reader had moved it to PQ-19; the verifier rejected that in PR #32 (PQ-19 needs the direct call to still
    work), as the row''s refuter had argued, so it is back under PQ-17 with the same text. Open for the study lead: WalletSimple
    0xd1560b39 has the same shape and stays PQ-19 (accepted by the verifier, which noted PQ-17 could also fit).'
- who: "vs77bb:bc-359c56e1-feab-522e-aa5b-67ecb16b0717"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "fixed: A listed signer submits the ETH or token send. A different signer's wallet can vouch for its signature before the send in the same transaction."
related: []
---

## What happens

This wallet sends ETH or tokens when one of its three signers calls it with another signer's ECDSA signature. No function changes the signers. A signer whose account takes real code can still send but not sign; once all three have real code, the funds lock. An EIP-7702 delegation keeps working.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x8e3a4a7208aa489cc0a1c7290070811b07e60c87#code) requires the caller to be a signer and recovers a second signer with ECDSA.
- [A send in December 2020](https://etherscan.io/tx/0x3df7d18fe222b0e5914012f187449f355bf8adf0106b7b26f309dd9d0682fe1e) succeeded; the three signers have no code at the block.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The dispatcher has seven functions: signers(uint256) (0x2079fb9a), isSigner (0x7df73e27), activateSafeMode (0x959f9114), two send functions for ETH and tokens (0x97f6c448, 0x98f44b9a), getNextSequenceId (0xa0b7967b) and safeMode (0xabe3219c). Each send function requires isSigner(caller), checks the expiry and the sequence id, sends the second signer's signature to the ecrecover precompile with all remaining gas (CALL at 0xd17), and requires the recovered address to be a signer and different from the caller. The signer array (slot 0, three entries) is written only at deployment: the only SSTOREs set safe mode (0x50c) and record the sequence id (0xe0e); no DELEGATECALL. So a signer with real code can still be the caller, but the second signer must sign with ECDSA.

### Checks

- Header facts: this address alone, at block 26,438,999; 83 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace signers or upgrade: the storage writes are safe mode and the sequence id; no delegatecall, no proxy.
- Ruled out: breaks by itself: the recovery gets all remaining gas.
- Ruled out: signers already with code: the three signers have no code at the block; safe mode is off.
- Ruled out: copies: 82 more addresses run this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
