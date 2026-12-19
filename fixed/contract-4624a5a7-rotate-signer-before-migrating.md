---
id: contract-4624a5a7-rotate-signer-before-migrating
format: 2
title: Verifier key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signatures stop verifying if the verifier account takes real code; the owner can swap the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4624a5a7b175e475920a39a8ffd5d38798bfe120'
  code: bytecode
  code_url: https://etherscan.io/address/0x4624a5a7b175e475920a39a8ffd5d38798bfe120#code
  copies: 4
  family: 85573547a1b4664dd19ddc98ed61f3bd
  upgradeable: 'no'
  admin: '0x84f1e166d7f0c4884cbff06a35600442c80ecd76'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call setVerifier to replace the verifier key before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: reqsel
  bytecode: '0x4624a5a7b175e475920a39a8ffd5d38798bfe120'
  has: 637ed1fa8f146101f457
  says: the dispatcher routes selector 0x7ed1fa8f to the request function
  for:
  - what
- id: ecr
  bytecode: '0x4624a5a7b175e475920a39a8ffd5d38798bfe120'
  has: 60019060a0016020604051602081039080840390855afa
  says: a staticcall to precompile 1 (ecrecover) with all gas forwarded
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x4624a5a7b175e475920a39a8ffd5d38798bfe120'
  has: 60c9549091506001600160a01b03808316911614610f9c57
  says: the recovered address is compared with storage slot 0xc9 and the call continues only on equality
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0x4624a5a7b175e475920a39a8ffd5d38798bfe120'
  has: 496e76616c6964207369676e6174757265
  says: the mismatch reverts with the text 'Invalid signature'
  for:
  - evidence-1
  - what
- id: verifier
  call: '0x4624a5a7b175e475920a39a8ffd5d38798bfe120'
  fn: verifier()(address)
  is: '0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c'
  says: verifier() returns the key in slot 0xc9
  for:
  - what
- id: vcode
  code: '0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c'
  is: empty
  says: the verifier account has no code at the block
  for:
  - justification
  - what
- id: no1271
  bytecode: '0x4624a5a7b175e475920a39a8ffd5d38798bfe120'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no1271b
  bytecode: '0x4624a5a7b175e475920a39a8ffd5d38798bfe120'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: setsel
  bytecode: '0x4624a5a7b175e475920a39a8ffd5d38798bfe120'
  has: 635437988d1461019b57
  says: the dispatcher routes selector 0x5437988d (setVerifier(address)) to its handler
  for:
  - action
  - justification
  - what
- id: setbody
  bytecode: '0x4624a5a7b175e475920a39a8ffd5d38798bfe120'
  has: 5b6102f9610c2a565b
  says: the setVerifier body calls the owner check first, then stores slot 0xc9
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x4624a5a7b175e475920a39a8ffd5d38798bfe120'
  fn: owner()(address)
  is: '0x84f1e166d7f0c4884cbff06a35600442c80ecd76'
  says: the owner is this account
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x84f1e166d7f0c4884cbff06a35600442c80ecd76'
  is: empty
  says: the owner account has no code, so it can send the call
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verifier key must be rotated before its account takes real code. Its request function reverts unless
    the signature recovers, with ECDSA, to the stored verifier key. The verifier is an ordinary account; one that
    takes real code stops being accepted, but an EIP-7702 delegation keeps working. The owner can replace the verifier
    with setVerifier. Call setVerifier to replace the verifier key before that key''s account moves to real code.
    INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter unsure, objections kept as the reader''s notes,
    none a failing part: use: the only call in the window is initialize on an implementation that a separate proxy
    (own owner and verifier) points at; no request was seen, so whether this address is in use could not be checked;
    what-1/whose: the card says ''request function'' (unnamed selector) and never says it is a payable payment/gift
    call, nor whose money passes through it; activity: ''1 transactions in 90 days'' is the initialize call, not
    a signed request.'
related: []
---

## What happens

Its request function reverts unless the signature recovers, with ECDSA, to the stored verifier key. The verifier is an ordinary account; one that takes real code stops being accepted, but an EIP-7702 delegation keeps working. The owner can replace the verifier with setVerifier.

## Evidence

- [Contract bytecode](https://etherscan.io/address/0x4624a5a7b175e475920a39a8ffd5d38798bfe120#code): the recovered signer must equal the stored verifier, or the call reverts with Invalid signature.

## Reviewer notes

### Mechanism

The code is unverified; read from raw bytecode. Selector 0x7ed1fa8f (a payable request function taking a struct) reaches a standard 65-byte ECDSA recovery (precompile 1, all gas forwarded, low-s bound), then compares the recovered address with storage slot 0xc9 (verifier()) and reverts with 'Invalid signature' on mismatch; the message hash is then marked used (slot 0xca map, usedMessageHashes). setVerifier(address) (0x5437988d) runs the Ownable check (slot 0x65, caller == owner), rejects the zero address and stores slot 0xc9. At the block: verifier 0x06cd2a24..., an account without code (nonce 225); owner 0x84f1e166..., also without code; not paused; the contract holds no ETH and is initialised (initialize(address) was called in block 26222278).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a verifier with code: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount for the recovery: the code forwards all gas to the precompile, so no fixed-gas issue.
- Ruled out: another function that recovers a signature: the scan finds one recovery in the code.
- Ruled out: proxy 0xf920e8944060b7cd2608fa5c3ba473c6643ded68 runs this code with its own owner and verifier: a separate row, not this card.
- Ruled out: whose money: the request function moves funds through caller-supplied calls; its flow was not traced, so whose is left empty.

### Questions

- A second reader should confirm from the raw bytecode that the request function (0x7ed1fa8f) reaches the signature check on every path to a transfer, and say whose funds it moves.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
