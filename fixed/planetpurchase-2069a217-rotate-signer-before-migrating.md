---
id: planetpurchase-2069a217-rotate-signer-before-migrating
format: 2
title: Planet sale refuses purchases if its invoice signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2069a217708ea638c400c0dfdccf863286dd0841'
  name: PlanetPurchase
  code: verified
  code_url: https://etherscan.io/address/0x6761678b74961f13dc2a4cc3141c2a15f41f11f3#code
  proxy_of: '0x6761678b74961f13dc2a4cc3141c2a15f41f11f3'
  copies: 2
  family: 24e2546a1e7f6115cae4d18b9838812c
  upgradeable: 'yes'
  admin: '0xc12e91587890a421203d20dda8dadc353dac87bf'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the invoice signer with setSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6761678b74961f13dc2a4cc3141c2a15f41f11f3'
  file: contracts/PlanetPurchase.sol
  line: 97
  has: if (ecrecover(keccak256(invoice), v, r, s) == _signer) {
  says: the invoice is recovered with ecrecover and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0x6761678b74961f13dc2a4cc3141c2a15f41f11f3'
  file: contracts/PlanetPurchase.sol
  line: 134
  has: revert("The signatures are different");
  says: a signature from any other address reverts the purchase
  for:
  - evidence-1
  - what
- id: pay
  source: '0x6761678b74961f13dc2a4cc3141c2a15f41f11f3'
  file: contracts/PlanetPurchase.sol
  line: 115
  has: SafeERC20Upgradeable.safeTransferFrom(_USDT, msg.sender, _treasury, price);
  says: a signed purchase moves the price in USDT from the buyer to the treasury
  for:
  - what
- id: setter
  source: '0x6761678b74961f13dc2a4cc3141c2a15f41f11f3'
  file: contracts/PlanetPurchase.sol
  lines:
  - 157
  - 160
  has: function setSigner(address signer) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x2069a217708ea638c400c0dfdccf863286dd0841'
  fn: owner()(address)
  is: '0xc12e91587890a421203d20dda8dadc353dac87bf'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xc12e91587890a421203d20dda8dadc353dac87bf'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xc12e91587890a421203d20dda8dadc353dac87bf'
  is: 138
  says: the owner has sent 138 transactions, so its key is live
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x2069a217708ea638c400c0dfdccf863286dd0841'
  fn: _signer()(address)
  is: '0x97700fcd66c5b39a8c6fce90ac43fbe65da060f7'
  says: the stored invoice signer
  for:
  - notes
- id: signercode
  code: '0x97700fcd66c5b39a8c6fce90ac43fbe65da060f7'
  is: empty
  says: the signer has no code today
  for:
  - notes
- id: activated
  call: '0x2069a217708ea638c400c0dfdccf863286dd0841'
  fn: _activated()(bool)
  is: true
  says: the sale is activated
  for:
  - what
- id: endround
  call: '0x2069a217708ea638c400c0dfdccf863286dd0841'
  fn: _endRound()(uint32)
  is: 10
  says: the last round of the sale is 10
  for:
  - what
- id: round
  storage: '0x2069a217708ea638c400c0dfdccf863286dd0841'
  slot: '0xca'
  is: '0x0000000a00000000000000566687634e97a55ad4e6eb2759dd174c54f3d83cf7'
  says: current round 10, 86 sold in it, and the treasury address
  for:
  - what
- id: attempt
  call: '0x2069a217708ea638c400c0dfdccf863286dd0841'
  fn: requestPurchase(bytes,uint8,bytes32,bytes32)()
  args:
  - '0x31'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: The signatures are different
  says: a purchase with a wrong signature passes every earlier guard and fails at the signer comparison
  for:
  - evidence-1
  - what
- id: endsetter
  source: '0x6761678b74961f13dc2a4cc3141c2a15f41f11f3'
  file: contracts/PlanetPurchase.sol
  lines:
  - 183
  - 186
  has: function setEndRound(uint32 round) external onlyOwner {
  says: the owner can move the last round of the sale
  for:
  - notes
- id: usdt
  call: '0x2069a217708ea638c400c0dfdccf863286dd0841'
  fn: _USDT()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the payment token is Tether USD
  for:
  - notes
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2069a217708ea638c400c0dfdccf863286dd0841'
  is: 0
  says: the proxy holds no USDT
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2069a217708ea638c400c0dfdccf863286dd0841'
  is: 0
  says: the proxy holds no ETH
  for:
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
- who: r-2069a217, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''the sale is active'' omits the dormancy; the last purchase (planet 1086) is recorded
    at block 19,048,937 and none since, so the card should say the sale is open but has had no purchase since that
    block (and Activity can be stated from it)'
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PlanetPurchase proxy: a purchase pays USDT only with an invoice signed by one stored ECDSA key (no
    code, nonce 0), no ERC-1271; the live owner (138 transactions) can replace it with setSigner. Migration notice,
    PQ-17, INFORMATIONAL. The refuter objected that the card should call the sale dormant because no purchase happened
    since block 19,048,937; the reader kept the card as written: live, dormant and closed describe the guards read
    at the block (AGENTS.md, Stating a fact 7), and every guard passes there (a test purchase fails only at the
    signature), so the path is live; past use does not change that.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: requestPurchase compares ecrecover with stored _signer (PlanetPurchase.sol:97, revert :134); owner-only setSigner (:157); sale live at block: activated, round 10 of 10, wrong-sig call reverts at check"
  claims: "d0369fd0e13bcd5f1ca859f61b8709f8fe31d5718e2f824e3817bbc92d60a126"
related: []
---

## What happens

This planet sale takes a buyer's USDT only with an invoice signed by one stored ECDSA key; the sale is active, in round 10 of 10. If that key's account moves to real code, purchases revert until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [requestPurchase](https://etherscan.io/address/0x6761678b74961f13dc2a4cc3141c2a15f41f11f3#code) compares the ECDSA signer of the invoice with the stored signer and reverts otherwise.
- The [owner](https://etherscan.io/address/0xc12e91587890a421203d20dda8dadc353dac87bf), a key that has sent transactions, can replace the signer with setSigner.

## Reviewer notes

### Mechanism

requestPurchase (PlanetPurchase.sol, lines 84-136) requires _activated, a set _signer and _treasury, then recovers keccak256(invoice) with ecrecover and compares it with _signer (line 97); a mismatch reverts (line 134). On a match it parses the invoice, checks the round against _curRound and _endRound, and moves the price in USDT from the caller to the treasury (line 115). setSigner (lines 157-160, onlyOwner) replaces the key; setEndRound (lines 183-186) lets the owner extend the sale. The proxy is UUPS; _authorizeUpgrade is onlyOwner (line 58).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: requestPurchase has none (lines 84-136).
- Ruled out: a closed path: at the block the sale is activated, _curRound is 10 with 86 sold this round and _endRound is 10, and a call with a wrong signature reaches the signature check and reverts there; after round 10 fills the owner can raise _endRound.
- Ruled out: a direct path: sendTreasury pays the treasury without a signature but records no purchase (lines 138-143).
- Ruled out: funds held: the proxy holds 0 ETH and 0 USDT at the block; payments go straight to the treasury, so value.whose stays empty.
- Ruled out: the signer key state: 0x97700fcd66c5b39a8c6fce90ac43fbe65da060f7 has no code and nonce 0, so it signs off chain only and is live as presumed.
- Ruled out: unused address: this proxy is initialized and set up (signer, treasury, USDT); copies tables list one other address of the same deployer, not reviewed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
