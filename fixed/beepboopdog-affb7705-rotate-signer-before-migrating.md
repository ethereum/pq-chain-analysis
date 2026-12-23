---
id: beepboopdog-affb7705-rotate-signer-before-migrating
format: 2
title: Breeding signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breeding works until the signer moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaffb7705552705eda9e31b53c83faa69c0b0ffe2'
  name: BeepBoopDog
  code: verified
  code_url: https://etherscan.io/address/0x3afac4bbb665ad228ea95a7fa0773289c803ed0e#code
  proxy_of: '0x3afac4bbb665ad228ea95a7fa0773289c803ed0e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x88517740b86f3ebf4c7a9ac5808b4986b289f9ad'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: open
  source: '0x3afac4bbb665ad228ea95a7fa0773289c803ed0e'
  file: src/BeepBoopDog/BeepBoopDog.sol
  line: 89
  has: require(claimingOpen, "Breeding Not Open");
  says: breed requires breeding to be open
  for:
  - what
- id: isopen
  call: '0xaffb7705552705eda9e31b53c83faa69c0b0ffe2'
  fn: claimingOpen()(bool)
  is: 'true'
  says: breeding is open at the block
  for:
  - what
- id: recover
  source: '0x3afac4bbb665ad228ea95a7fa0773289c803ed0e'
  file: src/BeepBoopDog/BeepBoopDog.sol
  line: 91
  has: recover(signature);
  says: the signature is recovered
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x3afac4bbb665ad228ea95a7fa0773289c803ed0e'
  file: src/BeepBoopDog/BeepBoopDog.sol
  line: 92
  has: require(_signer == signer, "Invalid Parameters");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3afac4bbb665ad228ea95a7fa0773289c803ed0e'
  file: src/BeepBoopDog/BeepBoopDog.sol
  lines:
  - 111
  - 113
  has: function setSigner(address signer) public onlyOwner {
  says: setSigner replaces the signer and is owner-only
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xaffb7705552705eda9e31b53c83faa69c0b0ffe2'
  fn: owner()(address)
  is: '0x88517740B86F3eBF4C7a9aC5808B4986b289f9AD'
  says: the owner at the block
  for:
  - action
  - justification
  - what
  - whose
- id: signerslot
  storage: '0xaffb7705552705eda9e31b53c83faa69c0b0ffe2'
  slot: '0x12e'
  is: '0x0000000000000000000000009b3a24c4ef7aed90460fe007faa77b971d8a13a701'
  says: the stored signer is 0x9b3a24c4ef7aed90460fe007faa77b971d8a13a7 (slot also holds the open flag)
  for:
  - whose
- id: signercode
  code: '0x9b3a24c4ef7aed90460fe007faa77b971d8a13a7'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signernonce
  nonce: '0x9b3a24c4ef7aed90460fe007faa77b971d8a13a7'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-affb7705, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Breeding needs a signature recovering to the stored signer (no code, nonce 0); owner-only setSigner
    replaces it; breeding is open (live). The NFT-ownership and ERC-20 transferFrom conditions of breed were not
    reviewed. PQ-17, INFORMATIONAL (was LOW). No reader corrections; refuter agreed, no objections.'
- who: "reader-64"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: breed (BeepBoopDog.sol:89-92) needs claimingOpen (true at block) and a recovered signer equal to _signer (slot read, no code, nonce 0); setSigner is onlyOwner."
  claims: "2203b03cdbe8a01e3f7342308c8d5a8198526e3b172f4622a40ba4d55cbd86cf"
related: []
---

## What happens

Breeding is open and needs a signature that recovers to the stored signer. The signer account has no code and has sent no transaction. If it moves to real code, breeding stops accepting its signatures; the owner can replace the signer.

## Evidence

- [breed](https://etherscan.io/address/0x3afac4bbb665ad228ea95a7fa0773289c803ed0e#code) recovers the signature and requires the result to equal the stored signer.

## Reviewer notes

### Mechanism

recover and cmp: the signature is recovered and compared with the stored signer. setter and owner: only the owner replaces it. signerslot: the stored signer is the address read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: cmp: the recovered address is compared directly with the stored signer.
- Ruled out: signernonce: the signer account has sent no transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
