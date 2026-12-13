---
id: kangaroopunchclub-6991b7da-rotate-signer-before-migrating
format: 2
title: Presale whitelist key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Presale mints fail only if the whitelist key's account takes real code; the owner can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6991b7da25bb883960ad344fa6689f5525fa2d82'
  name: KangarooPunchClub
  code: verified
  code_url: https://etherscan.io/address/0x6991b7da25bb883960ad344fa6689f5525fa2d82#code
  copies: 2
  family: b17c82e6bab98ad1fbb29a263b779dff
  upgradeable: 'no'
  admin: '0xae82040775298445a195c156759a941ca02b51cb'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Replace the whitelist key with setWhitelistAddress before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6991b7da25bb883960ad344fa6689f5525fa2d82'
  file: kangaroopunchclub.sol
  lines:
  - 120
  - 122
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA and compared with a reference address
  for:
  - evidence-1
  - justification
  - what
- id: presale-sig
  source: '0x6991b7da25bb883960ad344fa6689f5525fa2d82'
  file: kangaroopunchclub.sol
  lines:
  - 144
  - 151
  has: whitelistAddress,
  says: presaleMint requires the recovered signer of (max, sender) to be whitelistAddress
  for:
  - evidence-1
  - justification
  - what
- id: key
  storage: '0x6991b7da25bb883960ad344fa6689f5525fa2d82'
  slot: '0x12'
  is: '0x000000000000000000000000fea34b493eb11af26f2dfccc0edb9322154c2df9'
  says: the stored whitelist key at the block
  for:
  - evidence-1
  - what
- id: key-code
  code: '0xfea34b493eb11af26f2dfccc0edb9322154c2df9'
  is: empty
  says: the whitelist key has no code at the block
  for:
  - notes
- id: rotate
  source: '0x6991b7da25bb883960ad344fa6689f5525fa2d82'
  file: kangaroopunchclub.sol
  lines:
  - 82
  - 85
  has: whitelistAddress = _newAddress;
  says: the owner can replace the whitelist key with any non-zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x6991b7da25bb883960ad344fa6689f5525fa2d82'
  fn: owner()(address)
  is: '0xae82040775298445a195c156759a941ca02b51cb'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xae82040775298445a195c156759a941ca02b51cb'
  is: empty
  says: the owner is an account without code, so it can call the owner-only setters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x6991b7da25bb883960ad344fa6689f5525fa2d82'
  fn: paused()(bool)
  is: true
  says: the mint functions are paused at the block
  for:
  - what
