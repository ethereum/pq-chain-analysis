---
id: origamasks-915f51cd-rotate-signer-before-migrating
format: 2
title: Origamasks signed minting stops if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signing account takes real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  name: Origamasks
  code: verified
  code_url: https://etherscan.io/address/0x915f51cdf5ab087d4381ab566cdc4bb497a090e4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4fb7c9c32017c49cf598a6f9ade7038ef5f6d8dd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signing key with setSignerAddress before that signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  file: src/Origamasks.sol
  line: 381
  has: ).recover(signature_);
  says: the mint signature is recovered with ECDSA, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: signer-compare
  source: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  file: src/Origamasks.sol
  lines:
  - 375
  - 381
  has: signerAddress ==
  says: the recovered address must equal the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: vip-sig
  source: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  file: src/Origamasks.sol
  line: 147
  has: verifySignature(signature_, "VIP")
  says: the VIP mint needs the stored signer's signature
  for:
  - evidence-1
  - what
- id: buddy-sig
  source: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  file: src/Origamasks.sol
  line: 178
  has: verifySignature(signature_, "BuddyList")
  says: the buddy-list mint needs the stored signer's signature
  for:
  - evidence-1
  - what
- id: wait-sig
  source: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  file: src/Origamasks.sol
  line: 211
  has: verifySignature(signature_, "WaitList")
  says: the wait-list mint needs the stored signer's signature
  for:
  - evidence-1
  - what
- id: public-sig
  source: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  file: src/Origamasks.sol
  line: 245
  has: verifySignature(signature_, "Public")
  says: the public mint needs the stored signer's signature
  for:
  - evidence-1
  - what
