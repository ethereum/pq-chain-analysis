---
id: halflingsshopv2-78bc97cf-rotate-signer-before-migrating
format: 2
title: Signing keys must be rotated before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Both signed buy checks compare a recovered address with a stored key that setters can replace.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x78bc97cff7b42f3db0c0db7a57883f2263ab2b79'
  name: halflingsShopV2
  code: verified
  code_url: https://etherscan.io/address/0x78bc97cff7b42f3db0c0db7a57883f2263ab2b79#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5d3bd2b03dcd272c23f8422cd82bcba84789636f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the owner or authAddress with transferOwnership or setAuthAddress before that key's account takes
  real code.
evidence_level: source
checks:
- id: name
  source: '0x78bc97cff7b42f3db0c0db7a57883f2263ab2b79'
  file: contracts/liveContracat/halflingsShopv2.sol
  line: 250
  has: contract halflingsShopV2 is Ownable {
  says: the contract is declared halflingsShopV2
  for:
  - name
- id: eth-head
  source: '0x78bc97cff7b42f3db0c0db7a57883f2263ab2b79'
  file: contracts/liveContracat/halflingsShopv2.sol
  line: 300
  has: function buyNftUsingEth(
  says: buyNftUsingEth is declared here
  for:
  - evidence-1
  - what
- id: eth-rec
  source: '0x78bc97cff7b42f3db0c0db7a57883f2263ab2b79'
  file: contracts/liveContracat/halflingsShopv2.sol
  line: 311
  has: address receivedAddress = ECDSA.recover(message, adminSignature.signature);
  says: an address is recovered from the signature with ECDSA
  for:
  - what
- id: eth-cmp
  source: '0x78bc97cff7b42f3db0c0db7a57883f2263ab2b79'
  file: contracts/liveContracat/halflingsShopv2.sol
  line: 312
  has: require(receivedAddress == owner(), "Invalid admin signature");
  says: the recovered address must equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: pts-head
  source: '0x78bc97cff7b42f3db0c0db7a57883f2263ab2b79'
  file: contracts/liveContracat/halflingsShopv2.sol
  line: 354
  has: function buyNftUsingPoints(
  says: buyNftUsingPoints is declared here
  for:
  - evidence-2
  - what
- id: pts-cmp
  source: '0x78bc97cff7b42f3db0c0db7a57883f2263ab2b79'
  file: contracts/liveContracat/halflingsShopv2.sol
  line: 370
  has: require(ReceivedAddress == authAddress, "Invalid point signature");
  says: a second recovered address must equal authAddress
  for:
  - evidence-2
  - justification
  - what
- id: set-owner
  source: '0x78bc97cff7b42f3db0c0db7a57883f2263ab2b79'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 69
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: transferOwnership is guarded by onlyOwner
  for:
  - action
  - justification
- id: set-auth
  source: '0x78bc97cff7b42f3db0c0db7a57883f2263ab2b79'
  file: contracts/liveContracat/halflingsShopv2.sol
  line: 425
  has: function setAuthAddress(address _address) external onlyOwner {
  says: setAuthAddress is guarded by onlyOwner
  for:
  - action
  - justification
- id: owner-read
  call: '0x78bc97cff7b42f3db0c0db7a57883f2263ab2b79'
  fn: owner()(address)
  is: '0x5D3BD2B03dCd272C23F8422cD82BCbA84789636F'
  says: owner() reads this address
  for:
  - action
  - what
- id: auth-read
  call: '0x78bc97cff7b42f3db0c0db7a57883f2263ab2b79'
  fn: authAddress()(address)
  is: '0x5a79818aeeF65D356a4f7b15f78a9e7F99bA2505'
  says: authAddress reads this address
  for:
  - action
  - what
- id: owner-code
  code: '0x5d3bd2b03dcd272c23f8422cd82bcba84789636f'
  is: empty
  says: owner() has no code
  for:
  - what
- id: auth-code
  code: '0x5a79818aeef65d356a4f7b15f78a9e7f99ba2505'
  is: empty
  says: authAddress has no code
  for:
  - what
- id: owner-nonce
  nonce: '0x5d3bd2b03dcd272c23f8422cd82bcba84789636f'
  is: 165
  says: owner() has sent 165 transactions
  for:
  - notes
- id: auth-nonce
  nonce: '0x5a79818aeef65d356a4f7b15f78a9e7f99ba2505'
  is: 0
  says: authAddress has sent no transaction
  for:
  - notes
- id: pause-decl
  source: '0x78bc97cff7b42f3db0c0db7a57883f2263ab2b79'
  file: contracts/liveContracat/halflingsShopv2.sol
  line: 283
  has: bool public _isPause;
  says: _isPause is a public flag
  for:
  - what
- id: pause-read
  call: '0x78bc97cff7b42f3db0c0db7a57883f2263ab2b79'
  fn: _isPause()(bool)
  is: false
  says: _isPause reads false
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
- who: r-0x78bc97cf, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Both signed buy checks compare a recovered address with a stored key that
    setters can replace. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: source lines 311-312 and 370 (recover compared with owner()/authAddress), onlyOwner setters, owner()/authAddress calls, both codeless, _isPause read false. Signed path state stated as read (pause false, owner codeless) with per-nft guards left as a stated open question of a candidate."
  claims: "673825bb30e667a12fa0c3097bae83ec9301331cc4a9119279e8545b00ecdd2a"
related: []
---

## What happens

buyNftUsingEth compares an ECDSA-recovered address with owner(). buyNftUsingPoints also compares one with authAddress. owner() and authAddress read addresses with no code; _isPause reads false.

## Evidence

- [buyNftUsingEth](https://etherscan.io/address/0x78bc97cff7b42f3db0c0db7a57883f2263ab2b79#code) requires the recovered address to equal owner().
- [buyNftUsingPoints](https://etherscan.io/address/0x78bc97cff7b42f3db0c0db7a57883f2263ab2b79#code) requires a second recovered address to equal authAddress.

## Reviewer notes

### Mechanism

eth-rec and eth-cmp: buyNftUsingEth recovers an address and compares it with owner(). pts-cmp: buyNftUsingPoints compares a recovered address with authAddress. set-owner and set-auth show the setters and their onlyOwner guard; owner-read and auth-read show the current values; owner-code, owner-nonce, auth-code and auth-nonce show the two accounts.

### Checks

- Header facts: this address alone, at block 26,438,999.

### Questions

- The buy paths also require per-nft flags (_isNftSellPuse, _isSeedBurn), a supply and a time that the signed input names; they cannot be read without a chosen nft id, so the state of those guards is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
