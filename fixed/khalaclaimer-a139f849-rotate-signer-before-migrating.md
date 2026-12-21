---
id: khalaclaimer-a139f849-rotate-signer-before-migrating
format: 2
title: Khala claims stop if the claim signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner Safe can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa139f849000c5438855032ebfeed9ee104023a73'
  name: KhalaClaimer
  code: verified
  code_url: https://etherscan.io/address/0x44f8d195e3fb4d6f8611748761dbfaef2eb1ae0e#code
  proxy_of: '0x44f8d195e3fb4d6f8611748761dbfaef2eb1ae0e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x95b3aa6f6a823671f1623e67526b37f4386a6c82'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call setSigner from the owner Safe with a new key before the current signer's account moves to real code.
evidence_level: source
checks:
- id: verify
  source: '0x44f8d195e3fb4d6f8611748761dbfaef2eb1ae0e'
  file: src/KhalaClaimer.sol
  line: 59
  has: return message.toEthSignedMessageHash().recover(signature) == signer;
  says: the claim signature is recovered with ECDSA and compared with one signer address
  for:
  - evidence-1
  - justification
  - what
- id: claimfn
  source: '0x44f8d195e3fb4d6f8611748761dbfaef2eb1ae0e'
  file: src/KhalaClaimer.sol
  lines:
  - 83
  - 89
  has: require(_verify(message, signature, _signer), InvalidSignature());
  says: claim pays an allocation only when the stored signer signed it
  for:
  - evidence-1
  - what
  - whose
- id: setsigner
  source: '0x44f8d195e3fb4d6f8611748761dbfaef2eb1ae0e'
  file: src/KhalaClaimer.sol
  lines:
  - 40
  - 43
  has: function setSigner(address signer) public onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminclaim
  source: '0x44f8d195e3fb4d6f8611748761dbfaef2eb1ae0e'
  file: src/KhalaClaimer.sol
  line: 79
  has: function adminClaim(address user, uint256 free, uint256 staked, address receiver) public onlyOwner {
  says: the owner can pay a claim without a signature
  for:
  - evidence-2
  - what
- id: owner
  call: '0xa139f849000c5438855032ebfeed9ee104023a73'
  fn: owner()(address)
  is: '0xf5b47d8dbf38efae7f6b6e418eb023a4fa51bbbd'
  says: the owner is a Safe
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0xf5b47d8dbf38efae7f6b6e418eb023a4fa51bbbd'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner Safe needs 2 signatures
  for:
  - evidence-2
- id: signer
  storage: '0xa139f849000c5438855032ebfeed9ee104023a73'
  slot: '0x2'
  is: '0x0000000000000000000000012f16ce667dec1c9c2d659a7bc0f368cdd3f582dc'
  says: the stored signer is 0x2f16ce66 and the deposit flag is set
  for:
  - what
- id: signercode
  code: '0x2f16ce667dec1c9c2d659a7bc0f368cdd3f582dc'
  is: empty
  says: the signer account has no code today
  for:
  - notes
- id: vpha
  call: '0x21d6ec8fc14caacc55afa23cba66798dab3a0ec0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa139f849000c5438855032ebfeed9ee104023a73'
  is: '8175591662182675399000000'
  says: the contract holds 8,175,591.66 vPHA
  for:
  - evidence-3
  - whose
- id: pha
  call: '0x6c5ba91642f10282b576d91922ae6448c9d52f4e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa139f849000c5438855032ebfeed9ee104023a73'
  is: '0'
  says: the contract holds no PHA
  for:
  - notes
- id: no1271
  bytecode: '0x44f8d195e3fb4d6f8611748761dbfaef2eb1ae0e'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the implementation
  for:
  - notes
- id: no1271s
  bytecode: '0x44f8d195e3fb4d6f8611748761dbfaef2eb1ae0e'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 magic in the implementation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a139f849, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: KhalaClaimer proxy running 0x44f8d195: claims pay only with an ECDSA signature from one stored signer
    (no ERC-1271); the owner, a live 2-of-5 Safe, can replace it with setSigner or pay the same claims through adminClaim.
    Holds the claimants'' vPHA (unpriced). PQ-17, INFORMATIONAL. Kept; the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim needs the stored signer's ECDSA signature (KhalaClaimer.sol:59,86), setSigner and adminClaim are onlyOwner (lines 40, 79), owner is a 2-of-5 Safe, _deposited set and vPHA held"
  claims: "285c2a833825623e2702256f30a4a6f826afb2c4a59d424e007cdbee7a7f487e"
related: []
---

## What happens

This contract pays out PHA and vPHA allocations to anyone who presents a claim signed with ECDSA by one stored signer key. If that signer's account moves to real code, signed claims fail until the owner Safe sets a new signer or pays claims itself.

## Evidence

- [claim](https://etherscan.io/address/0x44f8d195e3fb4d6f8611748761dbfaef2eb1ae0e#code) recovers the signature with ECDSA and requires it to equal the stored signer.
- The [owner Safe](https://etherscan.io/address/0xf5b47d8dbf38efae7f6b6e418eb023a4fa51bbbd), 2 of 5, can replace the signer with setSigner or pay a claim with adminClaim.
- The [contract](https://etherscan.io/address/0xa139f849000c5438855032ebfeed9ee104023a73) holds 8,175,591.66 vPHA still to be claimed.

## Reviewer notes

### Mechanism

The address is a transparent proxy for KhalaClaimer (0x44f8d195). claim (lines 83-89) hashes 'Claim Khala Asset', user, free, staked and receiver, and _verify (lines 58-60) applies the Ethereum signed-message prefix, recovers the signer with OpenZeppelin ECDSA.recover (the ecrecover precompile, all gas forwarded) and compares it with the stored _signer. _claim then sends free PHA and staked vPHA to the receiver once per user. setSigner (lines 40-43) and adminClaim (line 79) are onlyOwner. At block 26,438,999: _asset is PHA (0x6c5b), _vault is vPHA (0x21d6), _signer is 0x2f16ce66 (an account with no code that has never sent a transaction, so presumed live), _deposited is true; the owner is a Safe 1.4.1 with threshold 2 of 5 owners and Safe nonce 14; the proxy admin 0x95b3 is a ProxyAdmin owned by the same Safe. The contract holds 8,175,591.66 vPHA and no PHA or ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the implementation's bytecode holds neither 1626ba7e nor 0b135d3f, and _verify only compares the recovered address (lines 58-60).
- Ruled out: a break with nobody migrating: the recovery forwards all gas through the ecrecover builtin, no fixed gas amount; no replay exists for this address.
- Ruled out: a dormant or closed path: _deposited is true and the contract still holds vPHA, so signed claims remain open.
- Ruled out: users' own keys: users sign nothing; the stored signer signs each claim and anyone may submit it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
