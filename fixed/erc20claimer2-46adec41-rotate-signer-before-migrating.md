---
id: erc20claimer2-46adec41-rotate-signer-before-migrating
format: 2
title: ERC20Claimer2 swap signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer takes real code; setSwapSigner is auth-restricted, a holder, if
  any, can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46adec4182ae274337b31dfaf69520fb37843bea'
  name: ERC20Claimer2
  code: verified
  code_url: https://etherscan.io/address/0x46adec4182ae274337b31dfaf69520fb37843bea#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: decl
  source: '0x46adec4182ae274337b31dfaf69520fb37843bea'
  file: contracts/actions/ERC20Claimer2.sol
  line: 26
  has: contract ERC20Claimer2 is BaseClaimer {
  says: the contract's declaration
  for:
  - name
  - what
- id: callhead
  source: '0x46adec4182ae274337b31dfaf69520fb37843bea'
  file: contracts/actions/ERC20Claimer2.sol
  line: 125
  has: _validateSig(tokenIn, amountIn, minAmountOut, expectedAmountOut, deadline, data, sig);
  says: call runs the signature validation
  for:
  - what
- id: recover
  source: '0x46adec4182ae274337b31dfaf69520fb37843bea'
  file: contracts/actions/ERC20Claimer2.sol
  line: 197
  has: address signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(message), sig);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x46adec4182ae274337b31dfaf69520fb37843bea'
  file: contracts/actions/ERC20Claimer2.sol
  lines:
  - 195
  - 200
  has: require(signer == swapSigner, 'INVALID_SWAP_SIGNATURE');
  says: the recovered address is compared with swapSigner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x46adec4182ae274337b31dfaf69520fb37843bea'
  file: contracts/actions/ERC20Claimer2.sol
  line: 88
  has: function setSwapSigner(address newSwapSigner) external auth {
  says: setSwapSigner replaces the signer and carries the auth modifier
  for:
  - justification
  - what
- id: signer
  call: '0x46adec4182ae274337b31dfaf69520fb37843bea'
  fn: swapSigner()(address)
  is: '0x6278c27cf5534f07fa8f1ab6188a155cb8750ffa'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0x6278c27cf5534f07fa8f1ab6188a155cb8750ffa'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x6278c27cf5534f07fa8f1ab6188a155cb8750ffa'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: setter-body
  source: '0x46adec4182ae274337b31dfaf69520fb37843bea'
  file: contracts/actions/ERC20Claimer2.sol
  lines:
  - 164
  - 167
  has: swapSigner = newSwapSigner;
  says: the internal setter stores the new address in swapSigner
  for:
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
- who: r-46adec41, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Nothing breaks unless the signer takes real code; setSwapSigner is auth-restricted,
    a holder, if any, can replace it.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: recover/compare show the ECDSA check on swapSigner, setter/setter-body show the auth-gated rotation, signer-code/signer-nonce show the signer today has no code and nonce 0 (the live state, rule 6), and the card hedges 'if any' rather than claiming a holder exists."
  claims: "8d6b210ce558c41469821158f14a3be219e0098faf809f6334b9bde396aa60a6"
related: []
---

## What happens

ERC20Claimer2's call function requires a signature that recovers with ECDSA to the stored swapSigner. swapSigner reads an account with no code and no sent transactions; if it takes real code, its signatures stop matching until a holder of the auth permission, if any, calls setSwapSigner.

## Evidence

- [The recovery](https://etherscan.io/address/0x46adec4182ae274337b31dfaf69520fb37843bea#code) compares the recovered address with swapSigner, else reverts INVALID_SWAP_SIGNATURE.

## Reviewer notes

### Mechanism

call (check callhead) runs _validateSig, which recovers with ECDSA (recover) and requires the result to equal swapSigner (compare); swapSigner reads the address in signer, with no code (signer-code) and nonce 0 (signer-nonce); setSwapSigner carries the auth modifier (setter). Who holds that permission is not read here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: lines 195-200 (compare) show the recovered address compared directly with swapSigner.
- Ruled out: Copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: confirmed directly against the node that setSwapSigner reverts AUTH_SENDER_NOT_ALLOWED for a stranger, so the auth gate is real; this card already declines to name the current holder. Holds.
