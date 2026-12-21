---
id: skulltroopers-ee444648-rotate-signer-before-migrating
format: 2
title: Skull Troopers mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop counting if the signer's account takes real code; the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee4446483fb92b6d21488fd4937053a09a53b7b6'
  name: SkullTroopers
  code: verified
  code_url: https://etherscan.io/address/0xee4446483fb92b6d21488fd4937053a09a53b7b6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd2e2e23b9f82e1351cb38987da181c22d0492aab'
value:
  usd: 1083
  basis: held
activity:
  txs_90d: 77
impact: liveness
action: Replace the mint signer with setSignerAddress before the current signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xee4446483fb92b6d21488fd4937053a09a53b7b6'
  file: contracts/SkullTroopers.sol
  line: 129
  has: return ECDSA.recover(_hash(account, maxFreeMints, maxMints), signature);
  says: the signature is recovered with ECDSA only, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: modifier
  source: '0xee4446483fb92b6d21488fd4937053a09a53b7b6'
  file: contracts/SkullTroopers.sol
  line: 31
  has: == _signerAddress, "user cannot mint"
  says: freeMint and preSaleMint require the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xee4446483fb92b6d21488fd4937053a09a53b7b6'
  file: contracts/SkullTroopers.sol
  line: 136
  has: function setSignerAddress(address signerAddress) external onlyOwner {
  says: the owner replaces the stored signer
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xee4446483fb92b6d21488fd4937053a09a53b7b6'
  fn: owner()(address)
  is: '0xd2e2e23b9f82e1351cb38987da181c22d0492aab'
  says: the owner at the block
  for:
  - action
- id: owner-eoa
  code: '0xd2e2e23b9f82e1351cb38987da181c22d0492aab'
  is: empty
  says: the owner is an account without code, so it can call the setter
  for:
  - action
- id: signer-slot
  storage: '0xee4446483fb92b6d21488fd4937053a09a53b7b6'
  slot: '0x8'
  is: '0x0000000000000000000000003115fef0931af890bd4e600fd5f19591430663c1'
  says: the stored signer is 0x3115fef0931af890bd4e600fd5f19591430663c1
  for:
  - what
- id: signer-eoa
  code: '0x3115fef0931af890bd4e600fd5f19591430663c1'
  is: empty
  says: the signer is an account without code
  for:
  - what
- id: supply
  call: '0xee4446483fb92b6d21488fd4937053a09a53b7b6'
  fn: totalSupply()(uint256)
  is: 8472
  says: 8,472 tokens are minted at the block
  for:
  - what
- id: supply-old
  call: '0xee4446483fb92b6d21488fd4937053a09a53b7b6'
  fn: totalSupply()(uint256)
  at: 18000000
  is: 8472
  says: the same 8,472 tokens were minted at block 18,000,000, so none were minted since
  for:
  - what
- id: max
  source: '0xee4446483fb92b6d21488fd4937053a09a53b7b6'
  file: contracts/SkullTroopers.sol
  line: 21
  has: uint public constant MAX_SUPPLY = 10000;
  says: the supply cap is 10,000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ee444648, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Skull Troopers mint signer must be replaced before its account takes real code. Skull Troopers lets
    an address mint when a stored signer key has signed for it with ECDSA. That signer has no code, and 8,472 of
    10,000 tokens are minted, none since block 18,000,000. If that account takes real code, signed mints stop until
    the owner sets a new signer. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact liveness, whose
    None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SkullTroopers.sol:129,31 recover ECDSA and require == _signerAddress; setSignerAddress onlyOwner (line 136); no 1271 path"
  claims: "bee62befb94a1fc4f138f950d5b3be90e4142426cd444c6614d5f817d6f4c4f1"
related: []
---

## What happens

Skull Troopers lets an address mint when a stored signer key has signed for it with ECDSA. That signer has no code, and 8,472 of 10,000 tokens are minted, none since block 18,000,000. If that account takes real code, signed mints stop until the owner sets a new signer.

## Evidence

- [freeMint and preSaleMint](https://etherscan.io/address/0xee4446483fb92b6d21488fd4937053a09a53b7b6#code) require the ECDSA-recovered address to equal the stored signer.

## Reviewer notes

### Mechanism

freeMint and preSaleMint carry the validSignature modifier (SkullTroopers.sol lines 30-33), which requires recoverAddress(msg.sender, maxFreeMints, maxMints, signature) to equal _signerAddress. recoverAddress calls OpenZeppelin 4.4.0 ECDSA.recover on the EIP-712 hash (line 129); there is no ERC-1271 path, so a signer account that takes real code is never recovered. setSignerAddress (line 136, onlyOwner) replaces the stored signer. The owner is an account without code, and so is the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the contract recovers with ECDSA only (lines 128-130), no SignatureChecker.
- Ruled out: the same act by a direct call: the owner's mint(quantity, receiver) mints without a signature, but only for the owner; a user who holds a signature has no unsigned way to mint at allowlist terms.
- Ruled out: the public dutch-auction mint(uint) is not a path for allowlisted users: its window ended five minutes after dutchEndTimestamp (in the past at the block); the owner's setDates could reopen it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