- id: paused-guard
  source: '0x6991b7da25bb883960ad344fa6689f5525fa2d82'
  file: kangaroopunchclub.sol
  lines:
  - 137
  - 141
  has: external payable whenNotPaused {
  says: presaleMint runs only when not paused
  for:
  - what
- id: switch
  source: '0x6991b7da25bb883960ad344fa6689f5525fa2d82'
  file: kangaroopunchclub.sol
  lines:
  - 107
  - 109
  has: paused = !paused;
  says: the owner can lift the pause
  for:
  - evidence-2
  - what
- id: window
  source: '0x6991b7da25bb883960ad344fa6689f5525fa2d82'
  file: kangaroopunchclub.sol
  lines:
  - 156
  - 159
  has: publicStart > 0 && block.timestamp < publicStart,
  says: presaleMint requires a time before publicStart
  for:
  - what
- id: public-start
  call: '0x6991b7da25bb883960ad344fa6689f5525fa2d82'
  fn: publicStart()(uint256)
  is: 1647449940
  says: publicStart is 2022-03-16 at the block
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's time is after publicStart, so the presale window is closed
  for:
  - what
- id: set-public
  source: '0x6991b7da25bb883960ad344fa6689f5525fa2d82'
  file: kangaroopunchclub.sol
  lines:
  - 91
  - 93
  has: publicStart = _newStart;
  says: the owner can move publicStart and so reopen the presale window
  for:
  - evidence-2
  - what
- id: supply
  call: '0x6991b7da25bb883960ad344fa6689f5525fa2d82'
  fn: totalSupply()(uint256)
  is: 1022
  says: 1,022 tokens minted
  for:
  - notes
- id: cap
  call: '0x6991b7da25bb883960ad344fa6689f5525fa2d82'
  fn: maxSupply()(uint256)
  is: 9999
  says: the supply cap is 9,999, so the cap does not close the presale
  for:
  - notes
- id: presale-price
  call: '0x6991b7da25bb883960ad344fa6689f5525fa2d82'
  fn: presalePrice()(uint256)
  is: 88000000000000000
  says: the presale price is 0.088 ETH
  for:
  - notes
- id: public-price
  call: '0x6991b7da25bb883960ad344fa6689f5525fa2d82'
  fn: price()(uint256)
  is: 99000000000000000
  says: the public price is 0.099 ETH, other terms than the presale
  for:
  - notes
- id: public-window
  source: '0x6991b7da25bb883960ad344fa6689f5525fa2d82'
  file: kangaroopunchclub.sol
  lines:
  - 182
  - 185
  has: publicStart > 0 && block.timestamp >= publicStart,
  says: publicSaleMint opens only from publicStart on, when the presale has closed
  for:
  - notes
- id: team
  source: '0x6991b7da25bb883960ad344fa6689f5525fa2d82'
  file: kangaroopunchclub.sol
  lines:
  - 30
  - 37
  has: PaymentSplitter(team_, teamShares_)
  says: mint payments are split among three team payees fixed in the constructor
  for:
  - whose
- id: release
  source: '0x6991b7da25bb883960ad344fa6689f5525fa2d82'
  file: '@openzeppelin/contracts/finance/PaymentSplitter.sol'
  lines:
  - 127
  - 138
  has: Address.sendValue(account, payment);
  says: release pays the contract's ETH out to the payees by their shares
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6991b7da25bb883960ad344fa6689f5525fa2d82'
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
- who: r-6991b7da, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KangarooPunchClub: a stored-signer notice (PQ-17), re-rated from LOW to INFORMATIONAL. presaleMint
    recovers, with OpenZeppelin 4.4.1 ECDSA, the signature over (max, buyer) and requires it to equal whitelistAddress
    (slot 18, 0xfea34b49, no code at the block). setWhitelistAddress (onlyOwner) replaces it, and the owner 0xae820407
    is an account without code. There is no ERC-1271 path. The presale is dormant: the contract is paused and the
    window ended on 2022-03-16, but the owner can switchPause and move presaleStart and publicStart. publicSaleMint
    is a different act (0.099 instead of 0.088 ETH, no signed per-buyer limit). whose is operator: payments go through
    PaymentSplitter to the three team_ payees of lines 30-37. The old note''s ''the owner is the signer'' was wrong;
    the author corrected it. Refuter agreed with no objections; verify_card accepted (--answer). No correction by
    me.'
- who: "reader-77"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint recovers with ECDSA and requires whitelistAddress; setWhitelistAddress is onlyOwner and the owner has no code; paused and window shut are stated as dormant"
  claims: "a3060701bfc70ba0e5e40f6d3d328b450b3b50f901516c372252ef6169b94250"
related: []
---

## What happens

Presale mints need an ECDSA signature from one stored whitelist key over the buyer and its limit. If that key's account takes real code, presale mints fail until the owner sets a new key. The sale is paused and the presale window closed in March 2022; the owner can reopen both.

## Evidence

- The [verified source](https://etherscan.io/address/0x6991b7da25bb883960ad344fa6689f5525fa2d82#code) checks the presale signature with ECDSA against one stored whitelist key.
- The [owner](https://etherscan.io/address/0xae82040775298445a195c156759a941ca02b51cb) can replace that key with setWhitelistAddress, lift the pause and move the presale window.

## Reviewer notes

### Mechanism

presaleMint (whenNotPaused) recovers the signer of keccak256(abi.encode(max, msg.sender)) with OpenZeppelin ECDSA over the eth-signed hash and requires it to equal whitelistAddress (storage slot 18). It then requires presaleStart <= now < publicStart, tokensMinted[sender] + amount <= max, totalSupply + amount <= maxSupply and msg.value >= presalePrice * amount, and mints. setWhitelistAddress (onlyOwner) replaces the key with any non-zero address. At block 26,438,999: paused is true; presaleStart is 1647448140 and publicStart 1647449940 (2022-03-16), while the block time is 1794969479, so the presale window is closed; totalSupply 1,022 of maxSupply 9,999; presalePrice 0.088 ETH. The owner 0xae82...51cb is an account without code and can call switchPause, setPresaleStart, setPublicStart, setMaxSupply and setWhitelistAddress, so the path is dormant, not closed for good. The whitelist key 0xfea3...2df9 has no code. Mint payments stay in the contract until release() pays the three team payees set in the constructor (shares 97/2/1); the contract holds 0 ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a whitelist key with code: verifyAddressSigner only compares the ECDSA recovery (lines 115-123).
- Ruled out: the same act by a direct call: publicSaleMint opens only from publicStart on, while the presale needs a time before publicStart, and it charges price (0.099 ETH) instead of presalePrice (0.088 ETH) with no signed per-buyer limit, so it is not the same act; airdrop and forceMint are owner-only mints, not the buyer's act.
- Ruled out: the old placement said the signer is the owner: the code compares the recovery with whitelistAddress, a separate stored key (slot 18), not with owner().
- Ruled out: a key already with code or unset: the whitelist key and the owner are accounts without code at the block.
- Ruled out: a fault without migrating: the recovery goes through Solidity's ecrecover with all gas forwarded; the dossier lists no replay and no fixed gas amount.
- Ruled out: one other address runs the same code; this card covers only this address, which is in use (18 calls in the 90 days to the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
