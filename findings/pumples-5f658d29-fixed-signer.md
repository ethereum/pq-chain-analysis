---
id: pumples-5f658d29-fixed-signer
format: 2
title: Signed mints trust two signer addresses stored at deployment
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe'
  name: Pumples
  code: verified
  code_url: https://etherscan.io/address/0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6d2251dc0db0a5b67e224975124727b7e9dab73d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: "Keep the mint signers' accounts plain, or don't reopen the signed mints once one takes real code."
evidence_level: source
checks:
- id: name
  source: '0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe'
  file: Pumples.sol
  line: 2363
  has: contract Pumples is Ownable
  says: the contract declaration line
  for:
  - name
- id: wl-head
  source: '0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe'
  file: Pumples.sol
  line: 2414
  has: function WLMint(
  says: the whitelist mint function header
  for:
  - evidence-1
  - what
- id: pub-head
  source: '0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe'
  file: Pumples.sol
  line: 2435
  has: function publicSaleMint(
  says: the public mint function header
  for:
  - evidence-2
  - what
- id: wl-cmp
  source: '0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe'
  file: Pumples.sol
  lines:
  - 2414
  - 2432
  has: if(signerAddressWL != keccak256(
  says: WLMint compares the stored whitelist signer with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: pub-cmp
  source: '0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe'
  file: Pumples.sol
  lines:
  - 2435
  - 2456
  has: if(signerAddressPublic != keccak256(
  says: publicSaleMint compares the stored public signer with the recovered address
  for:
  - evidence-2
  - justification
  - what
- id: ecrec
  source: '0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe'
  file: Pumples.sol
  line: 1034
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with ecrecover
  for:
  - what
- id: ctor-wl
  source: '0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe'
  file: Pumples.sol
  line: 2399
  has: signerAddressWL = _signerAddressWL;
  says: the constructor stores the whitelist signer
  for:
  - action
  - justification
  - what
  - action
- id: ctor-pub
  source: '0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe'
  file: Pumples.sol
  line: 2400
  has: signerAddressPublic = _signerAddressPublic;
  says: the constructor stores the public signer
  for:
  - action
  - justification
  - what
  - action
- id: enum
  source: '0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe'
  file: Pumples.sol
  lines:
  - 2371
  - 2376
  has: GeneralSale
  says: the step enum
  for:
  - what
- id: step-wl
  source: '0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe'
  file: Pumples.sol
  lines:
  - 2414
  - 2432
  has: if(sellingStep != Step.GeneralSale) revert Unauthorized();
  says: WLMint reverts unless the step is GeneralSale
  for:
  - what
- id: step-pub
  source: '0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe'
  file: Pumples.sol
  lines:
  - 2435
  - 2456
  has: if(sellingStep != Step.GeneralSale) revert Unauthorized();
  says: publicSaleMint reverts unless the step is GeneralSale
  for:
  - what
- id: step
  call: '0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe'
  fn: sellingStep()(uint8)
  is: 0
  says: the selling step reads 0
  for:
  - what
- id: slot-wl
  storage: '0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe'
  slot: 16
  is: '0x0000000000000000000000006d5cffbcbef82b9e7e302a195ffdb282c188addb'
  says: the slot read as the whitelist signer
  for:
  - what
- id: slot-pub
  storage: '0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe'
  slot: 17
  is: '0x000000000000000000000000d88306b19a660836379dab1845624b3a87998917'
  says: the slot beside it
  for:
  - what
- id: code-wl
  code: '0x6d5cffbcbef82b9e7e302a195ffdb282c188addb'
  is: empty
  says: the whitelist signer has no code
  for:
  - what
- id: code-pub
  code: '0xd88306b19a660836379dab1845624b3a87998917'
  is: empty
  says: the public signer has no code
  for:
  - what
- id: nonce-wl
  nonce: '0x6d5cffbcbef82b9e7e302a195ffdb282c188addb'
  min: 1
  says: the whitelist signer has sent transactions
  for:
  - what
- id: nonce-pub
  nonce: '0xd88306b19a660836379dab1845624b3a87998917'
  min: 1
  says: the public signer has sent transactions
  for:
  - what
- id: diff-ok
  call: '0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe'
  fn: WLMint(address,uint256,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1
  - '0xc23f63b61fb62b61b7771f617073ab25a05ce1a986d8e02de50cbb8b0e2f5caa57b8cf905458ac914eeac2bca120e88c29557e4dd6726da35e910f35cadb4dab1b'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000013': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000010': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: with the step at 1 and the slot set to the address of a known key, that key's signature passes
  is: []
  for:
  - what
- id: diff-plain
  call: '0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe'
  fn: WLMint(address,uint256,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1
  - '0xc23f63b61fb62b61b7771f617073ab25a05ce1a986d8e02de50cbb8b0e2f5caa57b8cf905458ac914eeac2bca120e88c29557e4dd6726da35e910f35cadb4dab1b'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000013': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000010': '0x0000000000000000000000005555555555555555555555555555555555555555'
  says: the same call with the slot set to another address with no code reverts Unauthorized
  reverts_with: '0x82b42900'
  for:
  - notes
- id: diff-stub
  call: '0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe'
  fn: WLMint(address,uint256,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1
  - '0xc23f63b61fb62b61b7771f617073ab25a05ce1a986d8e02de50cbb8b0e2f5caa57b8cf905458ac914eeac2bca120e88c29557e4dd6726da35e910f35cadb4dab1b'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000013': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000010': '0x0000000000000000000000005555555555555555555555555555555555555555'
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call with code that answers the magic value at that address still reverts Unauthorized
  reverts_with: '0x82b42900'
  for:
  - notes
- id: "who-sends"
  source: "0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe"
  file: "Pumples.sol"
  line: 2423
  has: "bytes32(uint256(uint160(msg.sender)))"
  says: "WLMint acts for its sender: minters send it with the signature"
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
- who: r-5f658d29, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Both mints compare a recovered address with a signer address that the constructor
    stored.; the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: both compares and constructor stores by source checks, signers have no code and nonce>=1, step reads 0 and both mints revert unless GeneralSale (enum, step checks). Closed state at the block is stated from the guard read."
  claims: "be974a1f580b8b6701ab4d187e2784b66ec0e9d33cb7026543256d7a081a02a1"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness; the action rests on the checks that show the signer fixed in code"
  claims: "a9535490e17c85ae678cb7f63fb17fb704ace79feb132bb82d930a7300dde920"
related: []
---

## What happens

The whitelist and public mints need an ECDSA signature of a signer the constructor sets. If its account takes real code, both fail and minters can't make it vouch; an EIP-7702 delegation still works. Both mints are off at the block.

## Evidence

- [WLMint](https://etherscan.io/address/0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe#code) compares the stored whitelist signer with the recovered address.
- [publicSaleMint](https://etherscan.io/address/0x5f658d29a3b03cf70f04cdd8e44bd0b168885cfe#code) compares the stored public signer with the recovered address.

## Reviewer notes

### Mechanism

ctor-wl and ctor-pub store the two signer addresses; wl-cmp and pub-cmp compare each with the recovered address; ecrec is the recovery; diff-ok shows that the whitelist signer sits in the slot slot-wl reads. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An owner address that holds code answering the ERC-1271 magic value does not make a signature by another key pass: diff-stub, with diff-plain as the same call without that code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the action was empty; filled (#6011).
