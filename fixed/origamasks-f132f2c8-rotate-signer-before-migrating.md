---
id: origamasks-f132f2c8-rotate-signer-before-migrating
format: 2
title: Origamasks minting stops if its voucher signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the signer's account takes real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  name: Origamasks
  code: verified
  code_url: https://etherscan.io/address/0xf132f2c8f1eede27070e0850775436a0e6e7268a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4fb7c9c32017c49cf598a6f9ade7038ef5f6d8dd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 93
impact: liveness
action: Replace the voucher signer with setSignerAddress before that key's account takes real code or the sale reopens.
evidence_level: source
checks:
- id: recover
  source: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  file: src/Origamasks.sol
  line: 378
  has: ).recover(signature_);
  says: the voucher signature is recovered with ECDSA, with no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: signer-compare
  source: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  file: src/Origamasks.sol
  lines:
  - 371
  - 378
  has: signerAddress ==
  says: the recovered address must equal the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: vip-sig
  source: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  file: src/Origamasks.sol
  line: 143
  has: verifySignature(signature_, "VIP")
  says: the VIP mint needs the stored signer's signature
  for:
  - what
- id: buddy-sig
  source: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  file: src/Origamasks.sol
  line: 175
  has: verifySignature(signature_, "BuddyList")
  says: the buddy-list mint needs the stored signer's signature
  for:
  - what
- id: wait-sig
  source: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  file: src/Origamasks.sol
  line: 207
  has: verifySignature(signature_, "WaitList")
  says: the wait-list mint needs the stored signer's signature
  for:
  - what
- id: public-sig
  source: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  file: src/Origamasks.sol
  line: 241
  has: verifySignature(signature_, "Public")
  says: the public mint needs the stored signer's signature
  for:
  - what
