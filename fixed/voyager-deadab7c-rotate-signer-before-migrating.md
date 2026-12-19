---
id: voyager-deadab7c-rotate-signer-before-migrating
format: 2
title: Voyager mints stop if its signer key's account takes real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdeadab7c1324c0614e1512e3034bddd44f7fface'
  name: Voyager
  code: verified
  code_url: https://etherscan.io/address/0xdeadab7c1324c0614e1512e3034bddd44f7fface#code
  copies: 1
  admin: '0x6b88d0f4e94013b38e7c49ddc24135bfb0e2d49b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 32
impact: liveness
action: Replace the signer with setSigner before its account takes real code, or make sure the new code answers
  ERC-1271 for the mint hash.
evidence_level: source
checks:
- id: isvalid
  source: '0xdeadab7c1324c0614e1512e3034bddd44f7fface'
  file: Voyager.sol
  line: 87
  has: return SignatureChecker.isValidSignatureNow(signer, keccak256(abi.encodePacked(user, quantity)), signature);
  says: mints check the signature against the stored signer through SignatureChecker
  for:
  - evidence-1
  - justification
  - what
- id: version
  source: '0xdeadab7c1324c0614e1512e3034bddd44f7fface'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 2
  has: (last updated v4.5.0)
  says: the library is OpenZeppelin 4.5.0
  for:
  - evidence-1
  - what
- id: ecdsafirst
  source: '0xdeadab7c1324c0614e1512e3034bddd44f7fface'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 30
  - 33
  has: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);
  says: ECDSA recovery is tried first and accepted when it returns the signer
  for:
  - justification
  - what
- id: fallback
  source: '0xdeadab7c1324c0614e1512e3034bddd44f7fface'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 35
  - 38
  has: (bool success, bytes memory result) = signer.staticcall(
  says: only after a mismatch the signer is asked through ERC-1271 isValidSignature
  for:
  - action
  - what
- id: signer
  call: '0xdeadab7c1324c0614e1512e3034bddd44f7fface'
  fn: signer()(address)
  is: '0xdeadbae0dd00000f215f72bba3d6bfb2087a2709'
  says: the stored signer at the block
  for:
  - what
- id: signercode
  code: '0xdeadbae0dd00000f215f72bba3d6bfb2087a2709'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: setter
  source: '0xdeadab7c1324c0614e1512e3034bddd44f7fface'
  file: Voyager.sol
  lines:
  - 117
  - 119
  has: function setSigner(address _signer) external adminOrOwner {
  says: an admin or the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xdeadab7c1324c0614e1512e3034bddd44f7fface'
  fn: owner()(address)
  is: '0x6b88d0f4e94013b38e7c49ddc24135bfb0e2d49b'
  says: the owner that can call setSigner and setSupply
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x6b88d0f4e94013b38e7c49ddc24135bfb0e2d49b'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: presale
  call: '0xdeadab7c1324c0614e1512e3034bddd44f7fface'
  fn: preSaleLive()(bool)
  is: true
  says: the presale is open at the block
  for:
  - what
- id: paused
  call: '0xdeadab7c1324c0614e1512e3034bddd44f7fface'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: total
  call: '0xdeadab7c1324c0614e1512e3034bddd44f7fface'
  fn: totalSupply()(uint256)
  is: 2056
  says: 2,056 tokens minted
  for:
  - what
- id: supply
  call: '0xdeadab7c1324c0614e1512e3034bddd44f7fface'
  fn: supply()(uint256)
  is: 2057
  says: the cap is 2,057, so one mint is left
  for:
  - what
- id: setsupply
  source: '0xdeadab7c1324c0614e1512e3034bddd44f7fface'
  file: Voyager.sol
  lines:
  - 105
  - 107
  has: function setSupply(uint256 _supply) external adminOrOwner {
  says: an admin or the owner can raise the cap
  for:
  - what
- id: total-earlier
  call: '0xdeadab7c1324c0614e1512e3034bddd44f7fface'
  fn: totalSupply()(uint256)
  is: 2056
  at: 24700000
  says: 2,056 tokens were already minted at block 24,700,000, the same as at the card's block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-deadab7c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the signed mint path has not been used since March 2022 (all recoveries in blocks 14,290,821-14,315,199,
    totalSupply unchanged since block 24,700,000); the card should say the presale, while still open with one mint
    left, has been dormant since then (the card was edited after this answer)'
- who: reader-73, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Voyager: mints check the stored signer with OpenZeppelin 4.5.0 SignatureChecker, which tries ECDSA
    first and asks ERC-1271 only on a mismatch, so a signer whose new code does not answer stops mints (LESSONS,
    2026-12-09: 4.x is a migration notice). The owner can rotate it with setSigner. PQ-17, INFORMATIONAL. The author
    first proposed a removal; the first refuter disagreed under that rule and the row was rewritten. The second
    refuter''s one objection was taken: the card now says the presale is unused since at least block 24,700,000
    (supply read there); the card was corrected after its refuter answered.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _isValid (Voyager.sol:87) uses OZ 4.5.0 SignatureChecker, ECDSA first then ERC-1271; setSigner/setSupply adminOrOwner; presale live, unpaused, 2,056 of 2,057 read"
  claims: "aa83c8b8e37f457568fb51b3f05c4188c4272ea8d15a8a3cc73f9c53a052f31d"
related: []
---

## What happens

Voyager sells presale mints to holders of a signature from its stored signer. It tries ECDSA first and asks ERC-1271 only on a mismatch, so a key whose new code does not answer stops mints. The presale is open with one mint left, unused since at least block 24,700,000; the owner can raise the cap.

## Evidence

- [Mint check](https://etherscan.io/address/0xdeadab7c1324c0614e1512e3034bddd44f7fface#code) verifies each mint signature against the stored signer with OpenZeppelin 4.5.0 SignatureChecker.
- [setSigner](https://etherscan.io/address/0xdeadab7c1324c0614e1512e3034bddd44f7fface#code) lets an admin or the owner replace the signer key.

## Reviewer notes

### Mechanism

presaleMint and publicMint (Voyager.sol 46-70) run the mintConditions modifier, which requires _isValid (line 87): SignatureChecker.isValidSignatureNow(signer, keccak256(user, quantity), signature). The library is OpenZeppelin 4.5.0 (SignatureChecker.sol line 2): it calls ECDSA.tryRecover and accepts if the recovered address equals the stored signer (lines 30-33); only otherwise does it staticcall isValidSignature(hash, signature) on the signer (lines 35-38). Under EIP-8151 recovery returns nothing once the signer's account has real code, so mints then depend on that code answering ERC-1271 for this raw hash. setSigner (117-119) is adminOrOwner; the owner is an account without code at the block. At the block the presale is live, the contract is not paused, totalSupply is 2056 of a 2057 cap, and setSupply (105-107) lets an admin or the owner raise the cap.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not affected through the ERC-1271 fallback: OpenZeppelin 4.5.0 asks ERC-1271 only after ECDSA fails, so the path survives only if the signer's new code answers isValidSignature for the mint hash.
- Ruled out: path closed: presale is live, not paused, one mint left under the cap, and setSupply can raise the cap.
- Ruled out: key unset or already code: the signer is set and its account has no code and nonce 0 at the block.
- Ruled out: adminMint (line 41) mints without a signature, but only for admins or the owner; buyers have no direct path.
- Ruled out: the contract holds no ETH at the block (withdraw sends the balance to the treasury).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
