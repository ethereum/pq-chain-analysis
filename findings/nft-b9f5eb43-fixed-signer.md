---
id: nft-b9f5eb43-fixed-signer
format: 2
title: NFT presale stops if its fixed signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed key's account takes real code; the owner can end the presale and sell without
  signatures.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9f5eb437f4c8a5752bb3185fd75f2ec077b60f0'
  name: NFT
  code: verified
  code_url: https://etherscan.io/address/0xb9f5eb437f4c8a5752bb3185fd75f2ec077b60f0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x27792e7d87a5f05334b52c0584ad8497852aef8b'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: End the presale with preSaleState(false) before the signing key's account takes real code; the key cannot
  be replaced.
evidence_level: source
checks:
- id: verify
  source: '0xb9f5eb437f4c8a5752bb3185fd75f2ec077b60f0'
  file: NFT.sol
  line: 928
  has: require(verify(publicKey, combinedData, _sig)
  says: a presale mint requires a signature that verify matches with publicKey
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xb9f5eb437f4c8a5752bb3185fd75f2ec077b60f0'
  file: NFT.sol
  line: 1026
  has: return recover(ethSignedMessageHash, _sig) == _signer;
  says: verify compares the address ecrecover returns with the key, with no other path
  for:
  - evidence-1
  - justification
- id: presale
  source: '0xb9f5eb437f4c8a5752bb3185fd75f2ec077b60f0'
  file: NFT.sol
  line: 914
  has: if (preSale == true) {
  says: the signature check runs only while preSale is true
  for:
  - evidence-1
  - what
- id: key
  source: '0xb9f5eb437f4c8a5752bb3185fd75f2ec077b60f0'
  file: NFT.sol
  line: 873
  has: address public publicKey = 0xB0F8f33DE6F715aACbFB56D3fe0570EbddcEf776;
  says: the key is fixed at its declaration; no function of the contract assigns publicKey
  for:
  - action
  - evidence-1
  - justification
  - what
- id: keyval
  call: '0xb9f5eb437f4c8a5752bb3185fd75f2ec077b60f0'
  fn: publicKey()(address)
  is: '0xb0f8f33de6f715aacbfb56d3fe0570ebddcef776'
  says: the key the contract checks at the block
  for:
  - what
- id: keycode
  code: '0xb0f8f33de6f715aacbfb56d3fe0570ebddcef776'
  is: empty
  says: the key's account has no code at the block
  for:
  - justification
- id: sender
  source: '0xb9f5eb437f4c8a5752bb3185fd75f2ec077b60f0'
  file: NFT.sol
  line: 920
  has: string memory stringWallet = Strings.toHexString(uint256(uint160(msg.sender)), 20);
  says: the signed message names the buyer who sends the mint, so the buyer submits the key's signature
  for:
  - what
- id: presaleoff
  call: '0xb9f5eb437f4c8a5752bb3185fd75f2ec077b60f0'
  fn: preSale()(bool)
  is: false
  says: the presale is off at the block
  for:
  - evidence-2
  - what
- id: toggle
  source: '0xb9f5eb437f4c8a5752bb3185fd75f2ec077b60f0'
  file: NFT.sol
  lines:
  - 1012
  - 1014
  has: function preSaleState(bool _state) public onlyOwner {
  says: the owner turns the presale on or off
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xb9f5eb437f4c8a5752bb3185fd75f2ec077b60f0'
  fn: owner()(address)
  is: '0x27792e7d87a5f05334b52c0584ad8497852aef8b'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x27792e7d87a5f05334b52c0584ad8497852aef8b'
  min: 456
  says: the owner has sent transactions, so it is live
  for:
  - justification
- id: withdraw
  source: '0xb9f5eb437f4c8a5752bb3185fd75f2ec077b60f0'
  file: NFT.sol
  lines:
  - 1016
  - 1018
  has: function withdraw() public payable onlyOwner {
  says: only the owner withdraws the sale's ETH, to itself
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb9f5eb437f4c8a5752bb3185fd75f2ec077b60f0'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b9f5eb43, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-199, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFT (presale): during the presale mint accepts a buyer only with a signature from publicKey, fixed
    in the code with no setter; buyers send it; the presale is off and the live owner can switch it on; holds 0
    ETH, only the owner withdraws (whose operator). PQ-17 INFORMATIONAL with unfixed: third-party under the owner''s
    PQ-17 ruling of 2026-12-19. Refuter agrees; no corrections.'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. NFT (presale): during the presale mint accepts a buyer only with a signature from publicKey, fixed in the code with no setter; buyers send it; the pres"
  claims: "f91df7dadd2df8c4ce4641c0485af858674840386b4071de3dc252e0923b74f1"
related: []
---

## What happens

During its presale this NFT sale mints only for buyers who send a signature of one key fixed in its code. If that key's account takes real code, presale mints fail: buyers send the key's signatures and cannot make it vouch. The presale is off at this block; the owner can turn it on.

## Evidence

- In presale, [mint](https://etherscan.io/address/0xb9f5eb437f4c8a5752bb3185fd75f2ec077b60f0#code) needs a signature that recovers to publicKey, an address set in the code with no setter.
- The [owner](https://etherscan.io/address/0x27792e7d87a5f05334b52c0584ad8497852aef8b) turns the presale on or off with preSaleState; it is off at this block.

## Reviewer notes

### Mechanism

mint (NFT.sol, lines 910-947): when preSale is true it builds a message from the sender's address, this contract's address and the allocation (lines 918-924), refuses a message already used, and requires verify(publicKey, message, sig) (line 928), which recovers the signer with ecrecover (lines 1022-1043) and compares it with publicKey. publicKey is set at its declaration (line 873) and no function writes it; the owner-only functions (lines 984-1019) set cost, limits, URIs, pause and preSale, and withdraw. With preSale false, mint takes no signature. The buyer is msg.sender and sends the key's signature, so the key's account would have to vouch in the buyer's transaction, which the buyer cannot make it do.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verify compares the ecrecover result only (lines 1022-1043).
- Ruled out: a setter for publicKey: none of the owner-only functions (lines 984-1019) writes it; the key at the block is 0xb0f8f33de6f715aacbfb56d3fe0570ebddcef776, an account with no code.
- Ruled out: path closed for good: the presale is off at the block, but the owner is an account with no code that has sent 456 transactions, and preSaleState can turn the presale on again.
- Ruled out: a direct path: with the presale off anyone mints without a signature; only the owner chooses between the two, so presale buyers have none of their own.
- Ruled out: funds at stake: the contract holds no ETH at the block and only the owner can withdraw ETH; token holdings other than ETH were not read.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
