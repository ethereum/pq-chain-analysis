---
id: choconft-0d99d116-fixed-signer
format: 2
title: Signature check compares with a signer set in the constructor
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, token owners lose the signed opening and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d99d116b9f774587b7dd9af8fe1d152bda55b4b'
  name: ChocoNFT
  code: verified
  code_url: https://etherscan.io/address/0x0d99d116b9f774587b7dd9af8fe1d152bda55b4b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2e77fee2b5a3946f19287e057badaeac80dba292'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: "Keep the signer's account free of real code (an EIP-7702 delegation still works), or deploy a new contract with another signer first."
evidence_level: source
checks:
- id: open-header
  source: '0x0d99d116b9f774587b7dd9af8fe1d152bda55b4b'
  file: ChocoNFT.sol
  has: function open(uint256 _id, bool _hasTicket, bytes memory _signature)
  says: the signed function is open
  line: 137
  for:
  - what
- id: verify-header
  source: '0x0d99d116b9f774587b7dd9af8fe1d152bda55b4b'
  file: ChocoNFT.sol
  has: function verifyOpenSignature(
  says: open calls a function that verifies the signature
  line: 218
  for:
  - evidence-1
- id: verify-call
  source: '0x0d99d116b9f774587b7dd9af8fe1d152bda55b4b'
  file: ChocoNFT.sol
  has: verifyOpenSignature(_id, _hasTicket, _signature);
  says: open passes its signature to that function
  line: 142
  for:
  - what
- id: recover
  source: '0x0d99d116b9f774587b7dd9af8fe1d152bda55b4b'
  file: ChocoNFT.sol
  has: (address _signedBy,) = hashed.tryRecover(_signature);
  says: the signature is recovered to an address
  line: 229
  for:
  - what
- id: compare
  source: '0x0d99d116b9f774587b7dd9af8fe1d152bda55b4b'
  file: ChocoNFT.sol
  has: require(_signedBy == signer, "ChocoNFT#INVALID-SIGN-2");
  says: the recovered address is compared with the stored signer
  line: 231
  for:
  - evidence-1
  - justification
  - what
  - action
- id: verify-whole
  source: '0x0d99d116b9f774587b7dd9af8fe1d152bda55b4b'
  file: ChocoNFT.sol
  has: function verifyOpenSignature(
  says: the whole verification function, read as one block
  lines:
  - 218
  - 232
  for:
  - notes
- id: declared
  source: '0x0d99d116b9f774587b7dd9af8fe1d152bda55b4b'
  file: ChocoNFT.sol
  has: address signer;
  says: the signer is a stored address
  line: 44
  for:
  - notes
- id: ctor
  source: '0x0d99d116b9f774587b7dd9af8fe1d152bda55b4b'
  file: ChocoNFT.sol
  has: signer = _signer;
  says: the constructor writes the signer
  line: 56
  for:
  - what
  - action
- id: signer-slot
  storage: '0x0d99d116b9f774587b7dd9af8fe1d152bda55b4b'
  slot: '0x13'
  is: '0x0000000000000000000000008f1bba5ee346b637bc93102cc1b8009893c888a5'
  says: storage slot 19 reads this address
  for:
  - justification
  - what
- id: signer-code
  code: '0x8f1bba5ee346b637bc93102cc1b8009893c888a5'
  is: empty
  says: the address in slot 19 has no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x8f1bba5ee346b637bc93102cc1b8009893c888a5'
  is: 0
  says: the address in slot 19 has sent no transaction
  for:
  - justification
  - what
- id: owner-of-1
  call: '0x0d99d116b9f774587b7dd9af8fe1d152bda55b4b'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x2E77fEE2B5a3946f19287e057bADAEac80Dba292'
  says: token 1 has an owner at the block
  for:
  - what
- id: diff-pass
  call: '0x0d99d116b9f774587b7dd9af8fe1d152bda55b4b'
  fn: open(uint256,bool,bytes)()
  args:
  - 1
  - false
  - '0x177ab6fd9ad02bc2b2919617a1a1bc976053530724d994c8e46ff0059a9055f151fb398649d097a6dff5840c95124f5ad46947272e0ce0de858400d1be572d0a1c'
  from: '0x2E77fEE2B5a3946f19287e057bADAEac80Dba292'
  override:
    '0x0d99d116b9f774587b7dd9af8fe1d152bda55b4b':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000013': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: ''
  says: with slot 19 set to the signing throwaway key's address, open with its signature runs without reverting
  for:
  - what
- id: diff-fail
  call: '0x0d99d116b9f774587b7dd9af8fe1d152bda55b4b'
  fn: open(uint256,bool,bytes)()
  args:
  - 1
  - false
  - '0x177ab6fd9ad02bc2b2919617a1a1bc976053530724d994c8e46ff0059a9055f151fb398649d097a6dff5840c95124f5ad46947272e0ce0de858400d1be572d0a1c'
  from: '0x2E77fEE2B5a3946f19287e057bADAEac80Dba292'
  override:
    '0x0d99d116b9f774587b7dd9af8fe1d152bda55b4b':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000013': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c9'
  reverts_with: ChocoNFT#INVALID-SIGN-2
  says: the same call with slot 19 set to a different address reverts with the compare message
  for:
  - what
- id: no-1271
  selector: '0x0d99d116b9f774587b7dd9af8fe1d152bda55b4b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract's runtime code has no isValidSignature selector
  for:
  - notes
- id: owner-line
  source: '0x0d99d116b9f774587b7dd9af8fe1d152bda55b4b'
  file: ChocoNFT.sol
  line: 141
  has: require(owner == _msgSender()
  says: open requires the token's owner to equal the caller
  for:
  - what
- id: "who-sends"
  source: "0x0d99d116b9f774587b7dd9af8fe1d152bda55b4b"
  file: "ChocoNFT.sol"
  line: 141
  has: "require(owner == _msgSender(), \"ChocoNFT#NOT-YOURS\");"
  says: "open acts for its sender: token owners send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x0d99d116, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Migration notice: the recovered address is compared with a stored signer
    with no code and no sent transactions. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: compare (line 231), recover, ctor (line 56), signer-slot/code/nonce, owner-line (line 141); Other callers are not read and the open question keeps it a candidate (rule 6: states what it reads, no live/dormant claim made)."
  claims: "a78d698a1c568367b957f38ca95e5bad677a389f7aa8a5bbd0109166338b31c7"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyOpenSignature compares tryRecover to the signer set in ctor (lines 56, 229-231); diff-pass shows open live at block; no setter or ERC-1271; owners lose, unfixed third-party"
  claims: "0e658c0994252f8419a5a4a4457281c7a07ece4519ea3fe2943c1c8a21f97748"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyOpenSignature compares tryRecover to the signer set in ctor (lines 56, 229-231); diff-pass shows open live at block; no setter or ERC-1271; owners lose, unfixed third-party"
  claims: "839f25f5f5007e78ea311540a58649281af3127952526a0eebf900063c257fd8"
related: []
---

## What happens

A token's owner opens a ChocoNFT only with an ECDSA signature from one signer stored at deployment. If the signer's account takes real code, opening fails for good and token owners can't make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [verifyOpenSignature](https://etherscan.io/address/0x0d99d116b9f774587b7dd9af8fe1d152bda55b4b#code) compares the recovered address with the stored signer (line 231).

## Reviewer notes

### Mechanism

open-header and verify-call show open passes the signature to the verifier; recover and compare show the recovered address is compared with the stored signer; diff-pass and diff-fail show slot 19 is that signer; ctor shows the constructor write. Amended text: token owners need the key's signature and lose the signed opening when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-1271: the selector of isValidSignature(bytes32,bytes) is absent from the runtime code.
- The run was made from the owner of token 1; every holder's call goes through the same check. No money is behind it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
