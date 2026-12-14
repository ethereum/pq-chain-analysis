---
id: dopeheadsnft-1df37d1a-rotate-signer-before-migrating
format: 2
title: Whitelist mint signer keys must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Both whitelist signer keys are replaceable by the owner, so they can be rotated before their accounts
  take real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1df37d1aacbcd2e81fde0428cced7eb3ec9bbd7b'
  name: DopeHeadsNFT
  code: verified
  code_url: https://etherscan.io/address/0x1df37d1aacbcd2e81fde0428cced7eb3ec9bbd7b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1cb50c63fa3285d75a0de581741a08e263af4356'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace each whitelist signer key with setSigners before that key's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x1df37d1aacbcd2e81fde0428cced7eb3ec9bbd7b'
  file: DopeHeadsNFT.sol
  line: 1698
  has: contract DopeHeadsNFT is
  says: the contract is named DopeHeadsNFT
  for:
  - name
- id: recover
  source: '0x1df37d1aacbcd2e81fde0428cced7eb3ec9bbd7b'
  file: DopeHeadsNFT.sol
  line: 1682
  has: return hash.recover(signature);
  says: the signature is recovered with ECDSA
  for:
  - what
- id: cmp1
  source: '0x1df37d1aacbcd2e81fde0428cced7eb3ec9bbd7b'
  file: DopeHeadsNFT.sol
  line: 1687
  has: require(getRecoverAddress(signature) == signer1,
  says: the recovered address must equal the first stored signer
  for:
  - evidence-1
  - what
- id: cmp2
  source: '0x1df37d1aacbcd2e81fde0428cced7eb3ec9bbd7b'
  file: DopeHeadsNFT.sol
  line: 1693
  has: require(getRecoverAddress(signature) == signer2,
  says: the recovered address must equal the second stored signer
  for:
  - evidence-1
  - what
- id: mint1
  source: '0x1df37d1aacbcd2e81fde0428cced7eb3ec9bbd7b'
  file: DopeHeadsNFT.sol
  line: 1831
  has: onlyWhitelist1(sign)
  says: mintWL1 is gated by the first signer check
  for:
  - what
- id: mint2
  source: '0x1df37d1aacbcd2e81fde0428cced7eb3ec9bbd7b'
  file: DopeHeadsNFT.sol
  line: 1848
  has: onlyWhitelist2(sign)
  says: mintWL2 is gated by the second signer check
  for:
  - what
- id: setter
  source: '0x1df37d1aacbcd2e81fde0428cced7eb3ec9bbd7b'
  file: DopeHeadsNFT.sol
  line: 1668
  has: function setSigners(address _signer1, address _signer2) external onlyOwner {
  says: setSigners replaces both signers and is owner-only
  for:
  - action
  - evidence-1
  - justification
- id: ownerguard
  source: '0x1df37d1aacbcd2e81fde0428cced7eb3ec9bbd7b'
  file: DopeHeadsNFT.sol
  line: 439
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be owner()
  for:
  - action
  - justification
- id: owner
  call: '0x1df37d1aacbcd2e81fde0428cced7eb3ec9bbd7b'
  fn: owner()(address)
  args: []
  is: '0x1Cb50c63fA3285d75a0de581741A08E263Af4356'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x1cb50c63fa3285d75a0de581741a08e263af4356'
  is: empty
  says: the owner account has no code
  for:
  - action
- id: ownernonce
  nonce: '0x1cb50c63fa3285d75a0de581741a08e263af4356'
  min: 1
  says: the owner account has sent transactions
  for:
  - action
- id: s1
  storage: '0x1df37d1aacbcd2e81fde0428cced7eb3ec9bbd7b'
  slot: '0x9'
  is: '0x00000000000000000000000079fba1ed64c8c9f0ebdba014eb162448e90480ad'
  says: the first stored signer
  for:
  - what
- id: s2
  storage: '0x1df37d1aacbcd2e81fde0428cced7eb3ec9bbd7b'
  slot: '0xa'
  is: '0x000000000000000000000000176f184146a1cb7017ce33f9bbc5e62c104d7b96'
  says: the second stored signer
  for:
  - what
- id: s1code
  code: '0x79fba1ed64c8c9f0ebdba014eb162448e90480ad'
  is: empty
  says: the first signer account has no code
  for:
  - what
- id: s2code
  code: '0x176f184146a1cb7017ce33f9bbc5e62c104d7b96'
  is: empty
  says: the second signer account has no code
  for:
  - what
- id: s1nonce
  nonce: '0x79fba1ed64c8c9f0ebdba014eb162448e90480ad'
  is: 2
  says: the first signer account has sent 2 transactions
  for:
  - what
- id: s2nonce
  nonce: '0x176f184146a1cb7017ce33f9bbc5e62c104d7b96'
  is: 0
  says: the second signer account has sent none
  for:
  - what
- id: wlclosed
  call: '0x1df37d1aacbcd2e81fde0428cced7eb3ec9bbd7b'
  fn: saleWLOpen()(bool)
  args: []
  is: false
  says: the whitelist sale flag is false
  for:
  - what
- id: wlguard1
  source: '0x1df37d1aacbcd2e81fde0428cced7eb3ec9bbd7b'
  file: DopeHeadsNFT.sol
  line: 1834
  has: require(saleWLOpen, "Whitelist sale is not open");
  says: mintWL1 requires the flag to be true
  for:
  - what
- id: startwl
  source: '0x1df37d1aacbcd2e81fde0428cced7eb3ec9bbd7b'
  file: DopeHeadsNFT.sol
  line: 1757
  has: function startWLSale() external onlyOwner {
  says: the owner can set the flag
  for:
  - what
- id: wlguard2
  source: '0x1df37d1aacbcd2e81fde0428cced7eb3ec9bbd7b'
  file: DopeHeadsNFT.sol
  line: 1851
  has: require(saleWLOpen, "Whitelist sale is not open");
  says: mintWL2 requires the flag to be true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x1df37d1a, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: whitelist mints trust one of two stored signer keys that only the owner
    can replace (bare ecrecover, no ERC-1271 branch); both whitelist sales are closed at the block and the owner
    can reopen them; refuter agreed, no objections.'
- who: "reader-92"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cmp1/cmp2 (DopeHeadsNFT.sol:1687,1693) compare ecrecover to signer1/2; setSigners (1668) is onlyOwner; saleWLOpen false, startWLSale (1757) owner-only: dormant, stated."
  claims: "2b64b47ae345a2b8ef6afc63ebd08b4a87df2ee52e2590a44d2825e5a58d6947"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the two whitelist mints compare an ECDSA-recovered address with two stored signer keys (recover, cmp1, cmp2, mint1, mint2), both signer accounts hold no code with nonces 2 and 0, both sales are closed at the block and owner-reopenable, and setSigners lets the owner rotate the keys before either account takes real code. All checks re-ran ok at the block."
  claims: "2b64b47ae345a2b8ef6afc63ebd08b4a87df2ee52e2590a44d2825e5a58d6947"
related: []
---

## What happens

The two whitelist mints accept a signature only if it recovers to one of two stored keys. A signer key whose account takes real code stops being accepted. Both signer accounts hold no code; they have sent 2 and 0 transactions. Both whitelist sales are closed at the block; the owner can reopen them.

## Evidence

- [Whitelist](https://etherscan.io/address/0x1df37d1aacbcd2e81fde0428cced7eb3ec9bbd7b#code) compares the recovered address with a stored signer, and setSigners replaces both.

## Reviewer notes

### Mechanism

Checks recover, cmp1 and cmp2 show the ECDSA recovery compared with the stored keys read by s1 and s2, with no other branch. Check setter shows setSigners replacing both, guarded by ownerguard; owner shows who holds it. wlclosed, wlguard1, wlguard2 and startwl show the sale state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the check at cmp1 and cmp2 compares the recovered address directly, see recover.
- Ruled out: a path without the owner for replacing the keys: setter is the only writer shown.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
