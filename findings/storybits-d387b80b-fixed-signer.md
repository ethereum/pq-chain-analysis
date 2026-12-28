---
id: storybits-d387b80b-fixed-signer
format: 2
title: StoryBits mints stop if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd387b80bf5bbc672a99af9bac46652493bec94c8'
  name: StoryBits
  code: verified
  code_url: https://etherscan.io/address/0xd387b80bf5bbc672a99af9bac46652493bec94c8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x409062a018e3355f158f0d13df222e161df92d79'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the mint signer's account free of real code, or move minting to a new contract with a replaceable signer
  first.
evidence_level: source
checks:
- id: recover
  source: '0xd387b80bf5bbc672a99af9bac46652493bec94c8'
  file: StoryBits.sol
  line: 1256
  has: address signer = ecrecover(hash, v, r, s);
  says: safeMint recovers the signer of the timestamp with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0xd387b80bf5bbc672a99af9bac46652493bec94c8'
  file: StoryBits.sol
  line: 1257
  has: require(signer == 0x005199627E4aea0Ba8c85c2D182fE8852bcFEdEF);
  says: the recovered address must equal a constant written into the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xd387b80bf5bbc672a99af9bac46652493bec94c8'
  file: StoryBits.sol
  lines:
  - 1249
  - 1253
  has: require(price * numberOfTokens <= msg.value
  says: safeMint is payable and requires the buyer to pay the price per token
  for:
  - what
- id: server
  source: '0xd387b80bf5bbc672a99af9bac46652493bec94c8'
  file: StoryBits.sol
  line: 1247
  has: Server signs timestampMsg
  says: the team's server signs the mint timestamps
  for:
  - action
- id: active
  call: '0xd387b80bf5bbc672a99af9bac46652493bec94c8'
  fn: saleIsActive()(bool)
  is: true
  says: the sale is open at the block
  for:
  - what
- id: minted
  call: '0xd387b80bf5bbc672a99af9bac46652493bec94c8'
  fn: tokensMinted()(uint256)
  is: 4
  says: 4 tokens are minted, far below the cap of 10,000
  for:
  - notes
- id: signer
  code: '0x005199627e4aea0ba8c85c2d182fe8852bcfedef'
  is: delegation
  says: the fixed signer's account holds an EIP-7702 delegation, which still recovers
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd387b80bf5bbc672a99af9bac46652493bec94c8'
  is: 0
  says: the contract holds no ETH
  for:
  - justification
- id: withdraw-owner
  source: '0xd387b80bf5bbc672a99af9bac46652493bec94c8'
  file: StoryBits.sol
  line: 1238
  has: function withdraw() public onlyOwner {
  says: only the owner can withdraw
  for:
  - whose
- id: withdraw-all
  source: '0xd387b80bf5bbc672a99af9bac46652493bec94c8'
  file: StoryBits.sol
  lines:
  - 1239
  - 1240
  has: payable(msg.sender).transfer(balance);
  says: withdraw sends the whole balance to the owner
  for:
  - whose
- id: "who-sends"
  source: "0xd387b80bf5bbc672a99af9bac46652493bec94c8"
  file: "StoryBits.sol"
  line: 1262
  has: "_safeMint(msg.sender, tokensMinted);"
  says: "safeMint acts for its sender: buyers send it with the signature"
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-d387b80b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: should be operator, not users; withdraw() is onlyOwner and sends the whole balance to
    the owner, with no refund to buyers (the card was edited after this answer)'
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StoryBits (verified): safeMint accepts only signatures recovering to a signer fixed in the code
    (line 1257), no setter, no ERC-1271 path. Migration notice (PQ-17), re-rated from MEDIUM to INFORMATIONAL; sale
    open, 4 of 10,000 minted, holds 0 ETH; the signer has an EIP-7702 delegation, which still recovers. Correction
    from the refuter: whose changed from users to operator (withdraw is owner-only and sends the whole balance to
    the owner, lines 1238-1240; no refunds).'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: checks settle it: ecrecover at StoryBits.sol:1256 vs constant at 1257, no signer setter, not upgradeable, sale active, 0 ETH held, signer only 7702-delegated"
  claims: "0f6482f86dedd3364920ad9280f32111aeae33cd2af48fd8bd65f37160cbb64c"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed mint only, sale open, contract holds 0 ETH; signer is a constant and the owner's functions don't touch it; 11 checks ok."
  claims: "5d8dcc7342fddcf5aa6f2e0f13c98aaf205fb4ae5fdef61f0e6495074e716d17"
related: []
---

## What happens

StoryBits sells NFT mints for ETH; each mint needs a timestamp signed with ECDSA by one address written into the code. The sale is open. If that signer's account takes real code, mints stop; an EIP-7702 delegation, as today, keeps working. Buyers cannot make it vouch; a 7702 delegation still works.

## Evidence

- [safeMint](https://etherscan.io/address/0xd387b80bf5bbc672a99af9bac46652493bec94c8#code) recovers the signer with ecrecover and requires it to equal a constant address; no function changes it.

## Reviewer notes

### Mechanism

safeMint (lines 1249-1264) requires saleIsActive, the supply cap and the price, then recovers an address from an EIP-191 hash of timestampMsg (line 1256) and requires it to equal the constant 0x005199627E4aea0Ba8c85c2D182fE8852bcFEdEF (line 1257) and the timestamp to be under 600 seconds old. It then mints to msg.sender. The source comment says a server signs. The owner's functions are withdraw, flipSaleState and setPrice; none sets the signer. At the block the sale is active, 4 of 10,000 tokens are minted, the contract holds 0 ETH, and the signer's account carries an EIP-7702 delegation (nonce 4), so it still recovers. Amended text: buyers need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path: safeMint has none (lines 1249-1264).
- Ruled out: a signer setter or upgrade: the signer is a literal at line 1257, the contract is not a proxy, and the owner functions are withdraw, flipSaleState and setPrice only.
- Ruled out: a mint without signature: _safeMint is called only from safeMint.
- Ruled out: a closed path: saleIsActive is true and 4 of 10,000 are minted at the block.
- Ruled out: locked funds: the contract holds 0 ETH, and withdraw is the owner's, not the signer's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