- id: setter
  source: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  file: src/Origamasks.sol
  lines:
  - 848
  - 851
  has: function setSignerAddress(address signerAddress_) public onlyOwner {
  says: the owner replaces the stored signer with setSignerAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 50
  - 52
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner compares the caller with the stored owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  fn: owner()(address)
  is: '0x4fb7c9c32017c49cf598a6f9ade7038ef5f6d8dd'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x4fb7c9c32017c49cf598a6f9ade7038ef5f6d8dd'
  is: empty
  says: the owner is an account, not a contract
  for:
  - action
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0x4fb7c9c32017c49cf598a6f9ade7038ef5f6d8dd'
  min: 1
  says: the owner key has sent transactions, so it is live
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  fn: signerAddress()(address)
  is: '0x12367227acba32e16febb990a7a35e61c08664d5'
  says: the stored signer at the block
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0x12367227acba32e16febb990a7a35e61c08664d5'
  is: empty
  says: the signer account has no code, so its signatures recover today
  for:
  - evidence-3
  - what
- id: signer-nonce
  nonce: '0x12367227acba32e16febb990a7a35e61c08664d5'
  is: 0
  says: the signer key has never sent a transaction; it is presumed live
  for:
  - evidence-3
  - what
- id: setter-reverts
  call: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  fn: setSignerAddress(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x12367227acba32e16febb990a7a35e61c08664d5'
  reverts_with: 'Ownable: caller is not the owner'
  says: the signer itself cannot rotate the key; only the owner can
  for:
  - action
- id: state
  call: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  fn: saleState()(uint8)
  is: 0
  says: the sale state at the block is 0
  for:
  - evidence-2
  - what
- id: state-enum
  source: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  file: src/Origamasks.sol
  lines:
  - 62
  - 70
  has: Closed,
  says: Closed is the first sale state, value 0
  for:
  - evidence-2
  - what
- id: state-guard
  source: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  file: src/Origamasks.sol
  line: 391
  has: if (saleState != saleState_) revert InvalidSaleState();
  says: each signed mint needs its own sale state
  for:
  - evidence-2
  - what
- id: mint-reverts
  call: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  fn: VIPMint(bytes,uint256)
  args:
  - 0x
  - 1
  from: '0x12367227acba32e16febb990a7a35e61c08664d5'
  reverts_with: '0x3482502f'
  says: at the block a signed mint reverts on the sale state
  for:
  - what
- id: setstate
  source: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  file: src/Origamasks.sol
  lines:
  - 398
  - 401
  has: function setSaleState(uint256 saleState_) external onlyOwner {
  says: the owner sets any sale state, so the signed stages can reopen
  for:
  - evidence-2
  - what
- id: ecdsa-empty
  source: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 152
  - 155
  has: if (signer == address(0))
  says: a recovery that yields no address becomes an error
  for:
  - justification
  - what
- id: ecdsa-revert
  source: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: that error reverts the mint
  for:
  - justification
  - what
- id: no-1271
  selector: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 check for a signer with real code
  for:
  - evidence-3
- id: supply
  call: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  fn: totalSupply()(uint256)
  is: 257
  says: the tokens minted at the block
  for:
  - notes
- id: max-supply
  call: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  fn: maxSupply()(uint256)
  is: 4800
  says: the sale cap at the block
  for:
  - notes
- id: vip-supply
  call: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  fn: vipSupply()(uint256)
  is: 50
  says: the VIP cap at the block, below the minted supply
  for:
  - notes
- id: public-price
  call: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  fn: publicMintPrice()(uint256)
  is: 0
  says: the public mint price is unset at the block
  for:
  - notes
- id: reserve-nosig
  source: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  file: src/Origamasks.sol
  lines:
  - 265
  - 268
  has: external onlyOwner isSaleState(SaleState.Reserve)
  says: reserve mints without a signature, only for the owner in Reserve
  for:
  - notes
- id: airdrop-nosig
  source: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  file: src/Origamasks.sol
  lines:
  - 346
  - 350
  has: external onlyOwner nonReentrant isSaleState(SaleState.Finished)
  says: batchMints mints without a signature, only for the owner in Finished
  for:
  - notes
- id: dismiss-role
  source: '0x915f51cdf5ab087d4381ab566cdc4bb497a090e4'
  file: src/Origamasks.sol
  lines:
  - 592
  - 594
  has: onlyRole(DISMISS_ROLE)
  says: the DISMISS role only controls dismissFromFieldTrip, not the signer
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-915f51cd-1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Origamasks 0x915f51cd: verifySignature (src/Origamasks.sol 370-382) rebuilds an Ethereum-signed message
    from msg.sender and the stage name, recovers with OpenZeppelin ECDSA.recover (381) and compares with stored
    signerAddress (60, 375); the four signed sale mints VIPMint (147), buddyListMint (178), waitListMint (211) and
    publicMint (245) call it behind isSaleState (389-393). signerAddress is written by the constructor (118) and
    setSignerAddress (848-851, onlyOwner). At the block owner() is 0x4fb7c9c32017c49cf598a6f9ade7038ef5f6d8dd (no
    code, nonce 509), signerAddress() is 0x12367227acba32e16febb990a7a35e61c08664d5 (no code, nonce 0, presumed
    live), saleState is 0 (Closed) and totalSupply 257 < maxSupply 4,800, so the sale is dormant but the owner can
    reopen with setSaleState (398-401). No ERC-1271 selector; recovery forwards all gas; no replay. PQ-17 INFORMATIONAL
    migration notice: the signer rotates via setSignerAddress before its account takes real code. Refuter agreed;
    card check accepted. No corrections.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: verifySignature (Origamasks.sol 370-382) recovers with ECDSA.recover (381) and compares with the stored signerAddress (60, 375); the four signed mints (147, 178, 211, 245) call it behind isSaleState (389-393). setSignerAddress (848-851) is onlyOwner behind owner 0x4fb7c9c3... (no code, live); signerAddress 0x12367227... has no code and nonce 0. saleState is 0 (Closed) but the owner can reopen with setSaleState (398-401); no ERC-1271 selector; recovery forwards all gas. Pattern PQ-17 migration notice INFORMATIONAL fits; no other finding for this address."
  claims: "9d3bf2f272ba187bd466d3266fc02b0ba40629377c41a063135109aeb4d048b6"
related: []
---

## What happens

Origamasks sale mints need a signature from its stored signer key, which the owner can replace. If that signer's account takes real code, signed mints fail until the owner replaces it; an EIP-7702 delegation keeps working. The sale is closed at this block; the owner can reopen it.

## Evidence

- The [verified source](https://etherscan.io/address/0x915f51cdf5ab087d4381ab566cdc4bb497a090e4#code) recovers each mint signature with ECDSA and compares it to the stored signer.
- The [owner](https://etherscan.io/address/0x4fb7c9c32017c49cf598a6f9ade7038ef5f6d8dd) can replace the key with setSignerAddress and reopen the Closed sale with setSaleState.
- The [signer](https://etherscan.io/address/0x12367227acba32e16febb990a7a35e61c08664d5) has no code and has never sent a transaction; the contract has no ERC-1271 check.

## Reviewer notes

### Mechanism

verifySignature (src/Origamasks.sol, lines 370-382) rebuilds an Ethereum-signed message from msg.sender and the stage name, recovers it with OpenZeppelin ECDSA.recover (line 381) and compares the result with signerAddress (line 60, compared at line 375). The four sale mints VIPMint (line 147), buddyListMint (178), waitListMint (211) and publicMint (245) each call it behind isSaleState (lines 389-393). signerAddress is written by the constructor (line 118) and setSignerAddress (lines 848-851, onlyOwner); the owner is an EOA with nonce 509. Under EIP-8151 a recovery to an account with real code returns nothing, and OpenZeppelin turns that into revert("ECDSA: invalid signature") (ECDSA.sol lines 152-155 and 27), so the signed mints revert. At block 26,438,999 saleState is 0 (Closed), so all four revert on the state check before the signature; the owner can reopen them with setSaleState (lines 398-401). There is no ERC-1271 branch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: verifySignature only returns ECDSA.recover (lines 370-382), and isValidSignature(bytes32,bytes) is absent from the runtime code.
- Ruled out: the path closed for good: the sale is Closed at the block (saleState 0), but setSaleState is onlyOwner and the owner is an EOA with nonce 509; totalSupply 257 is below maxSupply 4,800, so the cap does not block a reopen; VIP cap 50 and publicMintPrice 0 are owner settings too.
- Ruled out: a direct path for buyers on the same terms: reserve() and batchMints() mint without a signature but are onlyOwner, so no buyer can use them.
- Ruled out: something failing with nobody migrating: the recovery forwards all gas, the study's scan records no fixed gas amount, and the dossier lists no replay of this contract.
- Ruled out: another recovery site or a copy: the verified source has one .recover(, this address is not a proxy or a delegation, and the code family has one address.
- Ruled out: the old note's lead that grantRole and revokeRole replace the signer: they manage roles only (DISMISS_ROLE), not signerAddress; signerAddress is written only by the constructor and setSignerAddress.
- Ruled out: the key unset or already a contract: signerAddress() is 0x12367227acba32e16febb990a7a35e61c08664d5, an account with no code and nonce 0.
- Ruled out: a relay gate that closes the path: isSaleState requires msg.sender == tx.origin (line 390), which a buyer's own transaction satisfies; under EIP-8141 an account with code sends its own frame transaction.
- Ruled out: not in use: the contract has minted 257 tokens, and the live owner can reopen the sale; it is not an uninitialized implementation or a retired copy; the row's study data records no calls in the last 90 days.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
