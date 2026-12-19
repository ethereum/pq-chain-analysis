---
id: cryptowolvesclub-ab83789d-rotate-signer-before-migrating
format: 2
title: CryptoWolvesClub free mints stop if its gift signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the gift signer's account takes real code; the owner can set a new gift signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab83789d3f152118ebb5aa63190174ae0a6e0e6e'
  name: CryptoWolvesClub
  code: verified
  code_url: https://etherscan.io/address/0xab83789d3f152118ebb5aa63190174ae0a6e0e6e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x445bbe77b3c1bed42711f716c7c5df4771956376'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Set a new gift signer with setGiftAddress before the current gift signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xab83789d3f152118ebb5aa63190174ae0a6e0e6e'
  file: contracts/CryptoWolves.sol
  lines:
  - 90
  - 92
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA and compared with a reference address, with no other branch
  for:
  - evidence-1
  - justification
  - what
- id: gift-check
  source: '0xab83789d3f152118ebb5aa63190174ae0a6e0e6e'
  file: contracts/CryptoWolves.sol
  line: 116
  has: verifyAddressSigner(giftAddress, messageHash, signature),
  says: preMint accepts only a signature by giftAddress
  for:
  - evidence-1
  - justification
  - what
- id: mint-caller
  source: '0xab83789d3f152118ebb5aa63190174ae0a6e0e6e'
  file: contracts/CryptoWolves.sol
  line: 127
  has: _safeMint(msg.sender, _tokenIdCounter.current());
  says: preMint mints the tokens to the caller
  for:
  - what
- id: gift-slot
  storage: '0xab83789d3f152118ebb5aa63190174ae0a6e0e6e'
  slot: '0x15'
  is: '0x000000000000000000000000ddba858ba06bbca4df4fcfd430d3813e36fe64a0'
  says: the stored gift signer is set at the block
  for:
  - what
- id: gift-code
  code: '0xddba858ba06bbca4df4fcfd430d3813e36fe64a0'
  is: empty
  says: the gift signer has no code at the block
  for:
  - notes
