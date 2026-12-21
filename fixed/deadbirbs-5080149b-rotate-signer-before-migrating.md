---
id: deadbirbs-5080149b-rotate-signer-before-migrating
format: 2
title: DeadBirbs minting stops if its attribute signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5080149b704cfca889cd7acce716fd19632e9c6b'
  name: DeadBirbs
  project: deadbirbs
  code: verified
  code_url: https://etherscan.io/address/0x5080149b704cfca889cd7acce716fd19632e9c6b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbf7b6b91206546b9e9c364bc242a9713d748dfc2'
value:
  usd: 32
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the attribute signer with setAttributeSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5080149b704cfca889cd7acce716fd19632e9c6b'
  file: contracts/AttributeStore.sol
  line: 28
  has: require(signer == messageHash.toEthSignedMessageHash().recover(signature)
  says: the signature over the attributes is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ozver
  source: '0x5080149b704cfca889cd7acce716fd19632e9c6b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 2
  has: OpenZeppelin Contracts (last updated v4.7.3)
  says: the recovery uses OpenZeppelin ECDSA 4.7.3, which has no ERC-1271 path
  for:
  - what
- id: mint
  source: '0x5080149b704cfca889cd7acce716fd19632e9c6b'
  file: contracts/DeadBirbs.sol
  lines:
  - 57
  - 59
  has: verifyAttributes(attributes, signature);
  says: the public mint checks the sale window and then the attribute signature
  for:
  - what
- id: ownermint
  source: '0x5080149b704cfca889cd7acce716fd19632e9c6b'
  file: contracts/DeadBirbs.sol
  lines:
  - 67
  - 68
  has: function ownerMint(string calldata attributes, bytes calldata signature, address recipient) external onlyOwner
    nonReentrant {
  says: the owner can mint without a sale window, also with the attribute signature
  for:
  - what
- id: setter
  source: '0x5080149b704cfca889cd7acce716fd19632e9c6b'
  file: contracts/AttributeStore.sol
  lines:
  - 17
  - 19
  has: function setAttributeSigner(address signer) public onlyOwner {
  says: the owner can replace the attribute signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5080149b704cfca889cd7acce716fd19632e9c6b'
  fn: attributeSigner()(address)
  is: '0xfcf023768266fd81aac5a19d48c10697ce394ca1'
  says: the stored attribute signer at the block
  for:
  - evidence-1
  - what
- id: signercode
  code: '0xfcf023768266fd81aac5a19d48c10697ce394ca1'
  is: empty
  says: the signer's account has no code, so its signatures count today
  for:
  - notes
- id: signernonce
  nonce: '0xfcf023768266fd81aac5a19d48c10697ce394ca1'
  is: 0
  says: the signer key has a nonce of 0
  for:
  - notes
- id: owner
  call: '0x5080149b704cfca889cd7acce716fd19632e9c6b'
  fn: owner()(address)
  is: '0xbf7b6b91206546b9e9c364bc242a9713d748dfc2'
  says: the owner that can replace the signer and reopen the sale
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xbf7b6b91206546b9e9c364bc242a9713d748dfc2'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xbf7b6b91206546b9e9c364bc242a9713d748dfc2'
  is: 3
  says: the owner has a nonce of 3
  for:
  - notes
- id: saleended
  call: '0x5080149b704cfca889cd7acce716fd19632e9c6b'
  fn: deadBirbMint(string,bytes)()
  args:
  - a
  - 0x
  reverts_with: sale has been ended
  says: the public sale has ended at the block
  for:
  - what
- id: reopen
  source: '0x5080149b704cfca889cd7acce716fd19632e9c6b'
  file: contracts/Seller.sol
  line: 79
  has: function setPublicSale(uint256 startDate, uint256 duration, uint256 price, uint256 quantityLimit) public
    onlyOwner {
  says: the owner can set a new public sale window
  for:
  - what
- id: revenue
  source: '0x5080149b704cfca889cd7acce716fd19632e9c6b'
  file: contracts/DeadBirbs.sol
  lines:
  - 180
  - 182
  has: 'beneficiary.call{value: address(this).balance}'
  says: the ETH held is mint revenue that the owner sends to its beneficiary
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5080149b704cfca889cd7acce716fd19632e9c6b'
  is: 18000000000000000
  says: the contract holds 0.018 ETH
  for:
  - whose
- id: minttx
  tx: '0xb1e8d160807962cd14d4b3a11f061c9208125182eccf4542d35ac1bae804a046'
  to: '0x5080149b704cfca889cd7acce716fd19632e9c6b'
  ok: true
  says: a public mint to this contract succeeded
  for:
  - notes
- id: team
  source: '0x5080149b704cfca889cd7acce716fd19632e9c6b'
  file: contracts/DeadBirbs.sol
  line: 2
  has: 'Creator: deadbirbs.xyz'
  says: the verified source names deadbirbs.xyz as its creator
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5080149b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: the linked 2023 transaction is an owner mint (ownerMint by the then-owner 0x4a6f…),
    not a public mint; the card should say ''An owner mint went through this signature check in 2023'' or link one
    of the public mints by 0x06e304d9… (the card was edited after this answer)'
- who: reader-44, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DeadBirbs attribute signer: OZ 4.7.3 ECDSA, owner can replace; PQ-17 INFORMATIONAL, dormant.
    Refuter objected that evidence-3''s transaction is an owner mint, not a public mint; fixed: evidence-3 removed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. DeadBirbs attribute signer: OZ 4.7.3 ECDSA, owner can replace; PQ-17 INFORMATIONAL, dormant. Refuter objected that evidence-3's transaction is an owner mint, not a public mint; fixed: evidence-3 removed."
  claims: "e39917ae3a7c55ac0d6de64d93d4f63ec65484e2f0aebbcbb0526b85aef763cd"
related: []
---

## What happens

DeadBirbs mints an NFT only with an ECDSA signature of its attributes from one stored signer key. Its public sale has ended; the owner can reopen it and can still mint. If that key's account takes real code, minting stops until the owner replaces the key.

## Evidence

- [checkSignature](https://etherscan.io/address/0x5080149b704cfca889cd7acce716fd19632e9c6b#code) requires the ECDSA-recovered address to equal the stored attribute signer.
- [setAttributeSigner](https://etherscan.io/address/0x5080149b704cfca889cd7acce716fd19632e9c6b#code) lets the owner, an account without code, replace the signer key.

## Reviewer notes

### Mechanism

deadBirbMint (DeadBirbs.sol 57-59) checks the public sale window, then verifyAttributes; ownerMint (67-68, onlyOwner) calls verifyAttributes with no sale check. verifyAttributes calls checkSignature (AttributeStore.sol 28), which recovers the signer of the attributes string with OpenZeppelin ECDSA 4.7.3 (ECDSA only, no ERC-1271 or code-size branch) and requires it to equal attributeSigner, then requires the attributes not minted before. attributeSigner is 0xfcf0...4ca1 at the block, an account with no code and a nonce of 0, set in the constructor (line 49). setAttributeSigner (AttributeStore.sol 17-19) is onlyOwner; the owner 0xbf7b...dfc2 has no code. The public sale is configured with a duration of 1 second and a call to deadBirbMint reverts with 'sale has been ended'; setPublicSale (Seller.sol 79, onlyOwner) can reopen it. No direct mint path without the signer's signature exists, so this is a stored-key notice, not a signed shortcut.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: OpenZeppelin ECDSA 4.7.3 recover has none, and checkSignature calls only recover (AttributeStore.sol 28).
- Ruled out: a direct path for the same act: both mint functions call verifyAttributes, so no mint skips the signer's signature (PQ-19 step 3 does not apply).
- Ruled out: the Seller allowlist and waitlist signature paths: DeadBirbs never calls verifyAllowlist or verifyWaitlist, and both configs are unset at the block.
- Ruled out: a path closed for good: the owner is an account without code and can reopen the public sale with setPublicSale, and ownerMint stays open to it.
- Ruled out: copies: the dossier lists no other address running this code and no proxy pointing here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
