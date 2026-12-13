---
id: generativedungeon-18487d2c-rotate-signer-before-migrating
format: 2
title: 'GenerativeDungeon: replace the whitelist signer before it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner's account takes real code, and ownership can be handed to another
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18487d2cac946c7fe800855c4039aac210f68baa'
  name: GenerativeDungeon
  code: verified
  code_url: https://etherscan.io/address/0x18487d2cac946c7fe800855c4039aac210f68baa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x887e50815a297822da63fe892b827fb1a10c87ba'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 109
impact: liveness
action: Transfer ownership to another key before moving this owner's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x18487d2cac946c7fe800855c4039aac210f68baa'
  file: GenerativeDungeon.sol
  lines:
  - 1340
  - 1344
  has: require (owner() == ecrecover(
  says: the whitelist modifier recovers the signer with ECDSA and compares it with owner()
  for:
  - evidence-1
  - justification
  - what
- id: reject
  source: '0x18487d2cac946c7fe800855c4039aac210f68baa'
  file: GenerativeDungeon.sol
  line: 1344
  has: '''Not whitelisted'');'
  says: a recovery that does not match the owner makes the call revert
  for:
  - evidence-1
  - what
- id: msg
  source: '0x18487d2cac946c7fe800855c4039aac210f68baa'
  file: GenerativeDungeon.sol
  lines:
  - 1341
  - 1342
  has: keccak256( abi.encodePacked(address(this), msg.sender))
  says: the signed message binds this contract and the buyer who submits it
  for:
  - evidence-1
- id: mintfn
  source: '0x18487d2cac946c7fe800855c4039aac210f68baa'
  file: GenerativeDungeon.sol
  lines:
  - 1442
  - 1445
  has: function mintWhitelist(uint256 _numberOfTokens, uint8 _v, bytes32 _r, bytes32 _s) public payable nonReentrant
    onlyWhitelisted(_v, _r, _s)
  says: mintWhitelist is public and payable and runs the whitelist signature check first
  for:
  - what
- id: signer
  call: '0x18487d2cac946c7fe800855c4039aac210f68baa'
  fn: owner()(address)
  is: '0x887e50815a297822da63fe892b827fb1a10c87ba'
  says: the owner, the key the signature is checked against, is 0x887e50815a297822da63fe892b827fb1a10c87ba at the
    block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x887e50815a297822da63fe892b827fb1a10c87ba'
  is: empty
  says: 'the owner''s account holds no code: a plain ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0x887e50815a297822da63fe892b827fb1a10c87ba'
  min: 1
  says: the owner's account has sent transactions, so its key is live
  for:
  - what
- id: setter
  source: '0x18487d2cac946c7fe800855c4039aac210f68baa'
  file: GenerativeDungeon.sol
  line: 160
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: transferOwnership, onlyOwner, hands ownership and with it the signer role to another address
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x18487d2cac946c7fe800855c4039aac210f68baa'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x18487d2cac946c7fe800855c4039aac210f68baa'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: supply
  call: '0x18487d2cac946c7fe800855c4039aac210f68baa'
  fn: totalSupply()(uint256)
  is: 3000
  says: 3,000 tokens are minted at the block
  for:
  - evidence-3
  - what
- id: cap
  call: '0x18487d2cac946c7fe800855c4039aac210f68baa'
  fn: MAX_NFTS_PLUS_1()(uint256)
  is: 2971
  says: the sale cap is 2,971 at the block
  for:
  - evidence-3
  - what
- id: capblock
  source: '0x18487d2cac946c7fe800855c4039aac210f68baa'
  file: GenerativeDungeon.sol
  line: 1453
  has: require(supply + _numberOfTokens < MAX_NFTS_PLUS_1, "Exceeds max NFT supply");
  says: the whitelist mint refuses while the supply is not below the cap
  for:
  - what
- id: caprevert
  call: '0x18487d2cac946c7fe800855c4039aac210f68baa'
  fn: mint(uint256)()
  args:
  - 1
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Exceeds max NFT supply
  says: a mint of one token reverts on the cap at the block
  for:
  - notes
- id: raise
  source: '0x18487d2cac946c7fe800855c4039aac210f68baa'
  file: GenerativeDungeon.sol
  line: 1369
  has: function setMaxNfts(uint _maxNfts) public onlyOwner
  says: the owner can raise the cap with setMaxNfts
  for:
  - what
- id: publicmint
  source: '0x18487d2cac946c7fe800855c4039aac210f68baa'
  file: GenerativeDungeon.sol
  lines:
  - 1467
  - 1472
  has: function mint(uint256 _numberOfTokens) public payable nonReentrant
  says: the public mint takes no signature and needs the sale flag on
  for:
  - notes
- id: used
  tx: '0xdb5d70acdcc0794b4da209d2d3a638bc40270e9e52e55924805c778fce94881f'
  to: '0x18487d2cac946c7fe800855c4039aac210f68baa'
  ok: true
  says: a real whitelist mint ran on this contract in 2022 and succeeded
  for:
  - notes
- id: empty
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x18487d2cac946c7fe800855c4039aac210f68baa'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-18487d2c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GenerativeDungeon sells NFTs and its whitelist mint checks an ECDSA signature against owner();
    the only setter is transferOwnership, so the key holder rotates before its account takes real code. Re-rated
    LOW to INFORMATIONAL (migration notice, PQ-17): nothing breaks with nobody acting, the path is dormant at the
    block (3,000 minted against a 2,971 cap that onlyOwner setMaxNfts can raise, owner a live EOA), and the public
    mint beside it takes no signature. Refuter agreed, no corrections; checked with verify_card.py (accept) for
    the card as filed. Contract holds nothing.'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWhitelist recovers with ecrecover and requires owner() (lines 1340-1344); no 1271 selector, cap 2,971 under supply 3,000 with onlyOwner setMaxNfts, owner live EOA"
  claims: "69975438d87d224be86b3c5b1560edba82f617a37d057e9170981f265c68e6be"
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok at the block: the modifier requires ecrecover == stored owner(), no ERC-1271 branch, and the cap guard (mint reverts 'Exceeds max NFT supply') states the dormant state claimed."
  claims: "69975438d87d224be86b3c5b1560edba82f617a37d057e9170981f265c68e6be"
related: []
---

## What happens

GenerativeDungeon sells NFTs; its whitelist mint takes an ECDSA signature from the owner. If the owner's account takes real code the whitelist mint refuses its signatures; an EIP-7702 delegation keeps working. The collection is at its cap, so the route is dormant until the owner raises the cap.

## Evidence

- [mintWhitelist](https://etherscan.io/address/0x18487d2cac946c7fe800855c4039aac210f68baa#code) recovers the signer with ECDSA and accepts only the owner it keeps in storage; it never asks that account.
- [transferOwnership](https://etherscan.io/address/0x18487d2cac946c7fe800855c4039aac210f68baa#code) hands ownership, and with it the whitelist signer role, to another key; only the current owner can call it.
- The owner at the block is [0x887e50815a297822da63fe892b827fb1a10c87ba](https://etherscan.io/address/0x887e50815a297822da63fe892b827fb1a10c87ba), an account that holds no code, and 3,000 tokens are minted against a cap of 2,971.

## Reviewer notes

### Mechanism

mintWhitelist (GenerativeDungeon.sol, lines 1442-1462) carries the onlyWhitelisted modifier (lines 1336-1346): it recovers a signer from the signed-message prefix plus keccak256(abi.encodePacked(address(this), msg.sender)) and requires the result to equal owner() (line 1340), reverting with 'Not whitelisted'. owner() is the stored key (line 133), written by transferOwnership (line 160). There is no ERC-1271 branch: neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address once the owner's account has real code, so the require fails; a 7702 delegation still recovers. Guards after the signature: the per-sender wallet limit (line 1449, 2 at the block), the supply cap (line 1453: totalSupply 3,000 is not below MAX_NFTS_PLUS_1 2,971, so the mint reverts 'Exceeds max NFT supply' today) and the price (line 1455). setMaxNfts (line 1369, onlyOwner) can raise the cap, and the owner is an account with no code that has sent 1,089 transactions, so the path is dormant, not closed. The contract holds no ETH at the block. A whitelist mint of 2022 (token 15) shows the path in use.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-size branch for the owner's account: neither isValidSignature selector is in the code, and the modifier only compares the recovery with owner() (lines 1336-1346).
- Ruled out: A direct call that grants the same whitelist permission: no function adds a buyer to a list. The public mint (line 1467) lets a buyer mint without a signature, so a buyer has another route (capped today as well), but the owner's signature has no direct substitute, which is the stored-key shape.
- Ruled out: Closed for good: the cap blocks the whitelist mint today (3,000 minted, cap 2,971), but setMaxNfts (line 1369, onlyOwner) can raise it and the owner is a live key (no code, 1,089 transactions sent at the block), so the path is dormant, not closed.
- Ruled out: Breaks by itself: the modifier calls ecrecover directly (line 1340), which forwards the call's gas, so nothing fails on activation day. The study records no replay of this contract, so the card rests on source and no replay is cited.
- Ruled out: Copies: the study's family table lists this address alone, so the card is this address's own and no other address runs this code.
- Ruled out: The 2022 mint cited in the mechanism reaches this contract: the transaction calls mintWhitelist on this address and mints token 15 to the buyer.
- Ruled out: Held value: the contract holds no ETH at the block, so the notice is about a route that stops, not about funds locked here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
