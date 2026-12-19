---
id: opinion-138d7fd1-entry-by-own-signature-only
format: 2
title: Buyers whose accounts take real code can no longer mint Opinion NFTs
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a buyer that moves its account to real code; nothing a buyer already holds is affected.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x138d7fd12d80f70e2c082284f2f33d49eec25f1a'
  name: Opinion
  code: verified
  code_url: https://etherscan.io/address/0x138d7fd12d80f70e2c082284f2f33d49eec25f1a#code
  copies: 2
  family: 20317d729658af7ccd0ffc7e6bd58811
  upgradeable: 'no'
  admin: '0x86cfe5b9d71a61eb489fb323d8b839d89983fb37'
value:
  usd: 180
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Mint before moving an account to real code, or keep an EIP-7702 delegation, which still recovers.
evidence_level: source
checks:
- id: compare
  source: '0x138d7fd12d80f70e2c082284f2f33d49eec25f1a'
  file: contracts/Opinion.sol
  lines:
  - 172
  - 176
  has: if (messageSigner != _messageSigner) {
  says: the recovered signer must equal msg.sender, otherwise the check returns false
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x138d7fd12d80f70e2c082284f2f33d49eec25f1a'
  file: contracts/Opinion.sol
  line: 130
  has: address signer = ecrecover(prefixedHashMessage, _v, _r, _s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: mintpath
  source: '0x138d7fd12d80f70e2c082284f2f33d49eec25f1a'
  file: contracts/Opinion.sol
  lines:
  - 193
  - 199
  has: _verifySignedMessage(
  says: the mint parameters check requires the signed-message check to pass
  for:
  - action
  - evidence-1
  - justification
  - what
- id: price
  call: '0x138d7fd12d80f70e2c082284f2f33d49eec25f1a'
  fn: _purchasePrice()(uint256)
  is: '100000000000000000'
  says: the price of a mint is 0.1 ETH
  for:
  - what
- id: supply
  call: '0x138d7fd12d80f70e2c082284f2f33d49eec25f1a'
  fn: _tokenSupply()(uint256)
  is: '2'
  says: two tokens are minted
  for:
  - what
- id: max
  call: '0x138d7fd12d80f70e2c082284f2f33d49eec25f1a'
  fn: maxSupply()(uint256)
  is: '5555'
  says: the supply cap is 5,555
  for:
  - what
- id: supplycheck
  source: '0x138d7fd12d80f70e2c082284f2f33d49eec25f1a'
  file: contracts/Opinion.sol
  lines:
  - 227
  - 231
  has: require(_tokenSupply < maxSupply, "Maximum supply");
  says: mint is gated only by the supply cap, the wallet limit and the token id, not by the pause flag
  for:
  - what
- id: withdraw
  source: '0x138d7fd12d80f70e2c082284f2f33d49eec25f1a'
  file: contracts/Opinion.sol
  lines:
  - 640
  - 641
  has: payable(beneficiary).transfer(address(this).balance);
  says: the owner sends the contract's ETH, the sale proceeds, to the beneficiary
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x138d7fd12d80f70e2c082284f2f33d49eec25f1a'
  is: '100000000000000000'
  says: the contract holds 0.1 ETH
  for:
  - whose
- id: owner
  call: '0x138d7fd12d80f70e2c082284f2f33d49eec25f1a'
  fn: owner()(address)
  is: '0x86cfe5b9d71a61eb489fb323d8b839d89983fb37'
  says: the owner is 0x86cf...fb37
  for:
  - evidence-2
- id: tx
  tx: '0x99b729c0e47319ce5a7f0de61dbf3ad358048299b18da2c233ba68b680114adf'
  to: '0x138d7fd12d80f70e2c082284f2f33d49eec25f1a'
  ok: true
  says: a successful transaction from the owner to this contract, paying 0.1 ETH
  for:
  - evidence-2
- id: sel
  selector: '0x138d7fd12d80f70e2c082284f2f33d49eec25f1a'
  fn: mint(string,string,string,bytes,bytes32,uint256)
  says: the mint function is in the runtime code
  for:
  - evidence-2
- id: minted
  logs: '0x138d7fd12d80f70e2c082284f2f33d49eec25f1a'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00000000000000000000000086cfe5b9d71a61eb489fb323d8b839d89983fb37'
  from: 14352500
  to: 14352500
  count: 1
  says: in the block of that transaction the contract minted one token to its owner
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-138d7fd1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The Opinion NFT sale mints only when a signature recovers to the caller''s own address: moved from
    7702-own-key-only to entry-by-own-signature-only, INFORMATIONAL under PQ-21 (was LOW). A buyer whose account
    takes real code can no longer mint; a 7702 delegation still can. Open but dormant (2 of 5,555 minted). Refuter
    agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires _verifySignedMessage, where ecrecover's signer must equal msg.sender (Opinion.sol:166-199); _mint is private, reached only from mint; owner tx 0x99b7 called mint"
  claims: "b2831335f28d54de707f5158e33e7329e61b2db1b11d624276ff80cac26f4029"
related: []
---

## What happens

Opinion sells NFTs for 0.1 ETH each; a mint needs a signature that recovers to the caller's own address. A buyer whose account has real code can no longer mint; an EIP-7702 delegation keeps working. Two of 5,555 tokens are minted, and the sale is open.

## Evidence

- [mint](https://etherscan.io/address/0x138d7fd12d80f70e2c082284f2f33d49eec25f1a#code) refuses a purchase unless the signature recovers to the caller's own address.
- The contract's owner [minted](https://etherscan.io/tx/0x99b729c0e47319ce5a7f0de61dbf3ad358048299b18da2c233ba68b680114adf) through this signed path.

## Reviewer notes

### Mechanism

mint (lines 220-242) checks supply and the per-wallet limit, then _verifyParams (181-200) requires the price and _verifySignedMessage (166-179). That splits the 65-byte signature, recovers the signer of the caller-supplied hash with the eth-signed-message prefix through ecrecover (127-132), and returns false unless the signer equals msg.sender, which makes the require fail. The hash is chosen by the caller, so the check only shows that the caller holds the ECDSA key of its own address. _mint (105-125) is private and reached only from mint; no owner or direct function mints. The pause flag does not gate mint. Under EIP-8151 a caller whose account has real code recovers nothing and cannot mint; an EIP-7702 delegation still recovers. withdrawBalance (640-642) lets the owner send the contract's ETH, the sale proceeds, to a fixed beneficiary.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the old root issue (account logic that accepts only the account's own key): this is an NFT sale, not an account's own logic; the recovered address is compared with the caller, and the act is a purchase, so it is an entry by the buyer's own signature.
- Ruled out: an ERC-1271 or code-size path for callers with code: _verifySignedMessage has none (lines 166-179).
- Ruled out: a direct path that mints without a signature: _mint is private and called only from mint (lines 105-125, 220-242).
- Ruled out: a closed path: mint has no whenNotPaused guard (lines 220-231), 2 of 5,555 tokens are minted, and the price is 0.1 ETH.
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover that forwards the remaining gas; the dossier lists no replays.
- Ruled out: funds that depend on a signer: the 0.1 ETH held is sale proceeds that withdrawBalance (owner only, no signature) sends to the beneficiary; its owner 0x86cf...fb37 has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
