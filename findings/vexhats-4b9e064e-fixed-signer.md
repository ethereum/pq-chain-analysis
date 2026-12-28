---
id: vexhats-4b9e064e-fixed-signer
format: 2
title: Signed mint stops if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b9e064ede895436f629c663038bb7fa5dc3f2f4'
  name: VEXHATS
  code: verified
  code_url: https://etherscan.io/address/0x4b9e064ede895436f629c663038bb7fa5dc3f2f4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1ae104a55e26a564522663ed26e55e6f69d14556'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: "Keep the mint signer's account plain, or don't raise the maximum supply once it takes real code."
evidence_level: source
checks:
- id: name
  source: '0x4b9e064ede895436f629c663038bb7fa5dc3f2f4'
  file: contracts/vex.sol
  line: 10
  has: contract VEXHATS is Ownable, ERC721A {
  says: the contract is named VEXHATS
  for:
  - name
- id: decl
  source: '0x4b9e064ede895436f629c663038bb7fa5dc3f2f4'
  file: contracts/vex.sol
  line: 14
  has: address public sender = 0xA65aae78EdEF916d4102BA7b5672068C0D35fbff;
  says: the sender address is set at its declaration
  for:
  - action
  - evidence-1
  - justification
  - what
  - action
- id: recover
  source: '0x4b9e064ede895436f629c663038bb7fa5dc3f2f4'
  file: contracts/vex.sol
  lines:
  - 91
  - 93
  has: .recover(signature);
  says: verifySignature compares sender with the address recovered from the signature
  for:
  - evidence-1
  - justification
  - what
- id: mintfn
  source: '0x4b9e064ede895436f629c663038bb7fa5dc3f2f4'
  file: contracts/vex.sol
  line: 40
  has: require(verifySignature(signature)
  says: mint requires verifySignature to pass
  for:
  - what
- id: signer
  call: '0x4b9e064ede895436f629c663038bb7fa5dc3f2f4'
  fn: sender()(address)
  is: '0xA65aae78EdEF916d4102BA7b5672068C0D35fbff'
  says: the stored sender at the block
  for:
  - what
- id: scode
  code: '0xa65aae78edef916d4102ba7b5672068c0d35fbff'
  is: empty
  says: the sender has no code at the block
  for:
  - what
- id: snonce
  nonce: '0xa65aae78edef916d4102ba7b5672068c0d35fbff'
  is: 430
  says: the sender has sent 430 transactions
  for:
  - what
- id: supply
  call: '0x4b9e064ede895436f629c663038bb7fa5dc3f2f4'
  fn: totalSupply()(uint256)
  is: '63'
  says: total supply reads 63
  for:
  - what
- id: max
  call: '0x4b9e064ede895436f629c663038bb7fa5dc3f2f4'
  fn: maxSupply()(uint256)
  is: '63'
  says: max supply reads 63
  for:
  - what
- id: setmax
  source: '0x4b9e064ede895436f629c663038bb7fa5dc3f2f4'
  file: contracts/vex.sol
  line: 78
  has: function setMaxSupply( uint256 _maxSupply) external onlyOwner {
  says: setMaxSupply carries the onlyOwner modifier
  for:
  - action
  - what
  - action
- id: mintdef
  source: '0x4b9e064ede895436f629c663038bb7fa5dc3f2f4'
  file: contracts/vex.sol
  line: 38
  has: function mint(uint256 quantity, uint256 id, bytes calldata signature) external payable {
  says: the header of the mint function
  for:
  - what
- id: "who-sends"
  source: "0x4b9e064ede895436f629c663038bb7fa5dc3f2f4"
  file: "contracts/vex.sol"
  line: 46
  has: "_mint(msg.sender, quantity);"
  says: "mint acts for its sender: minters send it with the signature"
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
- who: r-0x4b9e064e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The mint signature must recover to an address set at its declaration; a
    key that takes real code no longer recovers.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: vex.sol:14 fixes sender, :91-93 recover compares it, :40 mint requires it; sender has no code, nonce 430; supply 63 = max 63 (guard :41), setMaxSupply onlyOwner (:78)."
  claims: "1d08836a75d20e41afd8b87330e346b89f508bbb622226b393a6a044ef2dafe9"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness; the action rests on the checks that show the signer fixed in code"
  claims: "33e40712036da3be1dd96fea379eabab440b8c76bb47c148104013bd402028b9"
related: []
---

## What happens

Mints need an ECDSA signature of one address written in the code. If its account takes real code, mints fail and minters can't make it vouch; an EIP-7702 delegation still works. All 63 tokens are minted; the owner can raise the maximum.

## Evidence

- [verifySignature](https://etherscan.io/address/0x4b9e064ede895436f629c663038bb7fa5dc3f2f4#code) compares the stored sender with the address recovered from the signature.

## Reviewer notes

### Mechanism

decl: sender is assigned at its declaration. recover: verifySignature compares it with the recovered address. mintfn: mint calls verifySignature. signer, scode, snonce: the stored value, its code and nonce at the block. supply, max: the two counters read 63; setmax: the header line of setMaxSupply. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: recover: lines 91-93 hold the whole of verifySignature, whose compare is the recovered address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the action was empty; filled (#6011).