- id: setgift
  source: '0xab83789d3f152118ebb5aa63190174ae0a6e0e6e'
  file: contracts/CryptoWolves.sol
  lines:
  - 245
  - 247
  has: function setGiftAddress(address _newAddress) public onlyOwner {
  says: the owner can replace the gift signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xab83789d3f152118ebb5aa63190174ae0a6e0e6e'
  fn: owner()(address)
  is: '0x445bBe77B3c1bEd42711F716c7c5df4771956376'
  says: the owner that can call setGiftAddress
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-live
  nonce: '0x445bbe77b3c1bed42711f716c7c5df4771956376'
  min: 150
  says: the owner key has sent transactions
  for:
  - notes
- id: presale-cap
  source: '0xab83789d3f152118ebb5aa63190174ae0a6e0e6e'
  file: contracts/CryptoWolves.sol
  line: 165
  has: 'require(presaleCount <= MAX_PRESALE, "CryptoWolvesClub: PRESALE SOLD OUT");'
  says: presaleMint requires presaleCount to be at most 1,000
  for:
  - evidence-2
- id: presale-count
  storage: '0xab83789d3f152118ebb5aa63190174ae0a6e0e6e'
  slot: '0x16'
  is: '0x00000000000000000000000000000000000000000000000000000000000003e9'
  says: presaleCount is 1,001
  for:
  - evidence-2
- id: workflow
  call: '0xab83789d3f152118ebb5aa63190174ae0a6e0e6e'
  fn: workflow()(uint8)
  is: '5'
  says: the sale workflow is Paused
  for:
  - evidence-2
- id: splitter
  source: '0xab83789d3f152118ebb5aa63190174ae0a6e0e6e'
  file: contracts/CryptoWolves.sol
  line: 63
  has: PaymentSplitter(team_, teamShares_)
  says: the contract's ETH is split among the team payees
  for:
  - whose
- id: release
  source: '0xab83789d3f152118ebb5aa63190174ae0a6e0e6e'
  file: '@openzeppelin/contracts/finance/PaymentSplitter.sol'
  line: 127
  has: function release(address payable account) public virtual {
  says: held ETH is paid out to payees by release
  for:
  - whose
- id: payee0
  call: '0xab83789d3f152118ebb5aa63190174ae0a6e0e6e'
  fn: payee(uint256)(address)
  args:
  - 0
  is: '0x445bBe77B3c1bEd42711F716c7c5df4771956376'
  says: the owner is the first payee
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ab83789d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the 2 wei held is sale revenue owed to the team through PaymentSplitter (release to payees,
    owner is payee 0), so value.whose should be operator, not users (the card was edited after this answer)'
- who: reader-78, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CryptoWolvesClub: preMint gives free mints to callers holding an ECDSA signature of the stored
    gift signer (slot 21); the old note named the owner as the key, which was wrong. The owner, a live account,
    replaces it with setGiftAddress. Presale closed for good (count 1,001 over the 1,000 cap), public sale paused,
    preMint still open. PQ-17 migration notice, INFORMATIONAL (was LOW). Correction after the refuter''s objection:
    whose changed from users to operator (the held ETH is sale revenue split among the team payees, the owner first;
    checks splitter, release, payee0).'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and replay re-runs as stated; one stored signer a live owner replaces, a PQ-17 INFORMATIONAL notice"
  claims: "15deee2f4c434ce6d896c77c00ff852a5941edefd6f3e83ef3f37291920a2898"
related: []
---

## What happens

CryptoWolvesClub mints free NFTs through preMint to callers that hold an ECDSA signature from its stored gift signer. If that signer's account moves to real code, preMint refuses every gift; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- [preMint](https://etherscan.io/address/0xab83789d3f152118ebb5aa63190174ae0a6e0e6e#code) compares the recovered address with giftAddress, which the owner can replace with setGiftAddress.
- The [presale](https://etherscan.io/address/0xab83789d3f152118ebb5aa63190174ae0a6e0e6e#code) is over (1,001 sold, cap 1,000) and the public sale is paused; preMint has no such gate.

## Reviewer notes

### Mechanism

preMint (CryptoWolves.sol, lines 106-130) requires messageHash to equal keccak256(abi.encode(number, msg.sender)), then verifyAddressSigner (lines 85-93) recovers the signer of the eth-signed hash with OpenZeppelin ECDSA and compares it with giftAddress (storage slot 21, 0xddba858ba06bbca4df4fcfd430d3813e36fe64a0 at the block; nonce 0, no code). On a match it mints number tokens to the caller once per address. preMint checks neither workflow nor a supply cap, so it is open at the block. setGiftAddress (lines 245-248, onlyOwner) replaces the signer; the owner is 0x445bbe77b3c1bed42711f716c7c5df4771956376, an account without code that has sent 150 transactions. presaleMint uses a second stored signer, presaleAddress (slot 20, 0xdfc148b90146da2ee5bd0b5b341dae46c1576a87), but its path is closed for good: presaleCount is 1,001 and line 165 requires it to be at most 1,000, and nothing lowers it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: verifyAddressSigner only compares the ECDSA-recovered address (lines 90-92).
- Ruled out: the earlier claim that the trusted key is the owner: the owner is not compared with any recovered address; the trusted keys are giftAddress and presaleAddress (slots 20 and 21).
- Ruled out: presaleMint as an affected path: presaleCount is 1,001 and the cap check on line 165 fails for every call; nothing decreases presaleCount.
- Ruled out: a direct path to the same free mint: teamReserve mints only to the owner and is already used (slot 26), publicSaleMint is paid and paused (workflow 5).
- Ruled out: a gas finding: the recovery goes through OpenZeppelin ECDSA with no fixed gas amount; no replays are listed for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
