---
id: skulourful-3a987f09-rotate-signer-before-migrating
format: 2
title: Skulourful allowlist mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace the key with setSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee'
  name: Skulourful
  code: verified
  code_url: https://etherscan.io/address/0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa08e124535f242487d55dcb139c5d666efa24702'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 76
impact: liveness
action: Replace the signer with setSigner before that key's account takes real code, if the allowlist mint is ever
  reopened.
evidence_level: source
checks:
- id: recover
  source: '0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee'
  file: contracts/lib/signed.sol
  line: 33
  has: return hash.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee'
  file: contracts/lib/signed.sol
  line: 42
  has: return extracted == _signer;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee'
  file: contracts/lib/signed.sol
  lines:
  - 20
  - 21
  has: function setSigner(address signer) external onlyOwner {
  says: the owner replaces the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee'
  slot: '0xb'
  is: '0x0000000000000000000000001c96e14cc85f55d0b58e7ba41d1dc64a4d39be56'
  says: the stored signer is 0x1c96e14c...be56
  for:
  - what
- id: signercode
  code: '0x1c96e14cc85f55d0b58e7ba41d1dc64a4d39be56'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: owner
  call: '0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee'
  fn: owner()(address)
  is: '0xa08e124535f242487d55dcb139c5d666efa24702'
  says: the owner
  for:
  - action
  - justification
  - what
  - whose
- id: ownercode
  code: '0xa08e124535f242487d55dcb139c5d666efa24702'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - justification
- id: supply
  call: '0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee'
  fn: totalSupply()(uint256)
  is: 6666
  says: 6,666 tokens are minted
  for:
  - evidence-2
  - what
- id: size
  call: '0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee'
  fn: collectionSize()(uint256)
  is: 6666
  says: the collection size is 6,666
  for:
  - evidence-2
  - what
- id: cap
  source: '0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee'
  file: contracts/Skulourful.sol
  line: 122
  has: require(supply.add(amount) <= collectionSize, "Max supply reached");
  says: an allowlist mint must stay within the collection size
  for:
  - what
- id: setcap
  source: '0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee'
  file: contracts/Skulourful.sol
  line: 230
  has: function setCollectionSize(uint256 _newCollectionSize) external onlyOwner {
  says: the owner can change the collection size
  for:
  - evidence-2
  - what
- id: paused
  call: '0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: ogstart
  call: '0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee'
  fn: skulistSaleStart()(uint256)
  is: 1666808100
  says: the allowlist sale started in October 2022
  for:
  - what
- id: mintto
  source: '0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee'
  file: contracts/Skulourful.sol
  line: 135
  has: function mintTo(uint256[] calldata quantity, address[] calldata recipient)
  says: mintTo mints to any recipients
  for:
  - what
- id: minttoowner
  source: '0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee'
  file: contracts/Skulourful.sol
  line: 138
  has: onlyOwner
  says: mintTo is owner-only and takes no signature
  for:
  - what
- id: publicmint
  source: '0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee'
  file: contracts/Skulourful.sol
  line: 62
  has: function mint(uint8 amount)
  says: the public mint takes no signature
  for:
  - what
- id: no1271
  selector: '0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: withdraw
  source: '0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee'
  file: contracts/Skulourful.sol
  lines:
  - 45
  - 48
  has: function withdraw() external payable onlyOwner {
  says: the owner withdraws the whole ETH balance to itself
  for:
  - whose
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee'
  is: 1000000000
  says: the contract holds 1,000,000,000 wei
  for:
  - whose
- id: hex
  call: '0x2b591e99afe9f32eaa6214f7b7629768c40eeb39'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee'
  is: 100000000
  says: the contract holds 1 HEX
  for:
  - notes
- id: notransfer
  bytecode: '0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee'
  has: 63a9059cbb
  absent: true
  says: the code has no ERC-20 transfer call
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3a987f09, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Skulourful NFT: the allowlist mint accepts an ECDSA signature from one stored signer, with no ERC-1271
    path; the owner, a live account, replaces it with setSigner. Confirmed INFORMATIONAL PQ-17, dormant: 6,666 of
    6,666 minted; the owner can raise the cap with setCollectionSize. whose operator: withdraw is owner-only and
    sends the whole ETH balance. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed.sol:33,42 recover and compare with stored _signer, owner-only setSigner; supply=collectionSize=6666 makes mintPrivate dormant, reopenable by setCollectionSize (line 230)"
  claims: "14ce94d4d7c2358adb49c86ec9b8039896dc960c5c55d79654c5f037e069c6cf"
related: []
---

## What happens

Skulourful's allowlist mint needs an ECDSA signature from the one signer key the owner stores. All 6,666 tokens are minted, so it is dormant until the owner raises the cap. The owner's mintTo and the public mint need no signature. If the signer's account takes real code, allowlist mints fail.

## Evidence

- The [verified source](https://etherscan.io/address/0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee#code) recovers the signature with ECDSA and compares it with the stored signer; the owner sets it with setSigner.
- The [contract](https://etherscan.io/address/0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee#readContract) reports a total supply of 6,666 and a collection size of 6,666; the owner can change the size.

## Reviewer notes

### Mechanism

mintPrivate (Skulourful.sol 85-133) calls verifySignature or verifySignatureOG (signed.sol), which hash this address, msg.sender and a stored secret, recover the signer with OpenZeppelin ECDSA (line 33) and require it to equal _signer (line 42). The stored signer (slot 11) is 0x1c96e14c...be56, an account with no code and nonce 0. setSigner (line 20) is onlyOwner; the owner is 0xa08e1245...4702, an account with no code and nonce 56. Both branches of mintPrivate require supply plus amount (at least 1) to stay within collectionSize (lines 106, 122); totalSupply and collectionSize are both 6,666 at the block, so every allowlist mint reverts. setCollectionSize (line 230, onlyOwner) reopens it. The contract is not paused and every sale start time has passed. mintTo (onlyOwner) and the public mint (anyone, per-address cap) mint without a signature. withdraw (onlyOwner) sends the whole ETH balance, 1,000,000,000 wei, to the owner. The contract also holds 100,000,000 base units of HEX (1 HEX), and its code has no ERC-20 transfer call to move them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code has no isValidSignature call (selector 0x1626ba7e absent); the check is ECDSA only.
- Ruled out: a fixed gas amount: the recovery uses OpenZeppelin ECDSA, a staticcall forwarding all gas.
- Ruled out: a closed path: the cap that keeps it dormant has an owner-only setter, and the owner is a live account with no code.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
