---
id: mintmachineerc721finitesequence-4ba9e933-rotate-signer-before-migrating
format: 2
title: Sonar Moji signed mints stop if the signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signing key's account takes real code, and the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ba9e93337235a5a3e85abb77a7ef2898cff0608'
  name: MintMachineERC721FiniteSequence
  code: verified
  code_url: https://etherscan.io/address/0x4ba9e93337235a5a3e85abb77a7ef2898cff0608#code
  copies: 1
  upgradeable: 'no'
  admin: '0x649da245281329796108f2289cc43910aa23545c'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Replace the verification key with setVerificationAddress before that key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x4ba9e93337235a5a3e85abb77a7ef2898cff0608'
  file: contracts/libraries/SignatureVerification.sol
  lines:
  - 28
  - 31
  has: keccak256(data).toEthSignedMessageHash().recover(signature) ==
  says: the signer is recovered with ECDSA and must equal the verification address
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x4ba9e93337235a5a3e85abb77a7ef2898cff0608'
  file: contracts/MintMachineERC721FiniteSequence.sol
  lines:
  - 231
  - 235
  has: _verificationAddress
  says: mintWithSignature checks the signature against the stored verification address
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x4ba9e93337235a5a3e85abb77a7ef2898cff0608'
  file: contracts/MintMachineERC721FiniteSequence.sol
  lines:
  - 328
  - 333
  has: _verificationAddress = verificationAddress_;
  says: setVerificationAddress, owner only, replaces the verification key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x4ba9e93337235a5a3e85abb77a7ef2898cff0608'
  fn: owner()(address)
  is: '0x649da245281329796108f2289cc43910aa23545c'
  says: the owner that can replace the key
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x649da245281329796108f2289cc43910aa23545c'
  min: 42
  says: the owner account has sent transactions
  for:
  - justification
- id: key
  storage: '0x4ba9e93337235a5a3e85abb77a7ef2898cff0608'
  slot: '0x14'
  is: '0x000000000000000000000000ec093ddc3a880c6f051730ec0a44263ca128f1a9'
  says: the stored verification key is set
  for:
  - what
- id: keycode
  code: '0xec093ddc3a880c6f051730ec0a44263ca128f1a9'
  is: empty
  says: the verification key's account has no code at the block
  for:
  - what
- id: state
  call: '0x4ba9e93337235a5a3e85abb77a7ef2898cff0608'
  fn: getState()(uint8)
  is: 1
  says: 'the sale state is PRIVATE: signed mints only'
  for:
  - what
- id: stateenum
  source: '0x4ba9e93337235a5a3e85abb77a7ef2898cff0608'
  file: contracts/MintMachineERC721FiniteSequence.sol
  lines:
  - 55
  - 59
  has: PRIVATE,
  says: state 1 is PRIVATE
  for:
  - what
- id: supply
  call: '0x4ba9e93337235a5a3e85abb77a7ef2898cff0608'
  fn: availableSupply()(uint256)
  is: 6612
  says: 6,612 tokens can still be minted
  for:
  - what
- id: signedtx
  tx: '0xf8de561ba6d822d1f52ffe76b6bb56711a768078eba851215d34cfd2cf90476e'
  to: '0x4ba9e93337235a5a3e85abb77a7ef2898cff0608'
  ok: true
  says: a call of mintWithSignature (selector 0xa13bfd65) to this contract succeeded
  for:
  - evidence-2
- id: withdraw
  source: '0x4ba9e93337235a5a3e85abb77a7ef2898cff0608'
  file: contracts/MintMachineERC721FiniteSequence.sol
  lines:
  - 342
  - 345
  has: payable(msg.sender).transfer(balance);
  says: mint proceeds go to the owner through withdraw
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4ba9e93337235a5a3e85abb77a7ef2898cff0608'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: ts-then
  call: '0x4ba9e93337235a5a3e85abb77a7ef2898cff0608'
  fn: totalSupply()(uint256)
  is: 3388
  at: 24700000
  says: 3,388 tokens existed at block 24,700,000
  for:
  - what
- id: ts-now
  call: '0x4ba9e93337235a5a3e85abb77a7ef2898cff0608'
  fn: totalSupply()(uint256)
  is: 3388
  says: 'still 3,388 tokens at the block: nothing minted in between'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4ba9e933, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card presents signed mints as an active sale. No signed mint is seen after block
    13,548,692 (2021), and totalSupply is 3,388 at both block 24,700,000 and the pinned block. The 9 recent transactions
    are Seaport resales. The card should say the signed sale has been dormant since 2021 and the live owner could
    restart it. (the card was edited after this answer)'
- who: reader-83, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Sonar Moji MintMachine: mintWithSignature recovers an ECDSA signature and requires the stored
    verification key; setVerificationAddress lets the owner (account without code, nonce 42) replace it. Sale state
    PRIVATE (signed mints only), 6,612 left. Migration notice, PQ-17, INFORMATIONAL (from LOW). Refuter objected
    that the card read as an active sale; reader''s correction: What happens now says supply has not grown since
    block 24,700,000 (totalSupply 3,388 at both blocks, two call checks) and sentences were shortened.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and compare show the ECDSA signer checked against the verification key the owner's setter replaces; getState is PRIVATE and totalSupply 3,388 at both blocks states the idle sale"
  claims: "ffc766f3452d0d25f422e84122ccd515274d05185a6dc4996c86a6b981c8cba9"
related: []
---

## What happens

This NFT sale mints to a buyer whose order a stored verification key signed with ECDSA. Signed mints are open, but supply has not grown since block 24,700,000. If that key's account takes real code, signed mints fail; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0x4ba9e93337235a5a3e85abb77a7ef2898cff0608#code) compares the ECDSA signer with the stored verification address, which the owner can replace.
- [A signed mint](https://etherscan.io/tx/0xf8de561ba6d822d1f52ffe76b6bb56711a768078eba851215d34cfd2cf90476e) through mintWithSignature succeeded in 2021.

## Reviewer notes

### Mechanism

mintWithSignature (MintMachineERC721FiniteSequence.sol, lines 205-244) requires state PRIVATE or PUBLIC, a fresh mintKey and a set _verificationAddress, then calls SignatureVerification.requireValidSignature, which recovers the signer of keccak256(msg.sender, tokenCount, valueInWei, mintKey, this) with OpenZeppelin ECDSA and requires it to equal _verificationAddress (library lines 18-33). setVerificationAddress (lines 328-333, onlyOwner) replaces the key. At the block the state is PRIVATE (1), so public mint() is off and signed mints are the open path; 6,612 of 10,000 tokens remain. The key in storage slot 20 is 0xec093ddc..., an account with no code and nonce 0. The owner 0x649da245... is an account with no code and nonce 42. Under EIP-8151 the recovery returns nothing once the key's account has real code, so signed mints revert with 'signature invalid' until the owner sets a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a key with code: requireValidSignature has none (library lines 18-33).
- Ruled out: an unset or contract key: slot 20 holds 0xec093ddc3a880c6f051730ec0a44263ca128f1a9, which has no code at the block.
- Ruled out: a closed path: the state is PRIVATE and 6,612 tokens remain; the owner, an active account, can also set PUBLIC or mint directly with mintToAddress (lines 251-259).
- Ruled out: a proxy or copies: the address is not a proxy and the dossier lists no other address running this code.
- Ruled out: a gas limit fixed in code: the recovery goes through OpenZeppelin ECDSA with all gas forwarded; no replay fails here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
