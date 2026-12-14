---
id: imaginaryfriend-1eed2902-rotate-signer-before-migrating
format: 2
title: Imaginary Friend quiz signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the quiz signer's account takes real code; the owner can then replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1eed2902355612f8cee08289fc4ae2772d5bc161'
  name: ImaginaryFriend
  code: verified
  code_url: https://etherscan.io/address/0x1eed2902355612f8cee08289fc4ae2772d5bc161#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ba0ae134e9ac6e8e0f454ec6933f6313f2c76fc'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Replace the quiz signer with changeSignersQuiz before that signer's account takes real code.
evidence_level: source
checks:
- id: quizsig
  source: '0x1eed2902355612f8cee08289fc4ae2772d5bc161'
  file: contracts/ImaginaryFriend.sol
  line: 231
  has: _signersQuiz.requireValidSignature(message, signature);
  says: a quiz submission is accepted only with a signature from the stored quiz-signer set
  for:
  - evidence-1
  - justification
  - what
- id: holders
  source: '0x1eed2902355612f8cee08289fc4ae2772d5bc161'
  file: contracts/ImaginaryFriend.sol
  line: 217
  has: ) external onlyWhileQuizOpen onlyApprovedOrOwner(tokenId) {
  says: only the token's owner or an approved wallet can submit quiz results, so the feature belongs to holders
  for:
  - what
  - whose
- id: ecdsa
  source: '0x1eed2902355612f8cee08289fc4ae2772d5bc161'
  file: '@divergencetech/ethier/contracts/crypto/SignatureChecker.sol'
  line: 78
  has: return signers.contains(ECDSA.recover(message, signature));
  says: the signature check is a plain ecrecover against the stored set; there is no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x1eed2902355612f8cee08289fc4ae2772d5bc161'
  file: contracts/ImaginaryFriend.sol
  lines:
  - 298
  - 303
  has: function changeSignersQuiz(
  says: the owner can remove and add quiz signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: quizstage
  source: '0x1eed2902355612f8cee08289fc4ae2772d5bc161'
  file: contracts/ImaginaryFriend.sol
  lines:
  - 453
  - 455
  has: function setQuizStage(QuizStage stage) external onlyOwner
  says: the owner can set the quiz stage to any value, so the closed quiz can be reopened
  for:
  - evidence-2
- id: enumquiz
  source: '0x1eed2902355612f8cee08289fc4ae2772d5bc161'
  file: contracts/ImaginaryFriend.sol
  lines:
  - 78
  - 82
  has: enum QuizStage {
  says: the quiz stages are Closed, Open, Finished, so a stage value of 0 means Closed
  for:
  - notes
- id: stagenow
  call: '0x1eed2902355612f8cee08289fc4ae2772d5bc161'
  fn: quizStage()(uint8)
  is: 0
  says: the quiz stage is 0 (Closed) at the block, so quiz submissions revert today
  for:
  - notes
- id: supply
  call: '0x1eed2902355612f8cee08289fc4ae2772d5bc161'
  fn: totalSupply()(uint256)
  is: 3000
  says: all 3,000 tokens of the collection are minted
  for:
  - evidence-3
  - what
- id: config
  call: '0x1eed2902355612f8cee08289fc4ae2772d5bc161'
  fn: sellerConfig()(uint256,uint256,uint256,uint256,bool,bool,bool)
  is:
  - 3000
  - 1
  - 1
  - 3000
  - true
  - false
  - true
  says: the seller's total inventory is 3,000 and lockTotalInventory is true
  for:
  - evidence-3
  - what
- id: lock
  source: '0x1eed2902355612f8cee08289fc4ae2772d5bc161'
  file: '@divergencetech/ethier/contracts/sales/Seller.sol'
  lines:
  - 73
  - 75
  has: config.totalInventory = sellerConfig.totalInventory;
  says: setSellerConfig cannot raise a locked total inventory, so the sold-out state is permanent
  for:
  - evidence-3
  - what
- id: soldout
  source: '0x1eed2902355612f8cee08289fc4ae2772d5bc161'
  file: '@divergencetech/ethier/contracts/sales/Seller.sol'
  lines:
  - 242
  - 243
  has: 'require(n > 0, "Seller: Sold out");'
  says: the paid mint path reverts when nothing is left in the inventory
  for:
  - evidence-3
- id: soldoutfree
  source: '0x1eed2902355612f8cee08289fc4ae2772d5bc161'
  file: '@divergencetech/ethier/contracts/sales/Seller.sol'
  lines:
  - 187
  - 189
  has: 'require(n > 0, "Seller: Sold out");'
  says: the owner's free-mint path reverts when nothing is left in the inventory
  for:
  - evidence-3
- id: ea
  source: '0x1eed2902355612f8cee08289fc4ae2772d5bc161'
  file: contracts/ImaginaryFriend.sol
  line: 153
  has: _signersEarlyAccess.requireValidSignature(message, signature);
  says: the early-access mint path checks its signature against a stored set the same way
  for:
  - notes
- id: gasfwd
  source: '0x1eed2902355612f8cee08289fc4ae2772d5bc161'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the compiler's ecrecover built-in, which forwards all gas; no constant gas amount limits
    it
  for:
  - notes
- id: owner
  call: '0x1eed2902355612f8cee08289fc4ae2772d5bc161'
  fn: owner()(address)
  is: '0x3ba0ae134e9ac6e8e0f454ec6933f6313f2c76fc'
  says: the owner that can replace signers and reopen the quiz
  for:
  - action
- id: ownertype
  code: '0x3ba0ae134e9ac6e8e0f454ec6933f6313f2c76fc'
  is: empty
  says: the owner is an externally owned account at the block
  for:
  - notes
- id: ownernonce
  nonce: '0x3ba0ae134e9ac6e8e0f454ec6933f6313f2c76fc'
  min: 1
  says: the owner key has sent transactions
  for:
  - notes
- id: signers
  call: '0x1eed2902355612f8cee08289fc4ae2772d5bc161'
  fn: getSignersQuiz()(address[])
  is:
  - '0x67139f35220d033680f6a8185a5bad2113bccfe4'
  says: one quiz signer is installed
  for:
  - notes
- id: signertype
  code: '0x67139f35220d033680f6a8185a5bad2113bccfe4'
  is: empty
  says: the installed quiz signer is an externally owned account at the block
  for:
  - notes
- id: signernonce
  nonce: '0x67139f35220d033680f6a8185a5bad2113bccfe4'
  is: 0
  says: the quiz signer key has never sent a transaction, consistent with an off-chain signing key
  for:
  - notes
- id: easigners
  call: '0x1eed2902355612f8cee08289fc4ae2772d5bc161'
  fn: getSignersEarlyAccess()(address[])
  is:
  - '0x565e8eec4cd6193f8c28c40a3dad811bb6a09351'
  says: the early-access set still holds the key that signed the 2022 allowances
  for:
  - notes
- id: quizunset1
  call: '0x1eed2902355612f8cee08289fc4ae2772d5bc161'
  fn: hasQuizResults(uint256)(bool)
  args:
  - 1
  is: false
  says: token 1 stores no quiz result
  for:
  - notes
- id: quizunset2999
  call: '0x1eed2902355612f8cee08289fc4ae2772d5bc161'
  fn: hasQuizResults(uint256)(bool)
  args:
  - 2999
  is: false
  says: token 2,999 stores no quiz result
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1eed2902, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Imaginary Friend NFT (My Imaginary Friend by Kai; verified source), a dormant two-signed-path
    drop: the early-access signer path is closed for good (all 3,000 tokens minted, total inventory locked, no key
    can reopen minting), and the quiz path - the only one that can still run - accepts one stored EOA signer''s
    plain ECDSA signature with no ERC-1271 branch, so that signer key (0x67139f35..., nonce 0) must be replaced
    with changeSignersQuiz before its account takes real code; an EIP-7702 delegation keeps verifying. Both signed
    paths revert today (minting stage 0, quiz stage 0, Closed); the notice stands because the live owner (EOA, 18
    txs) can reopen the quiz and tokens 1 and 2,999 still store no quiz result, so a reopened quiz has work to do.
    PQ-17, INFORMATIONAL (the row was LOW): the migration-notice shape. No project or label filed: the verified
    source names only the collection and the chain does not show who operates the quiz signer. The row''s claim
    narrowed accordingly (the author closed the early-access path for good; the refuter confirmed the sold-out-for-good
    with its own checks). Refuter agreed with no objections (13 attempts, 8 re-run checks); reader settled from
    the sheet.'
- who: "reader-80"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setQuizResults (line 231) needs a signature from the stored signer set via plain ECDSA.recover, no ERC-1271; changeSignersQuiz/setQuizStage owner-only; Seller.sol confirms permanent sold-out."
  claims: "f0f1661b75d074ced29bdcc559068569cc44c9d88e9e0581fdfdcfa669ba9f6c"
related: []
---

## What happens

A holder sets a token's quiz result only with the stored quiz signer's signature. If that signer's account takes real code, its signatures stop verifying until the owner replaces the key; an EIP-7702 delegation still works. Minting is sold out for good; the owner can reopen the quiz.

## Evidence

- [setQuizResults](https://etherscan.io/address/0x1eed2902355612f8cee08289fc4ae2772d5bc161#code) accepts a submission only with a signature from the stored quiz-signer set, checked by ecrecover.
- The [verified source](https://etherscan.io/address/0x1eed2902355612f8cee08289fc4ae2772d5bc161#code) lets the owner replace the quiz signer and reopen the quiz stage; both functions are owner-only.
- The [contract](https://etherscan.io/address/0x1eed2902355612f8cee08289fc4ae2772d5bc161#code) is sold out: all 3,000 tokens are minted and its inventory cap is locked, so no mint can run again.

## Reviewer notes

### Mechanism

setQuizResults (lines 213-232) is the only signed path that can still run: the token's owner or an approved wallet submits features for an unanswered token while the quiz stage is Open. It requires a signature from the stored _signersQuiz set: validSignature (SignatureChecker.sol, line 78) recovers the signer with a plain ecrecover, all gas forwarded and no ERC-1271 branch, and checks the set. The set is storage: the constructor installed one address and changeSignersQuiz (lines 298-302, owner-only) replaces addresses; a signer cannot add itself. The same shape guards mintEarlyAccess (line 153), but minting can never run again: all 3,000 tokens are minted, the inventory is 3,000 and locked (Seller.sol lines 73-75 keep setSellerConfig from raising it), and both mint entries revert with 'Seller: Sold out'. At the block the quiz stage is 0 (Closed), so setQuizResults reverts today; setQuizStage (lines 453-455, owner-only) can set any stage, so the path is dormant, not closed. The owner is 0x3ba0ae…76fc, an externally owned account with 18 transactions sent. The quiz-signer set holds one externally owned account (0x6713…cfe4) that has never sent a transaction, consistent with an off-chain signing key; the early-access set holds the 2022 allowance signer. Tokens 1 and 2,999 store no quiz result yet. Under EIP-8151 an account that takes real code stops recovering, so its signatures revert here until the owner installs a replacement; an EIP-7702 delegation keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path for a signer with code: the only signature check is the library's ECDSA.recover against the stored set (SignatureChecker.sol, line 78), and the verified source has no isValidSignature anywhere.
- Ruled out: The early-access mint path is closed for good, not dormant: 3,000 of 3,000 tokens are minted and the total inventory is locked, so no key can reopen it; its signer needs no rotation for minting.
- Ruled out: No fixed-gas recovery: the recovery is the compiler's ecrecover built-in with all gas forwarded, and the study's scan of this code found no constant gas amount and no call to the precompile in its two-week window.
- Ruled out: No fixed or upgrade-only signer: both signer sets are plain storage that owner functions replace; the contract is not a proxy and the study lists no copies.
- Ruled out: No replay is cited: the study's record lists no replay for this family, and its traces of this address's latest transactions show no recoveries.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
