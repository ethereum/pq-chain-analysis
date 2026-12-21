---
id: randommint721-324a3c20-rotate-signer-before-migrating
format: 2
title: NFT minter's signer key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Mints stop if the signer moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x324a3c20d7abee967992ec4650b6e40d86f5f93e'
  name: RandomMint721
  code: verified
  code_url: https://etherscan.io/address/0xd66bd1016df96a061e09afaab7072557f792ab16#code
  proxy_of: '0xd66bd1016df96a061e09afaab7072557f792ab16'
  copies: 12
  family: dc880fe7cd2830acf5042e010052d814
  upgradeable: 'no'
  admin: '0x3245c00eb6f6204da8443d1c8677e4d2bf1f0d02'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignerAddress before the signer's account moves to real code.
evidence_level: source
checks:
- id: mintsig
  source: '0xd66bd1016df96a061e09afaab7072557f792ab16'
  file: contracts/mint/RandomMint721.sol
  lines:
  - 47
  - 57
  has: validateSignature(
  says: mint first validates a signature over the buyer's limit, price and fee
  for:
  - what
- id: recover
  source: '0xd66bd1016df96a061e09afaab7072557f792ab16'
  file: contracts/libraries/SignatureProtected.sol
  lines:
  - 27
  - 31
  has: ECDSA.recover(generateHash(packedParams), signature) ==
  says: the recovered address must equal signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd66bd1016df96a061e09afaab7072557f792ab16'
  file: contracts/libraries/SignatureProtected.sol
  lines:
  - 19
  - 21
  has: function setSignerAddress(address _signerAddress) external onlyOwner
  says: the owner can replace the signer
  for:
  - action
  - justification
- id: owner
  call: '0x324a3c20d7abee967992ec4650b6e40d86f5f93e'
  fn: owner()(address)
  is: '0x3245c00eb6f6204da8443d1c8677e4d2bf1f0d02'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownereoa
  code: '0x3245c00eb6f6204da8443d1c8677e4d2bf1f0d02'
  is: empty
  says: the owner is a plain account
  for:
  - justification
- id: signer
  call: '0x324a3c20d7abee967992ec4650b6e40d86f5f93e'
  fn: signerAddress()(address)
  is: '0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2'
  says: the stored signer is set
  for:
  - what
- id: signercode
  code: '0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2'
  is: delegation
  says: the signer holds an EIP-7702 delegation
  for:
  - what
- id: avail
  call: '0x324a3c20d7abee967992ec4650b6e40d86f5f93e'
  fn: getAvailableTokens()(uint256)
  is: '6'
  says: 6 tokens remain
  for:
  - what
- id: max
  call: '0x324a3c20d7abee967992ec4650b6e40d86f5f93e'
  fn: maxSupply()(uint256)
  is: '6'
  says: the supply is 6
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-324a3c20-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This address is an EIP-1167 clone of RandomMint721. mint (RandomMint721.sol lines 47-57) calls
    validateSignature over (this, msg.sender, maxPerWallet, price, fee); SignatureProtected.sol lines 23-32 require
    ECDSA.recover of that hash to equal signerAddress. setSignerAddress (lines 19-21) is onlyOwner. At the block
    the signer is 0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2 (an EIP-7702 delegation) and the owner 0x3245c00eb6f6204da8443d1c8677e4d2bf1f0d02,
    an account with no code and nonce 22. INFORMATIONAL PQ-17 (was LOW), as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines, owner, signer delegation, supply and setter all confirmed; INFORMATIONAL PQ-17 fits (signer rotatable by an EOA owner, delegation keeps working)."
  claims: "c040612db9231392236f5b47c71a4280bc8fc995bab6c30985234e4e84dd159e"
related: []
---

## What happens

This minter mints a token only when the stored signer has signed the buyer's price and limit with ECDSA. If the signer's account takes real code, every mint fails; its current EIP-7702 delegation keeps working. None of its 6 tokens has been minted.

## Evidence

- [validateSignature](https://repo.sourcify.dev/contracts/full_match/1/0xd66bd1016df96a061e09afaab7072557f792ab16/) requires the recovered address to equal the stored signerAddress.

## Reviewer notes

### Mechanism

This address is an EIP-1167 clone of RandomMint721. mint (RandomMint721.sol lines 47-57) calls validateSignature over (this, msg.sender, maxPerWallet, price, fee); SignatureProtected.sol lines 23-32 require ECDSA.recover of that hash to equal signerAddress. setSignerAddress (lines 19-21) is onlyOwner. At the block the signer is 0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2 (an EIP-7702 delegation) and the owner 0x3245c00eb6f6204da8443d1c8677e4d2bf1f0d02, an account with no code and nonce 22.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path: validateSignature has none (SignatureProtected.sol lines 23-32).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
