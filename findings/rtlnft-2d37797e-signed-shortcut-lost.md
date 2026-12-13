---
id: rtlnft-2d37797e-signed-shortcut-lost
format: 2
title: Loan NFT holders lose signed relays if their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay stops for a holder whose account takes real code; the direct calls stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d37797ee943f4c5e89edc3c520f01dc3f1f2aef'
  name: RtlNft
  code: verified
  code_url: https://etherscan.io/address/0xebe113db1bbf00b10e20e5f8cd3f2e17902e43f3#code
  proxy_of: '0xebe113db1bbf00b10e20e5f8cd3f2e17902e43f3'
  copies: 4
  family: 41e809b35c1fa3a8868b78439f244140
  upgradeable: 'yes'
  admin: '0x2318607c05c87ad7aa14dca14a819af7de88c911'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to submit claims and transfers by direct call, not signed relay, before their accounts move
  to real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0xebe113db1bbf00b10e20e5f8cd3f2e17902e43f3'
  file: project/contracts/utils/Signature.sol
  line: 63
  has: signer = ecrecover(msgHash, v, r, s);
  says: the signature is recovered with the ecrecover precompile and nothing else
  for:
  - evidence-1
  - justification
  - what
- id: gasless
  source: '0xebe113db1bbf00b10e20e5f8cd3f2e17902e43f3'
  file: project/contracts/common/Gasless.sol
  line: 65
  has: (msgSender, offset) = _parseCheckRecoverSigner(_gaslessDomainSeparator, data, offset);
  says: a gasless call takes its sender from the recovered signature
  for:
  - evidence-1
  - what
- id: signer
  source: '0xebe113db1bbf00b10e20e5f8cd3f2e17902e43f3'
  file: project/contracts/rtlNft/Rtl.sol
  line: 324
  has: require(_msgSender() == owner);
  says: claim requires the acting sender to be the token owner
  for:
  - action
  - evidence-2
  - what
- id: direct
  source: '0xebe113db1bbf00b10e20e5f8cd3f2e17902e43f3'
  file: project/contracts/RtlNft.sol
  lines:
  - 174
  - 177
  has: function claim(uint rtlId) external {
  says: claim is also an external function, called directly by the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: selector
  selector: '0xebe113db1bbf00b10e20e5f8cd3f2e17902e43f3'
  fn: claim(uint256)
  says: the deployed implementation has the claim selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2d37797e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree (no objection); the card checked with the node and accepted by a separate
    reviewer model (verify_card).'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Gasless.sol:65 takes the sender from ecrecover (Signature.sol:63); Rtl.sol:324 requires owner; claim is also direct (RtlNft.sol:174); no ERC-1271 or pause guard found."
  claims: "6fabf58a48761ab0c761fa50f83e4104aab28a472b13ed680204ae3cd7b1aa48"
related: []
---

## What happens

This loan NFT lets a holder act by an ECDSA signature that a relayer submits. The recovered signer becomes the acting sender. Claim, approve and transfer also work by direct call. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps working.

## Evidence

- [Signature.sol](https://etherscan.io/address/0xebe113db1bbf00b10e20e5f8cd3f2e17902e43f3#code) recovers the relayed signature with ecrecover.
- [claim](https://etherscan.io/address/0xebe113db1bbf00b10e20e5f8cd3f2e17902e43f3#code) compares the acting sender with the token owner and is also a direct call.

## Reviewer notes

### Mechanism

Gasless._dispatchGasless (Gasless.sol line 65) recovers the signer with Signature.checkDeadlineAndRecoverSignerOrZero (ecrecover, Signature.sol line 63) and stores it as _msgSender. Commands such as CLAIM then require _msgSender() == token owner (Rtl.sol line 324). The same acts exist as direct external functions (claim, approve, setApprovalForAll, transferFrom). The proxy points at implementation 0xebe113db; the token is named TEST NFT with total supply 1 at the block. The scanner's 'no ecrecover' claim is wrong: the source calls ecrecover.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271 for signers with code: the gasless path has none (Signature.sol lines 55-64).
- Ruled out: A real transaction replay: the family's replay calls another address, so it is not cited.
- Ruled out: A fault usable today: none looked for here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
