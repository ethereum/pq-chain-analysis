---
id: paymentgateway-85fbc426-rotate-signer-before-migrating
format: 2
title: Payment quote signer must rotate its key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Quotes work until the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x85fbc426381c95cbbc3909bb9f866b454dd9262f'
  name: PaymentGateway
  code: verified
  code_url: https://etherscan.io/address/0x85fbc426381c95cbbc3909bb9f866b454dd9262f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x469d827f979833c993f68d80ad8fe8d7bb29273e'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Call the quote-signer setter with a new key before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: stored
  call: '0x85fbc426381c95cbbc3909bb9f866b454dd9262f'
  fn: quoteSigner()(address)
  is: '0xd1c46c402b2e0ba07cc33057ae8115ed14dbd7f2'
  says: the stored quote signer
  for:
  - justification
- id: stslot
  storage: '0x85fbc426381c95cbbc3909bb9f866b454dd9262f'
  slot: 5
  is: '0xd1c46c402b2e0ba07cc33057ae8115ed14dbd7f2'
  says: slot 5 holds the quote signer
  for:
  - notes
- id: refuse
  call: '0x85fbc426381c95cbbc3909bb9f866b454dd9262f'
  fn: pay(bytes32,address,uint256,uint256,bytes)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 1000000
  - 4000000000
  - '0xcc07fc707552f0d7a487d5980d04b5c804b45019456ac0c6b921680eb50825ae5f008f8d0145fd75f52937e0f82efcf46c2bc88bb828d9312ab72f0c7dd7109f1b'
  from: '0x1111111111111111111111111111111111111111'
  says: a quote signed by another key is refused with this revert data
  reverts_with: '0xf8618030'
  for:
  - evidence-1
  - what
- id: accept
  call: '0x85fbc426381c95cbbc3909bb9f866b454dd9262f'
  fn: pay(bytes32,address,uint256,uint256,bytes)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 1000000
  - 4000000000
  - '0xcc07fc707552f0d7a487d5980d04b5c804b45019456ac0c6b921680eb50825ae5f008f8d0145fd75f52937e0f82efcf46c2bc88bb828d9312ab72f0c7dd7109f1b'
  from: '0x1111111111111111111111111111111111111111'
  says: with the signer slot set to the quote's key, the call gets past the signature check and fails later at the
    token transfer
  reverts_with: 'ERC20: transfer amount exceeds allowance'
  override:
    '0x85fbc426381c95cbbc3909bb9f866b454dd9262f':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000009017918fdcb0b7e4261dfd6f8f4c3bc37e47fdee'
  for:
  - evidence-1
  - what
- id: scode
  code: '0xd1c46c402b2e0ba07cc33057ae8115ed14dbd7f2'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: snonce
  nonce: '0xd1c46c402b2e0ba07cc33057ae8115ed14dbd7f2'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: owner
  call: '0x85fbc426381c95cbbc3909bb9f866b454dd9262f'
  fn: owner()(address)
  is: '0x469d827f979833c993f68d80ad8fe8d7bb29273e'
  says: the owner
  for:
  - action
  - what
  - whose
- id: ocode
  code: '0x469d827f979833c993f68d80ad8fe8d7bb29273e'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: setter
  call: '0x85fbc426381c95cbbc3909bb9f866b454dd9262f'
  fn: setQuoteSigner(address)()
  args:
  - '0x2222222222222222222222222222222222222222'
  from: '0x469d827f979833c993f68d80ad8fe8d7bb29273e'
  is: []
  says: the owner can call the setter
  for:
  - action
  - justification
  - what
  - whose
- id: setter-other
  call: '0x85fbc426381c95cbbc3909bb9f866b454dd9262f'
  fn: setQuoteSigner(address)()
  args:
  - '0x2222222222222222222222222222222222222222'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x118cdaa7'
  says: another address is refused
  for:
  - action
  - justification
  - what
- id: nopause
  selector: '0x85fbc426381c95cbbc3909bb9f866b454dd9262f'
  fn: paused()
  absent: true
  says: no paused() function
  for:
  - notes
- id: name-src
  source: '0x85fbc426381c95cbbc3909bb9f866b454dd9262f'
  file: src/PaymentGateway.sol
  line: 23
  has: contract PaymentGateway is Ownable2Step
  says: the verified source defines the contract PaymentGateway
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-85fbc426, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: header: card says Code: verified with an Etherscan link, but the dossier facts read verified=false
    (no name); contract.code should be bytecode (the card was edited after this answer)'
- who: reader-84, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated to INFORMATIONAL PQ-17: the quote signer is a backend key whose account taking real
    code ends quotes; only the owner can replace it first; live as read; name read from the verified source by a
    check.'
- who: "reader-84"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pay (PaymentGateway.sol:75-86) needs ECDSA.tryRecover == quoteSigner, no ERC-1271; onlyOwner setQuoteSigner (l.117); refuse/accept/setter checks pass; live: no pause, guards pass."
  claims: "eab36b126fe12f37ffc591eab394d0e4322b5f19b56ca4469f5b3e34e72d3e16"
related: []
---

## What happens

A payment function accepts a quote only if it is signed by the stored quote-signer key. The signer has no code and has sent nothing. The owner can replace the key; if the signer's account takes real code, quotes stop counting. An EIP-7702 delegation keeps working.

## Evidence

- [Contract bytecode](https://etherscan.io/address/0x85fbc426381c95cbbc3909bb9f866b454dd9262f#code): a quote signed by the stored key passes the check; the same quote by another key reverts.

## Reviewer notes

### Mechanism

refuse and accept: the same signed quote reverts while the stored signer is another key and gets past the signature check once the stored signer is that key (slot 5 overridden). stored shows the signer in slot 5; setter and setter-other show the owner-only replacement.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Live at the block: accept reaches the token transfer, so the allowed-token, expiry and already-paid guards pass for the tested quote (token ok: allowed, unpaid).
- Ruled out: No pause function: selector paused() absent (nopause).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
