---
id: adsg-09467b92-signed-shortcut-lost
format: 2
title: Angry Dolphins holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09467b92980619c8824c24cc60e5eae8d7708bae'
  name: ADSG
  code: verified
  code_url: https://etherscan.io/address/0x09467b92980619c8824c24cc60e5eae8d7708bae#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb42345a8220e17eff42e0185f5ecfa8c36f0e972'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and permitAll stop once their account takes real code and answers no ERC-1271;
  approve keeps working.
evidence_level: source
checks:
- id: permit-check
  source: '0x09467b92980619c8824c24cc60e5eae8d7708bae'
  file: contracts/AngryDolphinsGen0.sol
  line: 128
  has: SignatureChecker.isValidSignatureNow(signer, digest, sig)
  says: permit accepts the signer only if SignatureChecker approves the signature
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-first
  source: '0x09467b92980619c8824c24cc60e5eae8d7708bae'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 30
  - 31
  has: ECDSA.tryRecover(hash, signature);
  says: the signature is recovered with ECDSA first, and ERC-1271 is asked only afterwards
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x09467b92980619c8824c24cc60e5eae8d7708bae'
  file: contracts/ERC721s.sol
  line: 82
  has: function approve(address spender, uint256 id) public virtual {
  says: approve is a direct call by the holder, with no signature
  for:
  - action
  - justification
  - what
- id: approve-all
  source: '0x09467b92980619c8824c24cc60e5eae8d7708bae'
  file: contracts/ERC721s.sol
  line: 90
  has: function setApprovalForAll(address operator, bool approved) public virtual {
  says: setApprovalForAll is a direct call by the holder, with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x09467b92980619c8824c24cc60e5eae8d7708bae'
  fn: totalSupply()(uint256)
  is: '300'
  says: the collection has 300 tokens
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-09467b92, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; the live proxy of a removed bare implementation.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/permitAll (AngryDolphinsGen0.sol:128,~165) rely on isValidSignatureNow, ECDSA first (SignatureChecker.sol:30); approve/setApprovalForAll remain direct; no pause guard."
  claims: "846598e46cd4b37551cd04baf70fa97496fb05a91cc6a3a0925b0c943dca89b0"
related: []
---

## What happens

Holders of this 300-token NFT collection can approve a spender by signing a permit. The signature is checked with ECDSA, then through ERC-1271. A holder whose account takes real code and answers no ERC-1271 loses the signed route; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x09467b92980619c8824c24cc60e5eae8d7708bae#code) accepts the signer only through isValidSignatureNow.
- [isValidSignatureNow](https://etherscan.io/address/0x09467b92980619c8824c24cc60e5eae8d7708bae#code) recovers with ECDSA first, then asks the signer's contract.

## Reviewer notes

### Mechanism

permit(signer, spender, tokenId, deadline, sig) and permitAll(signer, operator, deadline, sig) build an EIP-712 digest and require SignatureChecker.isValidSignatureNow(signer, digest, sig) (OpenZeppelin 4.5.0). That function tries ECDSA.tryRecover and matches the signer; only if that fails it staticcalls isValidSignature on the signer. Under EIP-8151 ecrecover returns nothing for a signer whose account has real code, so only the ERC-1271 fallback remains. approve(spender,id) and setApprovalForAll(operator,approved) are direct calls by the holder and need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the first row of this address (the stored mint signer) is not affected: totalSupply equals the 300 maximum, so minting is finished.
- Ruled out: an EIP-7702 delegation keeps recovering, so those holders are unaffected.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
