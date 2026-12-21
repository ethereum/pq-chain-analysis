---
id: pixelatarz-3c3e12d9-rotate-signer-before-migrating
format: 2
title: Pixelatarz presale signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: The presale signer is one stored key that the owner can replace; it matters only if that account
  takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c3e12d9bf7b3d5efe87a5827f2b15a403a89398'
  name: Pixelatarz
  code: verified
  code_url: https://etherscan.io/address/0x3c3e12d9bf7b3d5efe87a5827f2b15a403a89398#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc97506b527ab1aa7a718ea15cd6a5e7af6a7704b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with setSignerAddress before the signer's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x3c3e12d9bf7b3d5efe87a5827f2b15a403a89398'
  file: contracts/Pixelatarz.sol
  line: 8
  has: contract Pixelatarz is ERC721A, Ownable {
  says: the contract is named Pixelatarz
  for:
  - name
  - what
- id: recover
  source: '0x3c3e12d9bf7b3d5efe87a5827f2b15a403a89398'
  file: contracts/Pixelatarz.sol
  lines:
  - 70
  - 73
  has: address recoveredAddress = ethSignedMessageHash.recover(signature);
  says: the signature is recovered with ECDSA and compared with signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: presale
  source: '0x3c3e12d9bf7b3d5efe87a5827f2b15a403a89398'
  file: contracts/Pixelatarz.sol
  lines:
  - 37
  - 45
  has: require(saleState == 1 || saleState == 2, "Presale not open");
  says: the presale mint requires sale state 1 or 2 and a valid signature
  for:
  - what
- id: public
  source: '0x3c3e12d9bf7b3d5efe87a5827f2b15a403a89398'
  file: contracts/Pixelatarz.sol
  lines:
  - 49
  - 52
  has: require(saleState == 3, "Public mint not open");
  says: the public mint does not check a signature
  for:
  - notes
- id: setstate
  source: '0x3c3e12d9bf7b3d5efe87a5827f2b15a403a89398'
  file: contracts/Pixelatarz.sol
  lines:
  - 111
  - 114
  has: function setSaleState(uint256 newState) public onlyOwner {
  says: the owner sets the sale state between 0 and 3
  for:
  - what
- id: setter
  source: '0x3c3e12d9bf7b3d5efe87a5827f2b15a403a89398'
  file: contracts/Pixelatarz.sol
  lines:
  - 129
  - 131
  has: function setSignerAddress(address newAddress) public onlyOwner {
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x3c3e12d9bf7b3d5efe87a5827f2b15a403a89398'
  fn: signerAddress()(address)
  is: '0xf918050847d067a323ef1b0d84825c9c779bef51'
  says: the stored signer at the block
  for:
  - what
- id: state
  call: '0x3c3e12d9bf7b3d5efe87a5827f2b15a403a89398'
  fn: saleState()(uint256)
  is: 3
  says: the sale state is 3 at the block
  for:
  - what
- id: owner
  call: '0x3c3e12d9bf7b3d5efe87a5827f2b15a403a89398'
  fn: owner()(address)
  is: '0xc97506b527ab1aa7a718ea15cd6a5e7af6a7704b'
  says: the owner who can call the setters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-eoa
  code: '0xf918050847d067a323ef1b0d84825c9c779bef51'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0xf918050847d067a323ef1b0d84825c9c779bef51'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x3c3e12d9, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a stored signer checked by bare ecrecover (no ERC-1271 branch) that its
    owner can replace; the signer''s account state and the live/dormant/closed state are stated from checks; refuter
    agreed, no objections.'
- who: "reader-92"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint (Pixelatarz.sol:37-45) needs state 1 or 2; saleState is 3; setSaleState (111-114) reopens it; isValidSignature (65-74) is bare ecrecover; setSignerAddress replaces signer."
  claims: "fd923dbae3c1d2131e7bac7186c22f55bb735068d294a26980715f34a082302a"
related: []
---

## What happens

The presale mint accepts a signature only if ECDSA recovers the stored signer. The sale state is 3, so the presale is closed; the owner can reopen it. A signer account that took real code would stop counting. This one has no code and has sent nothing.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x3c3e12d9bf7b3d5efe87a5827f2b15a403a89398#code) recovers the signer with ECDSA and compares it with the stored address.
- [setSignerAddress](https://etherscan.io/address/0x3c3e12d9bf7b3d5efe87a5827f2b15a403a89398#code) lets the owner replace the stored signer.

## Reviewer notes

### Mechanism

recover shows the ECDSA recovery compared with the stored signer; presale shows the sale-state guard and signature requirement; setter shows the owner-only replacement; owner shows who that is.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: the recover check shows ECDSA only, with no other branch in that function.
- Ruled out: The public mint path does not reach the signature check (public).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
