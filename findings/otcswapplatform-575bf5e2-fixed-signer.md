---
id: otcswapplatform-575bf5e2-fixed-signer
format: 2
title: OTC swap deals refuse buyers once the deal's signer has real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a deal's signer moves to real code; the seller can then cancel and get the deposit
  back.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x575bf5e2cedf90751115d827ba03b2f4f732b291'
  name: OTCSwapPlatform
  code: verified
  code_url: https://etherscan.io/address/0x575bf5e2cedf90751115d827ba03b2f4f732b291#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Cancel an open deal and create it again with a new signer before that deal's signer account moves to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x575bf5e2cedf90751115d827ba03b2f4f732b291'
  file: OTCSwapPlatform.sol
  line: 529
  has: require(ecrecover(msgHash, v, r, s) == sa, "invalid buyer signature");
  says: the buyer's signature must recover to the deal's signer
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x575bf5e2cedf90751115d827ba03b2f4f732b291'
  file: OTCSwapPlatform.sol
  lines:
  - 515
  - 518
  has: keccak256(abi.encodePacked("OTC buyer auth:", msg.sender, id))
  says: the signed message names the caller, the buyer who sends the fill
  for:
  - what
- id: setsig1
  source: '0x575bf5e2cedf90751115d827ba03b2f4f732b291'
  file: OTCSwapPlatform.sol
  line: 248
  has: d.signerAddress = signerAddress;
  says: createDeal sets the deal's signer
  for:
  - action
  - evidence-1
  - what
- id: setsig2
  source: '0x575bf5e2cedf90751115d827ba03b2f4f732b291'
  file: OTCSwapPlatform.sol
  line: 284
  has: d.signerAddress = p.signerAddress;
  says: createDealWithPermit2 sets the deal's signer
  for:
  - action
  - evidence-1
  - what
- id: cancel
  source: '0x575bf5e2cedf90751115d827ba03b2f4f732b291'
  file: OTCSwapPlatform.sol
  lines:
  - 363
  - 371
  has: _push(d.sellToken, d.seller, d.sellDeposit);
  says: the seller can cancel an unfilled deal and get its deposit back, with no signature
  for:
  - action
  - justification
  - what
- id: platform
  source: '0x575bf5e2cedf90751115d827ba03b2f4f732b291'
  file: OTCSwapPlatform.sol
  line: 113
  has: address public constant PLATFORM = 0x46774Fe6C69BCe4BE38300EA46C776bb0DbBDb00;
  says: the platform's fee address, which is not the seller of deal 6
  for:
  - whose
- id: deal6
  call: '0x575bf5e2cedf90751115d827ba03b2f4f732b291'
  fn: deals(uint256)(address,address,address,address,uint256,uint256,uint256,uint256,uint256,address,bool,bool)
  args:
  - 6
  is:
  - '0x001508a2802293713a35cbe63536f63bd0340d46'
  - '0x0000000000000000000000000000000000000000'
  - '0x56072c95faa701256059aa122697b133aded9279'
  - '0x259338656198ec7a76c729514d3cb45dfbf768a1'
  - '1000000000000000000'
  - '1002000000000000000'
  - '1000000000000000000'
  - '0'
  - '0'
  - '0xdc985e651a9e4b62f901a587f068c16b439536a1'
  - false
  - false
  says: deal 6 is open (not executed, not cancelled, no expiry), its seller is a user and its signer is 0xdc98...36a1
  for:
  - evidence-2
  - whose
- id: sky
  call: '0x56072c95faa701256059aa122697b133aded9279'
  fn: balanceOf(address)(uint256)
  args:
  - '0x575bf5e2cedf90751115d827ba03b2f4f732b291'
  is: '1002000000000000000'
  says: the contract holds the 1.002 SKY deposit of deal 6
  for:
  - evidence-2
- id: signercode
  code: '0xdc985e651a9e4b62f901a587f068c16b439536a1'
  is: empty
  says: deal 6's signer has no code at the block
  for:
  - evidence-2
- id: signernonce
  nonce: '0xdc985e651a9e4b62f901a587f068c16b439536a1'
  is: 0
  says: deal 6's signer has sent no transaction
  for:
  - evidence-2
- id: skysym
  call: '0x56072c95faa701256059aa122697b133aded9279'
  fn: symbol()(string)
  is: SKY
  says: the token deposited in deal 6 is SKY
  for:
  - evidence-2
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-575bf5e2, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-193, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OTC swap platform: each deal''s signer is written only when the deal is created (lines 248, 284),
    and both fill functions require the buyer to present that signer''s ECDSA signature (306, 338, 529); the seller
    can still cancel and recover the deposit (363-371), so impact liveness; deal 6 (1.002 SKY) is open and its signer,
    a separate key, has no code. PQ-17 INFORMATIONAL with unfixed: third-party under the owner''s PQ-17 ruling of
    2026-12-19. Refuter agrees; no corrections.'
- who: "reader-193"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. OTC swap platform: each deal's signer is written only when the deal is created (lines 248, 284), and both fill functions require the buyer to present that signer's ECDSA signature (306, 338, 529); the seller can still cancel and recover the deposit (363-371), so impact liveness; deal 6 (1.002 SKY) is open and its signer, a separate key, has no code. PQ-17 INFORMATIONAL with unfixed: third-party under the owner's PQ-17 ruling of 2026-12-19. Refuter agrees; no corrections."
  claims: "62613051c934b9cc45ccdd7b77865130802ed8b78d9e9b33c488babb022bc5ff"
related: []
---

## What happens

Each deal stores a signer set once at creation; a buyer fills it only with that signer's ECDSA signature. If the signer's account takes real code, fills are refused: the buyer sends the signature and cannot make the signer vouch. The seller can still cancel.

## Evidence

- The [verified source](https://sourcify.dev/#/lookup/0x575bf5e2cedf90751115d827ba03b2f4f732b291) compares the recovered address with the deal's signer; only deal creation sets it.
- Deal 6 is [open](https://etherscan.io/address/0x575bf5e2cedf90751115d827ba03b2f4f732b291#readContract) with 1.002 SKY deposited; its signer has no code and has sent no transaction.

## Reviewer notes

### Mechanism

deposit and depositWithPermit2 call _verifyBuyerSignature (lines 511-530): when the deal's signerAddress is non-zero, it hashes 'OTC buyer auth:', msg.sender and the deal id as a personal message and requires ecrecover to return signerAddress. signerAddress is written only in createDeal (line 248) and createDealWithPermit2 (line 284); no setter exists. The buyer (msg.sender) sends the signature; under the amended EIP-8151 only the signer's own code can vouch, so a buyer cannot make the check pass for a signer with real code. Deposit and swap are atomic, so a refused fill moves nothing; the seller's cancel (lines 363-371) returns the sell deposit at any time before a fill.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifyBuyerSignature has none (lines 511-530).
- Ruled out: a setter for signerAddress: only lines 248 and 284 write it.
- Ruled out: locked funds: cancel by the seller returns the deposit with no signature (lines 363-371).
- Ruled out: a rated issue: the recovery is a plain ecrecover with all gas; nothing fails under the change with nobody migrating.
- Ruled out: the signer being the seller or the platform: in deal 6 the signer 0xdc98...36a1 differs from the seller 0x0015...0d46 and from PLATFORM; who holds the signer key is not shown on chain.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
