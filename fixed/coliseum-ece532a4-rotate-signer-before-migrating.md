---
id: coliseum-ece532a4-rotate-signer-before-migrating
format: 2
title: Coliseum mint signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xece532a4c06734f6c37d119186578c97f23b6634'
  name: Coliseum
  code: verified
  code_url: https://etherscan.io/address/0xece532a4c06734f6c37d119186578c97f23b6634#code
  copies: 1
  upgradeable: 'no'
  admin: '0x31a92a0aeb512fb2ae1a8850e79894aa3dcb3cd0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the mint signer with setSignerAddress before that key's account moves to real code.
evidence_level: source
checks:
- id: hash
  source: '0xece532a4c06734f6c37d119186578c97f23b6634'
  file: contracts/Coliseum.sol
  line: 98
  has: bytes32 hash = keccak256(abi.encodePacked(msg.sender, _tier));
  says: the signed message is the caller and the tier
  for:
  - what
- id: mintsig
  source: '0xece532a4c06734f6c37d119186578c97f23b6634'
  file: contracts/Coliseum.sol
  line: 100
  has: require(_matchSigner(hash, _sig), "INVALID_SIGNER");
  says: mint reverts unless the signature matches the stored signer
  for:
  - what
- id: match
  source: '0xece532a4c06734f6c37d119186578c97f23b6634'
  file: contracts/Coliseum.sol
  line: 134
  has: return _signerAddress == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature);
  says: the stored signer is compared with the ECDSA-recovered address, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xece532a4c06734f6c37d119186578c97f23b6634'
  file: contracts/Coliseum.sol
  lines:
  - 196
  - 199
  has: function setSignerAddress(address _signer) external onlyOwner {
  says: the owner can replace the signer with any non-zero address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setsale
  source: '0xece532a4c06734f6c37d119186578c97f23b6634'
  file: contracts/Coliseum.sol
  line: 188
  has: function setSaleStarted(bool _saleStarted) external onlyOwner {
  says: the owner opens or closes the sale
  for:
  - what
- id: owner
  call: '0xece532a4c06734f6c37d119186578c97f23b6634'
  fn: owner()(address)
  is: '0x31a92a0aeb512fb2ae1a8850e79894aa3dcb3cd0'
  says: the owner that can replace the signer and restart the sale
  for:
  - action
  - justification
  - what
- id: ownereoa
  code: '0x31a92a0aeb512fb2ae1a8850e79894aa3dcb3cd0'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x31a92a0aeb512fb2ae1a8850e79894aa3dcb3cd0'
  min: 10
  says: the owner has sent transactions
  for:
  - notes
- id: signer
  call: '0xece532a4c06734f6c37d119186578c97f23b6634'
  fn: getSignerAddress()(address)
  from: '0x31a92a0aeb512fb2ae1a8850e79894aa3dcb3cd0'
  is: '0x4a7c890856c1c7595e4b20c8f087250371a8b187'
  says: the stored signer, read as the owner
  for:
  - what
- id: signereoa
  code: '0x4a7c890856c1c7595e4b20c8f087250371a8b187'
  is: empty
  says: the signer is an account without code
  for:
  - what
- id: sale
  call: '0xece532a4c06734f6c37d119186578c97f23b6634'
  fn: saleStarted()(bool)
  is: false
  says: the sale is paused at the block
  for:
  - evidence-2
  - what
- id: supply
  call: '0xece532a4c06734f6c37d119186578c97f23b6634'
  fn: totalSupply()(uint256)
  is: 50
  says: 50 tokens have been minted
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xece532a4c06734f6c37d119186578c97f23b6634'
  is: 0
  says: the contract holds no ETH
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
- who: r-ece532a4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Coliseum NFT: public mint accepts only an ECDSA signature from one stored signer, with no ERC-1271
    path; the owner, a live account without code, can replace it with setSignerAddress. Paused at the block (saleStarted
    false) but the owner can reopen it. PQ-17 migration notice, re-rated from LOW to INFORMATIONAL. The refuter
    agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _matchSigner (Coliseum.sol:134) compares the stored signer with ECDSA.recover, no ERC-1271; owner EOA can rotate it (196-199) and reopen the paused sale (188); state read at block"
  claims: "78f502360a4fe0fa0a5e8095b0b07da6a4218842659a06928f294213924c08c5"
related: []
---

## What happens

Coliseum's public mint needs an ECDSA signature from one stored signer key over the caller and tier. The sale is paused; its owner can restart it. If the signer's account takes real code, mints are refused until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xece532a4c06734f6c37d119186578c97f23b6634#code) compares the ECDSA-recovered address with the stored signer; the owner replaces it with setSignerAddress.
- The [contract](https://etherscan.io/address/0xece532a4c06734f6c37d119186578c97f23b6634) has minted 50 tokens and its sale is paused.

## Reviewer notes

### Mechanism

mint (Coliseum.sol, lines 87-118) requires saleStarted, hashes the caller and tier, refuses a used hash, and requires _matchSigner (line 134), which compares the stored _signerAddress with ECDSA.recover of the eth-signed hash; it then checks the tier price and mints. There is no ERC-1271 branch. setSignerAddress (lines 196-199, onlyOwner) replaces the signer with any non-zero address; setSaleStarted (line 188, onlyOwner) opens or closes the sale. At the block the owner is an account without code (nonce 10), the signer is 0x4a7c890856c1c7595e4b20c8f087250371a8b187, an account without code (nonce 56), saleStarted is false, totalSupply is 50 and tradeableSupply is 33 of 310.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _matchSigner (line 134) has none.
- Ruled out: an unset or contract signer: getSignerAddress, read as the owner, returns an account without code.
- Ruled out: a path closed for good: the sale is paused, but the owner is a live account (nonce 10, no code) and setSaleStarted can reopen it.
- Ruled out: a direct path for everyone: airdrop (lines 123-131) lets the owner mint without a signature, but only to addresses on the soulbound list.
- Ruled out: a rated issue: ECDSA.recover forwards all gas to the precompile, and no signature that another party holds is checked later; each mint hash is used once by its own caller.
- Ruled out: the owner moving to real code: onlyOwner compares msg.sender, so the owner still acts by a direct call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
