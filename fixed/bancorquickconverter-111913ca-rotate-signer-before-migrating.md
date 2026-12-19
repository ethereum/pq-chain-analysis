---
id: bancorquickconverter-111913ca-rotate-signer-before-migrating
format: 2
title: Bancor quick converter's priority signer must rotate before real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer the owner sets moves to real code; the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x111913ca1c1a8d4e3283213ba115bf6dcde07d6f'
  name: BancorQuickConverter
  project: bancor
  code: verified
  code_url: https://etherscan.io/address/0x111913ca1c1a8d4e3283213ba115bf6dcde07d6f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9ccd2d68908fc937797d55366f7bad4eece966a3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace any signer set with setSignerAddress before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x111913ca1c1a8d4e3283213ba115bf6dcde07d6f'
  file: BancorQuickConverter.sol
  line: 354
  has: bool verified = ecrecover(prefixedHash, _v, _r, _s) == signerAddress;
  says: the signature is recovered with ecrecover and compared with the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: branch
  source: '0x111913ca1c1a8d4e3283213ba115bf6dcde07d6f'
  file: BancorQuickConverter.sol
  lines:
  - 400
  - 403
  has: gasPriceLimit.validateGasPrice(tx.gasprice);
  says: without a signature the gas price limit is checked, with one the trusted signer is checked instead
  for:
  - evidence-1
  - what
- id: setter
  source: '0x111913ca1c1a8d4e3283213ba115bf6dcde07d6f'
  file: BancorQuickConverter.sol
  lines:
  - 309
  - 316
  has: signerAddress = _signerAddress;
  says: setSignerAddress, restricted to the owner, replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-unset
  call: '0x111913ca1c1a8d4e3283213ba115bf6dcde07d6f'
  fn: signerAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - what
- id: owner
  call: '0x111913ca1c1a8d4e3283213ba115bf6dcde07d6f'
  fn: owner()(address)
  is: '0x9ccd2d68908fc937797d55366f7bad4eece966a3'
  says: the owner who can call setSignerAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x9ccd2d68908fc937797d55366f7bad4eece966a3'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: owner-live
  nonce: '0x9ccd2d68908fc937797d55366f7bad4eece966a3'
  min: 184
  says: the owner account has sent transactions, so its key is presumed live
  for:
  - justification
- id: team
  source: '0x111913ca1c1a8d4e3283213ba115bf6dcde07d6f'
  file: BancorQuickConverter.sol
  line: 274
  has: IBancorGasPriceLimit public gasPriceLimit; // bancor universal gas price limit contract
  says: the verified source names Bancor's gas price limit contract
  for:
  - project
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
- who: r-111913ca, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BancorQuickConverter: a trusted signer''s ECDSA signature only lets a conversion skip the gas price
    limit; no signer is set at the block and the live owner (no code, 184 transactions) can set one, so the path
    is dormant. Migration notice, PQ-17, INFORMATIONAL (re-rated from the study''s LOW): nothing locks if the signer''s
    account takes code. Holds no ETH. Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 309-316, 342-361 and 400-403 match; node at block: signerAddress 0x0, owner EOA with nonce 184, gasPriceLimit 0x7869...A816 gasPrice 22 gwei; card states the dormant signer."
  claims: "61a6b691ed813d7560b4a657cc1c6c2f2306a76fd08fb23316e6d5939ac6b324"
related: []
---

## What happens

Bancor's quick converter lets a trusted signer's signature skip its gas price limit; other conversions check the limit. No signer is set today; the owner can set one. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [convertForPrioritized](https://etherscan.io/address/0x111913ca1c1a8d4e3283213ba115bf6dcde07d6f#code) recovers the signature with ecrecover and compares it with the stored signerAddress.
- [setSignerAddress](https://etherscan.io/address/0x111913ca1c1a8d4e3283213ba115bf6dcde07d6f#code) lets the owner replace the signer at any time.

## Reviewer notes

### Mechanism

convertForPrioritized (lines 394-427): when v, r and s are all zero it calls gasPriceLimit.validateGasPrice(tx.gasprice) (line 401); otherwise verifyTrustedSender (lines 342-361) hashes block, gas price, recipient and nonce, recovers the signer with ecrecover over the eth-signed prefix and requires it to equal the stored signerAddress (line 354). The signature only lifts the gas price limit; the conversion itself is the same on both branches. setSignerAddress (lines 309-316, ownerOnly) replaces the signer. At the block signerAddress is the zero address, owner() is an account without code that has sent 184 transactions, and gasPriceLimit points at a contract whose gasPrice() is 22 gwei.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: verifyTrustedSender has none (lines 342-361).
- Ruled out: a gas amount fixed in the code: the recovery is the Solidity ecrecover builtin, which forwards the gas it needs.
- Ruled out: path closed for good: the signer is unset, but the owner is an account without code that has sent transactions and can call setSignerAddress.
- Ruled out: funds at stake on the signed path: the signature only lifts the gas price limit; the unsigned branch does the same conversion (lines 400-403).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
