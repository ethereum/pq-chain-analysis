---
id: mentalcollege-b9a07fbd-rotate-signer-before-migrating
format: 2
title: Mint permit signer must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Permits stop working if the signer moves to real code; the owner can replace the signer, and no mint
  window is open.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9a07fbd894732978074d19aa3fc0b7ba46245f7'
  name: MentalCollege
  code: verified
  code_url: https://etherscan.io/address/0xb9a07fbd894732978074d19aa3fc0b7ba46245f7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the permit signer with transferPermitOwnership before moving that signer's account to real code.
evidence_level: source
checks:
- id: ecrec
  source: '0xb9a07fbd894732978074d19aa3fc0b7ba46245f7'
  file: contracts/SignatureChecker.sol
  line: 59
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xb9a07fbd894732978074d19aa3fc0b7ba46245f7'
  file: contracts/SignatureChecker.sol
  line: 76
  has: return recover(digest, v, r, s) == signer;
  says: the recovered address is compared with the signer given
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xb9a07fbd894732978074d19aa3fc0b7ba46245f7'
  file: contracts/MentalCollege.sol
  lines:
  - 215
  - 223
  has: _permitOwner,
  says: the permit check passes the stored permit owner as the signer
  for:
  - what
- id: signed
  source: '0xb9a07fbd894732978074d19aa3fc0b7ba46245f7'
  file: contracts/MentalCollege.sol
  lines:
  - 251
  - 252
  has: return validateContentSignature(content);
  says: the permit is used when the early or privileged mint window is open
  for:
  - what
- id: setter
  source: '0xb9a07fbd894732978074d19aa3fc0b7ba46245f7'
  file: contracts/MentalCollege.sol
  lines:
  - 91
  - 94
  has: function transferPermitOwnership(address newPermitOwner)
  says: a function replaces the stored permit owner and carries the owner-only modifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  source: '0xb9a07fbd894732978074d19aa3fc0b7ba46245f7'
  file: contracts/MentalCollege.sol
  line: 62
  has: require(_owner == msg.sender, "Caller is not the owner");
  says: the owner-only modifier compares the caller with the stored owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: settime
  source: '0xb9a07fbd894732978074d19aa3fc0b7ba46245f7'
  file: contracts/MentalCollege.sol
  lines:
  - 136
  - 143
  has: function setMintTime(
  says: a function sets the mint times and carries the owner-only modifier
  for:
  - what
- id: settime-guard
  source: '0xb9a07fbd894732978074d19aa3fc0b7ba46245f7'
  file: contracts/MentalCollege.sol
  line: 147
  has: publicMintStart >= earlyMintStart + earlyDuration,
  says: new times are accepted when in order, with no check against the present
  for:
  - what
- id: owner-ok
  call: '0xb9a07fbd894732978074d19aa3fc0b7ba46245f7'
  fn: transferPermitOwnership(address)()
  args:
  - '0xc5881c58d67cf6c336f4c7e01eac9deed0892ae2'
  from: '0xf31b3a1fde09eebc085e01c81b028ea6e5cd3363'
  says: this address can call the replacement function without reverting
  is: []
  for:
  - action
  - justification
  - what
- id: owner-no
  call: '0xb9a07fbd894732978074d19aa3fc0b7ba46245f7'
  fn: transferPermitOwnership(address)()
  args:
  - '0xc5881c58d67cf6c336f4c7e01eac9deed0892ae2'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Caller is not the owner
  says: any other address is refused
  for:
  - action
  - justification
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the timestamp at the block
  for:
  - justification
  - what
- id: times
  call: '0xb9a07fbd894732978074d19aa3fc0b7ba46245f7'
  fn: getMintInfo()((uint48,uint48,uint48,uint48,uint32,uint32,uint256))
  is:
  - 1670850000
  - 3599
  - 1670853600
  - 18000
  - 1670936400
  - 7200
  - 42000000000000000
  says: the three mint windows start and end far before that timestamp
  for:
  - justification
  - what
- id: signer-code
  code: '0xc5881c58d67cf6c336f4c7e01eac9deed0892ae2'
  is: empty
  says: the stored permit owner has no code
  for:
  - notes
- id: signer-nonce
  nonce: '0xc5881c58d67cf6c336f4c7e01eac9deed0892ae2'
  is: 0
  says: the stored permit owner has sent no transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xb9a07fbd, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: the mint permit is an ECDSA recovery compared with a stored signer only
    the owner can replace; dormant at the block (the mint windows ended; the owner can reopen); refuter agreed,
    no objections.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover == _permitOwner (SignatureChecker.sol:59,76); transferPermitOwnership and setMintTime are onlyOwner; all windows end before block time 1794969479; dormant path stated."
  claims: "79fe16a79046ffb4a201b1224e384ca4e5b5b9847d63c6323771dd895623f586"
related: []
---

## What happens

The mint checks a permit by recovering an ECDSA signature and comparing it with a stored address. If that address takes real code, its permits stop being accepted; the owner can replace it. All three mint windows ended before the block, so the signed path is dormant; the owner can set new times.

## Evidence

- [The permit check](https://etherscan.io/address/0xb9a07fbd894732978074d19aa3fc0b7ba46245f7#code) compares the recovered address with the stored signer.
- [The replacement function](https://etherscan.io/address/0xb9a07fbd894732978074d19aa3fc0b7ba46245f7#code) is limited to the owner.

## Reviewer notes

### Mechanism

ecrec and cmp: the permit is valid when the address recovered by ECDSA equals the stored address; verify and signed show where it is used. setter and guard: the owner replaces the stored address. owner-ok and owner-no show who may call it. signer-code and signer-nonce show the stored address has no code and has sent nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: cmp shows a plain comparison of the recovered address with the stored one.
- Ruled out: A closed path: settime and settime-guard let the owner set new times, so the path can reopen.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
