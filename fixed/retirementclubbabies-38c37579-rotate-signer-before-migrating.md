---
id: retirementclubbabies-38c37579-rotate-signer-before-migrating
format: 2
title: NFT allowlist mints stop if the signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38c37579174236d52b5b2b00346ff84ff5b980f0'
  name: RetirementClubBabies
  code: verified
  code_url: https://etherscan.io/address/0x38c37579174236d52b5b2b00346ff84ff5b980f0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x76299b8be5ba5723cf4c60fc41c76df30e094922'
value:
  usd: 32
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setWhitelistAddress before the signer key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x38c37579174236d52b5b2b00346ff84ff5b980f0'
  file: RetirementClubBabies.sol
  line: 2206
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA and compared with the reference address
  for:
  - evidence-1
  - justification
  - what
- id: ozver
  source: '0x38c37579174236d52b5b2b00346ff84ff5b980f0'
  file: RetirementClubBabies.sol
  line: 1316
  has: ECDSA.sol@v4.6.0
  says: the recovery library is OpenZeppelin ECDSA 4.6.0, which only calls ecrecover
  for:
  - what
- id: no1271
  bytecode: '0x38c37579174236d52b5b2b00346ff84ff5b980f0'
  has: 1626ba7e
  absent: true
  says: the code never names the ERC-1271 isValidSignature selector
  for:
  - what
- id: freemint
  source: '0x38c37579174236d52b5b2b00346ff84ff5b980f0'
  file: RetirementClubBabies.sol
  lines:
  - 2241
  - 2243
  has: whitelistAddress,
  says: freeMint requires a signature from whitelistAddress
  for:
  - what
- id: paying
  source: '0x38c37579174236d52b5b2b00346ff84ff5b980f0'
  file: RetirementClubBabies.sol
  lines:
  - 2271
  - 2273
  has: whitelistAddress,
  says: payingMint requires a signature from whitelistAddress
  for:
  - what
- id: signer
  storage: '0x38c37579174236d52b5b2b00346ff84ff5b980f0'
  slot: 19
  is: '0x000000000000000000000000c8d57d1405cae581b403236919d1d6d20196647d'
  says: the stored signer, whitelistAddress, is one key
  for:
  - evidence-1
  - what
- id: setter
  source: '0x38c37579174236d52b5b2b00346ff84ff5b980f0'
  file: RetirementClubBabies.sol
  lines:
  - 2163
  - 2165
  has: function setWhitelistAddress(address _newAddress) public onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x38c37579174236d52b5b2b00346ff84ff5b980f0'
  fn: owner()(address)
  is: '0x76299b8be5ba5723cf4c60fc41c76df30e094922'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x76299b8be5ba5723cf4c60fc41c76df30e094922'
  is: 492
  says: the owner has a nonce of 492
  for:
  - evidence-2
  - justification
- id: paused
  call: '0x38c37579174236d52b5b2b00346ff84ff5b980f0'
  fn: paused()(bool)
  is: false
  says: the mints are not paused
  for:
  - what
- id: ended
  storage: '0x38c37579174236d52b5b2b00346ff84ff5b980f0'
  slot: 21
  is: '0x0'
  says: saleEnded is false
  for:
  - what
- id: start
  call: '0x38c37579174236d52b5b2b00346ff84ff5b980f0'
  fn: saleStart()(uint256)
  is: 1654020000
  says: the sale started on 2022-05-31
  for:
  - what
- id: supply
  call: '0x38c37579174236d52b5b2b00346ff84ff5b980f0'
  fn: totalSupply()(uint256)
  is: 2265
  says: 2,265 tokens are minted
  for:
  - what
- id: maxsupply
  call: '0x38c37579174236d52b5b2b00346ff84ff5b980f0'
  fn: maxSupply()(uint256)
  is: 5000
  says: the cap is 5,000 tokens, so mints are still possible
  for:
  - what
- id: payees
  source: '0x38c37579174236d52b5b2b00346ff84ff5b980f0'
  file: RetirementClubBabies.sol
  lines:
  - 2135
  - 2140
  has: uint256[] private teamShares_ = [50, 48, 2];
  says: the ETH the contract receives is split among three team payees
  for:
  - whose
- id: owner-shares
  call: '0x38c37579174236d52b5b2b00346ff84ff5b980f0'
  fn: shares(address)(uint256)
  args:
  - '0x76299b8be5ba5723cf4c60fc41c76df30e094922'
  is: 48
  says: the owner is one of the payees, with 48 of 100 shares
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x38c37579174236d52b5b2b00346ff84ff5b980f0'
  is: 18000000000000000
  says: the contract holds 0.018 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-38c37579, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Retirement Club Babies allowlist signer: OZ 4.6 ECDSA, owner can replace; PQ-17 INFORMATIONAL.
    Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. Retirement Club Babies allowlist signer: OZ 4.6 ECDSA, owner can replace; PQ-17 INFORMATIONAL. Refuter agreed."
  claims: "14f31fc15cd53b577661db1befc994f2f5f592a50416d6891dc72ce21d55a13b"
related: []
---

## What happens

This NFT contract's allowlist mints, free and paid, need a signature from one stored signer key, checked with ECDSA only; the sale is open. If that key's account takes real code, both mints fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0x38c37579174236d52b5b2b00346ff84ff5b980f0#code) recovers the mint signature with ECDSA and compares it with the stored signer.
- [setWhitelistAddress](https://etherscan.io/address/0x38c37579174236d52b5b2b00346ff84ff5b980f0#code) lets the owner, an account with a nonce of 492, replace the signer.

## Reviewer notes

### Mechanism

freeMint (lines 2226-2253) and payingMint (lines 2259-2289) each require verifyAddressSigner(whitelistAddress, keccak256(abi.encode(max, msg.sender)), signature). verifyAddressSigner (lines 2199-2207) applies the eth-signed-message prefix and recovers with OpenZeppelin ECDSA 4.6.0, which only calls ecrecover and has no ERC-1271 path; the bytecode has no isValidSignature selector. whitelistAddress is storage slot 19, 0xc8d57d1405cae581b403236919d1d6d20196647d at the block, an account with no code and a nonce of 0 (it signs off chain). setWhitelistAddress (lines 2163-2166) is onlyOwner and refuses the zero address; the owner is 0x76299b8be5ba5723cf4c60fc41c76df30e094922, an account with no code and a nonce of 492. Guards read at the block: paused() is false; saleEnded (slot 21) is false, and endSale, which sets it for good, has not been called; saleStart is 1654020000, in the past; totalSupply is 2,265 of a maxSupply of 5,000, which the owner can change. So both signed mints are live. The ETH held is split among three team payees by PaymentSplitter (shares 50, 48, 2), so it is the operator's.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-size path for a signer with code: the ECDSA 4.6.0 library recovers only, and the selector 0x1626ba7e is absent from the bytecode.
- Ruled out: A closed path: paused() is false, saleEnded (slot 21) is 0, saleStart has passed and 2,265 of 5,000 tokens are minted, so the mints are open at the block.
- Ruled out: A direct path for the same act: aidrop and airdropBatch let the owner mint without a signature, but no buyer can mint or pay without the signer's signature, so the loss is not just a signed shortcut.
- Ruled out: The old note said the signer is the owner; the recovered address is compared with whitelistAddress, a separate stored key the owner sets.
- Ruled out: Something that breaks with nobody migrating: recovery goes through Solidity's ecrecover with all gas forwarded, and the dossier lists no replays and no copies of this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
