---
id: contract-5a3e693c-fixed-signer
format: 2
title: Token claims stop if the fixed claim signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the token claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a3e693c71381dea248b9fc6cbcad4a6de32aefb'
  code: bytecode
  code_url: https://etherscan.io/address/0x5a3e693c71381dea248b9fc6cbcad4a6de32aefb#code
  copies: 1
  admin: '0xecbd1847cff593f8d1b6e020ff422f4b88c1c50e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the claim signer's account free of real code, or redeploy the claim contract with another signer first.
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0x5a3e693c71381dea248b9fc6cbcad4a6de32aefb'
  has: 7f00000000000000000000000024d270f1c5df75571d301be39160ae146bd5e449
  says: the signer address is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-call
  call: '0x5a3e693c71381dea248b9fc6cbcad4a6de32aefb'
  fn: signer()(address)
  is: '0x24D270F1C5dF75571D301bE39160AE146bD5e449'
  says: signer() returns the constant key
  for:
  - action
  - what
- id: signer-code
  code: '0x24d270f1c5df75571d301be39160ae146bd5e449'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
  - what
- id: invalid-signer
  bytecode: '0x5a3e693c71381dea248b9fc6cbcad4a6de32aefb'
  has: 4d6173746572436c61696d3a20496e76616c6964207369676e65722e
  says: the code rejects a signature from any other key
  for:
  - evidence-1
  - justification
  - what
- id: claim-fn
  selector: '0x5a3e693c71381dea248b9fc6cbcad4a6de32aefb'
  fn: claim(address,uint256,bytes32,bytes32,uint8)
  says: the code has the signed claim function
  for:
  - what
  - whose
- id: token-const
  call: '0x9a8275078f9f688452c552900bc44674b115d45c'
  fn: symbol()(string)
  is: HELLO
  says: the token the contract pays out is HELLO
  for:
  - what
- id: balance
  call: '0x9a8275078f9f688452c552900bc44674b115d45c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5a3e693c71381dea248b9fc6cbcad4a6de32aefb'
  is: '500000000000000000000000000'
  says: the contract holds 500,000,000 HELLO for claims
  for:
  - evidence-2
  - whose
- id: token-addr
  bytecode: '0x5a3e693c71381dea248b9fc6cbcad4a6de32aefb'
  has: 7f0000000000000000000000009a8275078f9f688452c552900bc44674b115d45c
  says: the token address is a constant in the code
  for:
  - what
- id: "who-sends"
  call: "0x5a3e693c71381dea248b9fc6cbcad4a6de32aefb"
  data: "0x963084a000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000de0b6b3a764000011111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001b"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "MasterClaim: Invalid signer."
  says: "an account with no role gets as far as the signature check: any account can bring the signature"
  for:
  - what
  - justification
  - notes
- id: "exit"
  call: "0x5a3e693c71381dea248b9fc6cbcad4a6de32aefb"
  data: "0xd9caed120000000000000000000000009a8275078f9f688452c552900bc44674b115d45c00000000000000000000000099999999999999999999999999999999999999990000000000000000000000000000000000000000000000000de0b6b3a7640000"
  from: "0xecbd1847cff593f8d1b6e020ff422f4b88c1c50e"
  is: "0x"
  says: "the owner sends the HELLO out to any address with no signature"
  for:
  - notes
  - what
- id: exit-other
  call: '0x5a3e693c71381dea248b9fc6cbcad4a6de32aefb'
  data: '0xd9caed120000000000000000000000009a8275078f9f688452c552900bc44674b115d45c00000000000000000000000099999999999999999999999999999999999999990000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000cafe'
  reverts_with: 'Ownable: caller is not the owner'
  says: any other caller is refused, so the owner's withdraw is owner-only
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-5a3e693c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified MasterClaim contract: HELLO claims pay only on a signature from a key fixed in its
    code (0x24d2...e449, plain, never sent), recovery with all gas, no setter. Re-rated from MEDIUM to INFORMATIONAL
    PQ-17; holds 500,000,000 unpriced HELLO, and the live owner can withdraw, so nothing is locked. Stays a candidate
    (bytecode only, with its question). The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle every claim: signer 0x24d2\u2026e449 is a code constant returned by signer(), has no code, the code has the invalid-signer revert and holds 500M HELLO"
  claims: "2dd5ff3d7f9603ced18974daa9e5e30d5ca71fb5bf892c3ca599795e8a6f5ef8"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers ecrecover and requires constant 0x24d270f1 (bytecode 0x414), no writer; owner-only withdraw exists; holds 500M HELLO; signer no code; claimants lose, unfixed third-party"
  claims: "85b25583f57d9c740f72c05a2bbde5d4a522a528c7d7ec4978f950643e02e36a"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers ecrecover and requires constant 0x24d270f1 (bytecode 0x414), no writer; owner-only withdraw exists; holds 500M HELLO; signer no code; claimants lose, unfixed third-party"
  claims: "12a3d2227452a0b04231ece9e767923540a506a48cc0c38e753c03bcb79fcd3e"
related: []
---

## What happens

This contract hands out HELLO tokens on an ECDSA signature from one signer fixed in the code. If the signer's account takes real code, claims fail for good and claimants can't make it vouch. The owner can still send out the 500 million HELLO it holds by a direct call.

## Evidence

- The [contract code](https://etherscan.io/address/0x5a3e693c71381dea248b9fc6cbcad4a6de32aefb#code) holds the signer address as a constant and rejects other signers.
- It holds 500,000,000 HELLO at the block ([token](https://etherscan.io/token/0x9a8275078f9f688452c552900bc44674b115d45c)).

## Reviewer notes

### Mechanism

Unverified bytecode. claim(address,uint256,bytes32,bytes32,uint8) builds an Ethereum Signed Message hash, recovers it through the ecrecover precompile (STATICCALL with all gas), and compares the result with the immutable 0x24d270f1c5df75571d301be39160ae146bd5e449 (PUSH32 at 0x414, also returned by signer()), reverting 'MasterClaim: Invalid signer.' otherwise. It marks the drop claimed and calls transfer on the immutable HELLO token. The only SSTOREs are ownership and the claimed flag; no function writes the signer. Amended text: claimants need the key's signature and lose the token claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the signer: the signer is an immutable PUSH32 constant, not storage.
- Ruled out: fixed gas: the recovery STATICCALL forwards GAS.
- Ruled out: an ERC-1271 path: no isValidSignature selector in the code.
- Ruled out: a locked token stock: the owner sends the HELLO out by a direct call (exit) and any other caller is refused (exit-other).
- Whose tokens: the 500 million HELLO came in one payment from a team account and no claim was ever made, so nobody has put money in. Claimants lose a hand-out, not a deposit; the owner's withdraw is not counted as their way out.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the owner's withdraw was run; the tokens are the team's hand-out.
