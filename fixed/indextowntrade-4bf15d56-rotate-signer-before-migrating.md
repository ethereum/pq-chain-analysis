---
id: indextowntrade-4bf15d56-rotate-signer-before-migrating
format: 2
title: IndexTownTrade's signer must rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Buys and sells stop only if the stored signer's account moves to real code; the owner can replace
  the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4bf15d56d6c9834ed06636ceda6a08f8fc68476b'
  name: IndexTownTrade
  code: verified
  code_url: https://etherscan.io/address/0x4bf15d56d6c9834ed06636ceda6a08f8fc68476b#code
  copies: 1
  admin: '0xa8997d7ae434b2d880db5d58082b03f6f3ffe4ae'
value:
  usd: 2072
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signing address with setSigningAddress before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4bf15d56d6c9834ed06636ceda6a08f8fc68476b'
  file: IndexTownTrade.sol
  line: 563
  has: require(ECDSA.recover(dataHash, permit.signature.v, permit.signature.r, permit.signature.s) == signingAddress,
  says: the permit's signature is recovered with ECDSA and must equal the stored signing address
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x4bf15d56d6c9834ed06636ceda6a08f8fc68476b'
  file: IndexTownTrade.sol
  lines:
  - 575
  - 576
  has: signingAddress = newAddress;
  says: the owner can replace the signing address
  for:
  - action
  - evidence-2
  - justification
- id: mint
  source: '0x4bf15d56d6c9834ed06636ceda6a08f8fc68476b'
  file: IndexTownTrade.sol
  line: 611
  has: indexToken.mint(msg.sender, permit.amount);
  says: buy mints the index token to the buyer
  for:
  - what
- id: pay
  source: '0x4bf15d56d6c9834ed06636ceda6a08f8fc68476b'
  file: IndexTownTrade.sol
  line: 633
  has: '(bool success,) = msg.sender.call{value : finalPrice}("");'
  says: sell pays the seller ETH
  for:
  - what
- id: withdraw
  source: '0x4bf15d56d6c9834ed06636ceda6a08f8fc68476b'
  file: IndexTownTrade.sol
  lines:
  - 652
  - 654
  has: '(bool success,) = toWallet.call{value : thisContract.balance}("");'
  says: the owner can send the whole ETH balance anywhere
  for:
  - whose
- id: signer
  call: '0x4bf15d56d6c9834ed06636ceda6a08f8fc68476b'
  fn: signingAddress()(address)
  is: '0x64dac07510b57fac172733150423c0d415eb942b'
  says: the stored signing key
  for:
  - what
- id: signer-eoa
  code: '0x64dac07510b57fac172733150423c0d415eb942b'
  is: empty
  says: the signer's account has no code yet
  for:
  - what
- id: owner
  call: '0x4bf15d56d6c9834ed06636ceda6a08f8fc68476b'
  fn: owner()(address)
  is: '0xa8997d7ae434b2d880db5d58082b03f6f3ffe4ae'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: owner-eoa
  code: '0xa8997d7ae434b2d880db5d58082b03f6f3ffe4ae'
  is: empty
  says: the owner is an account without code that can still send transactions
  for:
  - evidence-2
  - justification
- id: buy-on
  call: '0x4bf15d56d6c9834ed06636ceda6a08f8fc68476b'
  fn: buyEnabled()(bool)
  is: true
  says: buying is enabled
  for:
  - what
- id: sell-on
  call: '0x4bf15d56d6c9834ed06636ceda6a08f8fc68476b'
  fn: sellEnabled()(bool)
  is: true
  says: selling is enabled
  for:
  - what
- id: can-mint
  call: '0x049544393dfc4c88cf6dcb3fc56f7e2e8958907e'
  fn: mint(address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x4bf15d56d6c9834ed06636ceda6a08f8fc68476b'
  is: ''
  says: the token still lets this contract mint
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4bf15d56d6c9834ed06636ceda6a08f8fc68476b'
  is: '1148144580751714998'
  says: the contract holds about 1.15 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4bf15d56, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IndexTown trade contract (verified): buys and sells need a permit recovering to the stored signingAddress
    (no code, no transactions: an off-chain key), which the owner can replace with setSigningAddress; no direct
    path, no ERC-1271. Re-rated LOW -> INFORMATIONAL PQ-17 (migration notice). Buy and sell are enabled and the
    token still lets it mint; holds about 1.15 ETH, which the owner can withdraw (operator''s). Refuter agreed;
    no correction by the reader.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validPermit requires ECDSA.recover == signingAddress (IndexTownTrade.sol:563); owner EOA sets it (575-576); buy and sell enabled at the block"
  claims: "64787d2242b72e04e17454a3c1a3c44630190edfc408da98e08b02d8819ffd7b"
related: []
---

## What happens

IndexTownTrade mints IndexTownToken to buyers and pays sellers ETH only with a permit signed by one stored key. If that key's account takes real code, every permit fails and buys and sells stop; an EIP-7702 delegation keeps working. Both are enabled at the block.

## Evidence

- [validPermit](https://etherscan.io/address/0x4bf15d56d6c9834ed06636ceda6a08f8fc68476b#code) recovers the permit's signature with ECDSA and requires it to equal signingAddress.
- [setSigningAddress](https://etherscan.io/address/0x4bf15d56d6c9834ed06636ceda6a08f8fc68476b#code) lets the owner, an account without code, replace the key.

## Reviewer notes

### Mechanism

buy and sell both run the validPermit modifier (lines 539-570): it hashes the permit fields, recovers the signer with OpenZeppelin ECDSA.recover (line 563) and requires it to equal signingAddress (slot 3, 0x64dac075...942b at the block, an account without code and nonce 0). buy then mints IndexTownToken to the caller (line 611; the token lets this contract mint), sell burns and pays ETH (line 633). There is no ERC-1271 path. setSigningAddress (lines 575-577) is onlyOwner; the owner 0xa8997d7a...4ae has no code. The owner can take the whole ETH balance with withdraw or withdrawToWallet.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or other path for a signer with code: validPermit only compares the ECDSA result (line 563).
- Ruled out: a direct path for buyers or sellers without the signer's permit: buy and sell both need validPermit; the owner's withdraw moves ETH only to the owner's choice, not the same act.
- Ruled out: trading closed for good: buyEnabled and sellEnabled are true and the token still lets this contract mint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
