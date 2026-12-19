---
id: ahboysvsahgirls-dc879409-rotate-signer-before-migrating
format: 2
title: NFT whitelist mints stop if the signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc879409509995f65342e0046a68b8151b8ffc8e'
  name: AhBoysvsAhGirls
  label: 'Ah Boys vs Ah Girls: ABAG Token'
  code: verified
  code_url: https://etherscan.io/address/0xdc879409509995f65342e0046a68b8151b8ffc8e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x819ad0210544cf2469ef0a4a8dfde849fcb373b7'
value:
  usd: 2388
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSigner before the current signer key's account takes real code.
evidence_level: source
checks:
- id: wl
  source: '0xdc879409509995f65342e0046a68b8151b8ffc8e'
  file: contracts/AhBoysvsAhGirls.sol
  lines:
  - 69
  - 79
  has: signerIsValid(HASH_1, _signature)
  says: whitelistMint runs the signature check before minting
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xdc879409509995f65342e0046a68b8151b8ffc8e'
  file: contracts/AhBoysvsAhGirls.sol
  line: 313
  has: address signer = messagehash.toEthSignedMessageHash().recover(
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xdc879409509995f65342e0046a68b8151b8ffc8e'
  file: contracts/AhBoysvsAhGirls.sol
  line: 316
  has: require(signer == SIGNER, "Signature not valid");
  says: the recovered address must equal the stored SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0xdc879409509995f65342e0046a68b8151b8ffc8e'
  file: contracts/AhBoysvsAhGirls.sol
  lines:
  - 104
  - 106
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner replaces SIGNER
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xdc879409509995f65342e0046a68b8151b8ffc8e'
  fn: owner()(address)
  is: '0x819ad0210544cf2469ef0a4a8dfde849fcb373b7'
  says: the owner at the block
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
  - whose
- id: threshold
  call: '0x819ad0210544cf2469ef0a4a8dfde849fcb373b7'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs 2 signatures
  for:
  - evidence-2
- id: signer
  call: '0xdc879409509995f65342e0046a68b8151b8ffc8e'
  fn: SIGNER()(address)
  is: '0xb7eb2287bf010e7cb0adaf2de76e2849d4bf5e86'
  says: the stored signer at the block
  for:
  - action
  - what
- id: signercode
  code: '0xb7eb2287bf010e7cb0adaf2de76e2849d4bf5e86'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - notes
- id: supply
  call: '0xdc879409509995f65342e0046a68b8151b8ffc8e'
  fn: totalSupply()(uint256)
  is: '355'
  says: 355 tokens exist
  for:
  - what
- id: cap
  call: '0xdc879409509995f65342e0046a68b8151b8ffc8e'
  fn: WHITELIST_SUPPLY()(uint256)
  is: '300'
  says: the whitelist cap is 300
  for:
  - what
- id: capcheck
  source: '0xdc879409509995f65342e0046a68b8151b8ffc8e'
  file: contracts/AhBoysvsAhGirls.sol
  lines:
  - 281
  - 287
  has: totalSupply() + _quantity <= WHITELIST_SUPPLY,
  says: a whitelist mint must stay within the whitelist cap
  for:
  - what
- id: revert
  call: '0xdc879409509995f65342e0046a68b8151b8ffc8e'
  fn: whitelistMint(bytes,uint256)()
  args:
  - 0x
  - 1
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Exceeded whitelist supply
  says: a whitelist mint reverts at the cap before the signature is checked
  for:
  - evidence-2
  - what
- id: setwl
  source: '0xdc879409509995f65342e0046a68b8151b8ffc8e'
  file: contracts/AhBoysvsAhGirls.sol
  lines:
  - 116
  - 118
  has: function setWhitelistSupply(uint256 _supply) external onlyDelegates {
  says: a delegate can raise the whitelist cap
  for:
  - evidence-2
  - what
- id: delegate
  call: '0xdc879409509995f65342e0046a68b8151b8ffc8e'
  fn: isDelegate(address)(bool)
  args:
  - '0x819ad0210544cf2469ef0a4a8dfde849fcb373b7'
  from: '0x819ad0210544cf2469ef0a4a8dfde849fcb373b7'
  is: 'true'
  says: the owner is a delegate
  for:
  - evidence-2
  - what
- id: withdraw
  source: '0xdc879409509995f65342e0046a68b8151b8ffc8e'
  file: contracts/AhBoysvsAhGirls.sol
  lines:
  - 165
  - 173
  has: function withdraw() external onlyOwner {
  says: the owner withdraws the ETH held to the team's addresses
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdc879409509995f65342e0046a68b8151b8ffc8e'
  is: '1323373096185458013'
  says: the contract holds 1.32 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dc879409, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: an INFORMATIONAL migration notice, not LOW. Nothing breaks unless the
    key holder moves its own account to code.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signerIsValid requires recover == SIGNER (lines 309-318), owner setSigner (104-106); supply 355 > cap 300 and the owner Safe (threshold 2) is a delegate"
  claims: "99bd9390d2199b35c62a82f9e97189e16aae71db4c418c112ce4d36ef2ef0c15"
related: []
---

## What happens

Whitelist mints of this NFT need an ECDSA signature from one stored signer key. They are closed now: 355 tokens exist and the whitelist cap is 300, which the owner can raise. If that key's account takes real code, whitelist mints fail until the owner sets a new signer.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xdc879409509995f65342e0046a68b8151b8ffc8e#code) recovers the signer with ECDSA and requires it to equal SIGNER, which the owner replaces with setSigner.
- A whitelist mint reverts with "Exceeded whitelist supply"; the [owner](https://etherscan.io/address/0x819ad0210544cf2469ef0a4a8dfde849fcb373b7), a 2-of-3 Safe, can raise the cap.

## Reviewer notes

### Mechanism

whitelistMint (lines 69-79) runs the signerIsValid modifier (lines 309-318): it hashes this address, the constant HASH_1 and msg.sender, recovers the signer from an eth-signed-message hash with OpenZeppelin ECDSA (which calls ecrecover) and requires it to equal the stored SIGNER. setSigner (lines 104-106, onlyOwner) replaces SIGNER. Before that, withinWhitelistSupply (lines 281-287) requires totalSupply plus the quantity to stay within WHITELIST_SUPPLY; at the block totalSupply is 355 and WHITELIST_SUPPLY 300, so every whitelist mint reverts. setWhitelistSupply (lines 116-118, onlyDelegates) can raise the cap; the owner, a Safe 1.3.0 with threshold 2 of 3 owners, is a delegate. publicMint (lines 81-89) needs no signature and stays open to anyone, within 15 tokens per address. The 1.32 ETH held are sale proceeds that withdraw (lines 165-208, onlyOwner) sends to the team addresses; no signature is involved.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the verified source has no isValidSignature call; signerIsValid compares the recovered address only (lines 309-318).
- Ruled out: the signer key unset or already a contract: SIGNER is 0xb7eb2287bf010e7cb0adaf2de76e2849d4bf5e86, an account with no code and nonce 0, which is also the only address the study's table recovered here (68 times, blocks 16,641,151 to 16,647,184).
- Ruled out: a path closed for good: the whitelist cap blocks mints at the block, but setWhitelistSupply lets a delegate (the live owner Safe) raise it, so the path can reopen.
- Ruled out: a direct path for the same act: publicMint mints without a signature at a higher price (0.088 ETH against 0.068 ETH) and with its own per-address allocation, so it is not the same whitelist act; the card does not claim mints stop altogether.
- Ruled out: funds at stake: withdraw needs only the owner and no signature, so the ETH held does not depend on the signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
