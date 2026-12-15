---
id: signkeyscrowdsale-549625da-rotate-signer-before-migrating
format: 2
title: Stored signer key must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: The stored signer is compared with a recovered address; the owner can replace it, so it is a notice.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x549625daffb561b0b9062029f9dd438f37646b1c'
  name: SignkeysCrowdsale
  code: verified
  code_url: https://etherscan.io/address/0x549625daffb561b0b9062029f9dd438f37646b1c#code
  copies: 4
  family: 8700fed59c2df11fb598dd27a6e52392
  upgradeable: 'no'
  admin: '0xa790ecce7988cf8e84eac0930805aee164394b66'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignerAddress before its account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x549625daffb561b0b9062029f9dd438f37646b1c'
  file: SignkeysCrowdsale.sol
  line: 965
  has: contract SignkeysCrowdsale is Ownable
  says: the contract's declared name
  for:
  - name
- id: recover
  source: '0x549625daffb561b0b9062029f9dd438f37646b1c'
  file: SignkeysCrowdsale.sol
  line: 1086
  has: address receivedSigner = ecrecover(
  says: buyTokens recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x549625daffb561b0b9062029f9dd438f37646b1c'
  file: SignkeysCrowdsale.sol
  line: 1093
  has: require(receivedSigner == signer,
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: balreq
  source: '0x549625daffb561b0b9062029f9dd438f37646b1c'
  file: SignkeysCrowdsale.sol
  line: 1096
  has: require(signkeysToken.balanceOf(this) >= tokensAmount
  says: the sale contract's token balance must cover the purchase
  for:
  - what
- id: setter
  source: '0x549625daffb561b0b9062029f9dd438f37646b1c'
  file: SignkeysCrowdsale.sol
  line: 1035
  has: function setSignerAddress(address _signer) external onlyOwner {
  says: setSignerAddress is owner-only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x549625daffb561b0b9062029f9dd438f37646b1c'
  fn: signer()(address)
  is: '0x0b30df42e49d3906f0c50916d6e99727b58a8650'
  says: the stored signer
  for:
  - notes
- id: owner
  call: '0x549625daffb561b0b9062029f9dd438f37646b1c'
  fn: owner()(address)
  is: '0xa790ecce7988cf8e84eac0930805aee164394b66'
  says: the owner
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0x0b30df42e49d3906f0c50916d6e99727b58a8650'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: ownercode
  code: '0xa790ecce7988cf8e84eac0930805aee164394b66'
  is: empty
  says: the owner account has no code
  for:
  - action
  - what
- id: signernonce
  nonce: '0x0b30df42e49d3906f0c50916d6e99727b58a8650'
  is: 3
  says: the signer account has sent 3 transactions
  for:
  - notes
- id: ownernonce
  nonce: '0xa790ecce7988cf8e84eac0930805aee164394b66'
  is: 1979
  says: the owner account has sent 1979 transactions
  for:
  - notes
- id: tokbal
  call: '0x4993bc704ab81e5826e7cd5ca71ebf3f66e98505'
  fn: balanceOf(address)(uint256)
  args:
  - '0x549625daffb561b0b9062029f9dd438f37646b1c'
  is: '0'
  says: the sale contract's balance of the token it sells
  for:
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
- who: r-0x549625da, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored signer is compared with a recovered address; the owner can replace
    it, so it is a notice.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SignkeysCrowdsale.sol:1086-1093 ecrecover compared with stored signer; setSignerAddress onlyOwner (1035); signer and owner no code; token balance 0 vs line 1096."
  claims: "d96cb4d8b6b57b109601ef254388f4dc2c521d04d4f0287dcb1d0c12ff7c7e31"
related: []
---

## What happens

buyTokens recovers a signature with ecrecover and requires the result to equal the stored signer. The owner can replace that signer with setSignerAddress. Both accounts read as having no code. The sale contract's token balance reads 0; buyTokens requires it to cover the purchase.

## Evidence

- [buyTokens](https://etherscan.io/address/0x549625daffb561b0b9062029f9dd438f37646b1c#code) compares the recovered address with the stored signer.
- [setSignerAddress](https://etherscan.io/address/0x549625daffb561b0b9062029f9dd438f37646b1c#code) is declared with the onlyOwner modifier.

## Reviewer notes

### Mechanism

recover and cmp show buyTokens recovering with ecrecover and comparing to the stored signer. setter and owner show who may replace it. signer, signercode and signernonce show the current signer and its account; ownercode and ownernonce the owner account.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: tokbal and balreq: the sale contract's token balance reads 0 and buyTokens requires it to cover the purchase; the token's paused flag is not stated here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