- id: setter
  source: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  file: src/Origamasks.sol
  lines:
  - 849
  - 852
  has: function setSignerAddress(address signerAddress_) public onlyOwner {
  says: the owner replaces the stored signer with setSignerAddress
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyowner
  source: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 50
  - 52
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner compares the caller with the stored owner
  for:
  - action
  - justification
- id: owner
  call: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  fn: owner()(address)
  is: '0x4fb7c9c32017c49cf598a6f9ade7038ef5f6d8dd'
  says: the owner at the block
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x4fb7c9c32017c49cf598a6f9ade7038ef5f6d8dd'
  is: empty
  says: the owner is an account, not a contract
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0x4fb7c9c32017c49cf598a6f9ade7038ef5f6d8dd'
  min: 1
  says: the owner key has sent transactions, so it is live
  for:
  - action
  - justification
  - what
- id: signer
  call: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  fn: signerAddress()(address)
  is: '0x12367227acba32e16febb990a7a35e61c08664d5'
  says: the stored signer at the block
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0x12367227acba32e16febb990a7a35e61c08664d5'
  is: empty
  says: the signer account has no real code, so its signatures recover today
  for:
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0x12367227acba32e16febb990a7a35e61c08664d5'
  is: 0
  says: the signer key has never sent a transaction; it is presumed live
  for:
  - evidence-3
- id: setter-reverts
  call: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  fn: setSignerAddress(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x12367227acba32e16febb990a7a35e61c08664d5'
  reverts_with: 'Ownable: caller is not the owner'
  says: the signer itself cannot rotate the key; only the owner can
  for:
  - action
- id: state
  call: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  fn: saleState()(uint8)
  is: 6
  says: the sale state at the block is 6
  for:
  - action
  - evidence-2
  - what
- id: state-enum
  source: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  file: src/Origamasks.sol
  lines:
  - 63
  - 71
  has: Reserve
  says: Reserve is the seventh sale state, value 6
  for:
  - evidence-2
  - what
- id: state-guard
  source: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  file: src/Origamasks.sol
  line: 388
  has: if (saleState != saleState_) revert InvalidSaleState();
  says: each signed mint needs its own sale state
  for:
  - evidence-2
- id: mint-reverts
  call: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  fn: VIPMint(bytes,uint256)
  args:
  - 0x
  - 1
  from: '0x12367227acba32e16febb990a7a35e61c08664d5'
  reverts_with: '0x3482502f'
  says: at the block a signed mint reverts on the sale state
  for:
  - evidence-2
- id: setstate
  source: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  file: src/Origamasks.sol
  lines:
  - 395
  - 398
  has: function setSaleState(uint256 saleState_) external onlyOwner {
  says: the owner sets any sale state, so the signed stages can reopen
  for:
  - action
  - evidence-2
  - what
- id: vip-cap
  call: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  fn: vipSupply()(uint256)
  is: 50
  says: the VIP cap at the block
  for:
  - what
- id: sale-cap
  call: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  fn: maxSupply()(uint256)
  is: 4551
  says: the sale cap at the block
  for:
  - what
- id: supply
  call: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  fn: totalSupply()(uint256)
  is: 4999
  says: the tokens minted at the block, past both caps
  for:
  - what
- id: cap-guard
  source: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  file: src/Origamasks.sol
  line: 176
  has: if (totalSupply + 1 > maxSupply()) revert SoldOut();
  says: a mint past the sale cap reverts
  for:
  - notes
- id: setvip
  source: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  file: src/Origamasks.sol
  lines:
  - 866
  - 868
  has: function setVIPSupply(uint256 newSupply_) external onlyOwner {
  says: the owner can change the VIP cap
  for:
  - what
- id: setreserved
  source: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  file: src/Origamasks.sol
  lines:
  - 874
  - 879
  has: function setNumberReservedToken(uint256 numberReserved_)
  says: the owner can change the reserved count, which sets the sale cap
  for:
  - what
- id: reserve-nosig
  source: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  file: src/Origamasks.sol
  lines:
  - 262
  - 265
  has: external onlyOwner isSaleState(SaleState.Reserve)
  says: the owner mints reserved tokens without a signature
  for:
  - notes
- id: airdrop-nosig
  source: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  file: src/Origamasks.sol
  lines:
  - 344
  - 348
  has: external onlyOwner nonReentrant isSaleState(SaleState.Airdrop)
  says: the owner airdrops without a signature
  for:
  - notes
- id: ecdsa-empty
  source: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 152
  - 155
  has: if (signer == address(0))
  says: a recovery that yields no address becomes an error
  for:
  - what
- id: ecdsa-revert
  source: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: that error reverts the mint
  for:
  - what
- id: no-1271
  selector: '0xf132f2c8f1eede27070e0850775436a0e6e7268a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 check for a signer with real code
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f132f2c8, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Origamasks'' four user mints recover a voucher with ECDSA and require the stored signerAddress
    (0x12367227, no code, nonce 0), which setSignerAddress (onlyOwner) replaces; the owner is a live EOA (nonce
    509). The signed mints are dormant, not closed: saleState is 6 (Reserve) and the caps are full (totalSupply
    4,999 past maxSupply 4,551), and the owner can change both with setSaleState and the cap setters; reserve()/airdrop()
    are onlyOwner and not a user path. Re-rated LOW to INFORMATIONAL (migration notice, PQ-17), confirmed from source.
    Refuter agreed; it proved the comparison against the deployed code with a storage override. Checked with verify_card.py
    (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the four signed mints recover with ECDSA and compare with the stored signerAddress, which a live owner replaces with setSignerAddress; the sale is in Reserve and its caps are full, and the owner can reopen both; no ERC-1271"
  claims: "fb0193d8042f576fbf43a2821f88483451edba556d5f1b1f9f604b76a36db739"
related: []
---

## What happens

Origamasks sells NFTs in four stages only on a signature from its signer key. If the signer's account takes real code, the signed mints revert until the owner replaces the key; an EIP-7702 delegation still works. The sale is in its Reserve stage and its caps are used up; the owner can change both.

## Evidence

- The [verified source](https://etherscan.io/address/0xf132f2c8f1eede27070e0850775436a0e6e7268a#code) compares the recovered voucher signer with the stored signerAddress; the owner replaces it with setSignerAddress.
- The [sale state](https://etherscan.io/address/0xf132f2c8f1eede27070e0850775436a0e6e7268a) is 6 (Reserve): the signed mints revert with InvalidSaleState, and the owner can call setSaleState to reopen them.
- The [signer](https://etherscan.io/address/0x12367227acba32e16febb990a7a35e61c08664d5) has no code and has never sent a transaction; the contract has no ERC-1271 check.

## Reviewer notes

### Mechanism

verifySignature (src/Origamasks.sol, lines 367-379) rebuilds an Ethereum-signed message from the caller's address and the stage name, recovers it with OpenZeppelin ECDSA.recover and compares the result with signerAddress (line 61). The four mints VIPMint (line 143), buddyListMint (175), waitListMint (207) and publicMint (241) each call it behind isSaleState (386-390). signerAddress is written only by the constructor (line 116) and setSignerAddress (849-852, onlyOwner); the owner is an EOA with nonce 509. Under EIP-8151 a recovery to an account with real code returns nothing, and OpenZeppelin turns that into revert("ECDSA: invalid signature") (ECDSA.sol lines 152-155 and 27), so the mint reverts. At block 26,438,999 saleState is 6 (Reserve), so all four revert on the state check before the signature; totalSupply 4,999 is past maxSupply 4,551 and vipSupply 50, so the caps block them too. setSaleState, setVIPSupply and setNumberReservedToken (all onlyOwner) can change both. signerAddress is 0x12367227acba32e16febb990a7a35e61c08664d5, an EOA with nonce 0. There is no ERC-1271 branch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: verifySignature only returns ECDSA.recover (lines 367-379), and isValidSignature(bytes32,bytes) is absent from the runtime code.
- Ruled out: the path closed for good: the state is Reserve at the block, but setSaleState is onlyOwner and the owner is an EOA with nonce 509; the caps that block mints today (vipSupply 50 and maxSupply 4,551 against 4,999 minted) are owner settings too (setVIPSupply, setNumberReservedToken).
- Ruled out: a direct path for buyers on the same terms: reserve() and airdrop() mint without a signature but are onlyOwner, so no buyer can use them.
- Ruled out: something failing with nobody migrating: the recovery forwards all gas (Solidity's ecrecover), the study's scan records no fixed gas amount, and the dossier lists no replay of this contract.
- Ruled out: another recovery site or a copy: the verified source has one .recover(, the study's scan counts one recovery in this code, this address is not a proxy or a delegation, and its code family has one address.
- Ruled out: the old note's lead that grantRole and revokeRole replace the signer: those manage the DISMISS role only (dismissFromFieldTrip, line 591); the signer is written only by the constructor and setSignerAddress.
- Ruled out: the key unset or already a contract: signerAddress() is 0x12367227acba32e16febb990a7a35e61c08664d5, an account with no code and nonce 0.
- Ruled out: a relay gate that closes the path: isSaleState requires msg.sender == tx.origin (line 387), which a buyer's own transaction satisfies; under EIP-8141 an account with code sends its own frame transaction and is the origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
