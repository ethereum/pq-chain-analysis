---
id: loretests-895b09e0-rotate-signer-before-migrating
format: 2
title: Loretests presale signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can replace the signer with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x895b09e06617799a93722e10af10ed2ec04050b1'
  name: Loretests
  code: verified
  code_url: https://etherscan.io/address/0x895b09e06617799a93722e10af10ed2ec04050b1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x86f39145135f282afd9444ee2f82f6eb6079d0d5'
value:
  usd: 6
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the presale signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x895b09e06617799a93722e10af10ed2ec04050b1'
  file: contracts/Loretests.sol
  line: 592
  has: address signer_ = hash.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x895b09e06617799a93722e10af10ed2ec04050b1'
  file: contracts/Loretests.sol
  line: 593
  has: return signer_ == signer;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mint1
  source: '0x895b09e06617799a93722e10af10ed2ec04050b1'
  file: contracts/Loretests.sol
  line: 229
  has: require(_isValidSignature(msg.sender, _signature) == true, "Not whitelisted");
  says: presale minting needs the signer's signature
  for:
  - what
- id: presale
  source: '0x895b09e06617799a93722e10af10ed2ec04050b1'
  file: contracts/Loretests.sol
  line: 228
  has: require(presaleActive == true, "Presale has not started yet");
  says: presale minting runs only while the presale is active
  for:
  - what
- id: setsigner
  source: '0x895b09e06617799a93722e10af10ed2ec04050b1'
  file: contracts/Loretests.sol
  lines:
  - 434
  - 437
  has: function setSigner(address signer_) public onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x895b09e06617799a93722e10af10ed2ec04050b1'
  file: contracts/Loretests.sol
  line: 439
  has: function withdraw(address receiver_) public payable onlyOwner {
  says: only the owner can take out the ETH the contract holds
  for:
  - whose
- id: signer
  call: '0x895b09e06617799a93722e10af10ed2ec04050b1'
  fn: getSigner()(address)
  is: '0x86f39145135f282afd9444ee2f82f6eb6079d0d5'
  says: the stored signer
  for:
  - action
  - evidence-2
- id: owner
  call: '0x895b09e06617799a93722e10af10ed2ec04050b1'
  fn: owner()(address)
  is: '0x86f39145135f282afd9444ee2f82f6eb6079d0d5'
  says: the owner is the same address as the signer
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x86f39145135f282afd9444ee2f82f6eb6079d0d5'
  is: empty
  says: the signer and owner account has no code
  for:
  - evidence-2
- id: presaleoff
  call: '0x895b09e06617799a93722e10af10ed2ec04050b1'
  fn: presaleActive()(bool)
  is: false
  says: the presale is off
  for:
  - what
- id: publicon
  call: '0x895b09e06617799a93722e10af10ed2ec04050b1'
  fn: publicSaleActive()(bool)
  is: true
  says: the public sale is open
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-895b09e0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-17: Loretests'' presale needs the stored signer, which the live owner
    can replace with setSigner. Author and refuter agree; verify_card accepted.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint1 requires _isValidSignature (Loretests.sol:229), which compares the ECDSA-recovered address with the stored signer (592-593); setSigner (434-437) lets the owner replace it; node reads match"
  claims: "0bf045cc894a0bc20d994069a66352867c6c94367816fe6dadff0d7d08fba820"
related: []
---

## What happens

Loretests mints presale NFTs only with an ECDSA signature from a stored signer, which the owner can replace. If the signer's account takes real code, presale minting stops. At the block the presale is off and the public sale is open.

## Evidence

- [_isValidSignature](https://etherscan.io/address/0x895b09e06617799a93722e10af10ed2ec04050b1#code) recovers the signature with ECDSA and compares it with the stored signer.
- The [signer](https://etherscan.io/address/0x895b09e06617799a93722e10af10ed2ec04050b1#readContract) is the owner's account, which has no code; setSigner lets the owner replace it.

## Reviewer notes

### Mechanism

mint1 (lines 227-236) requires presaleActive (line 228) and _isValidSignature(msg.sender, signature) (line 229), which hashes "whitelist" with the caller, wraps it as an eth-signed message, recovers it with OpenZeppelin ECDSA (line 592) and compares it with the stored signer (line 593). setSigner (lines 434-437, onlyOwner) replaces the signer. At the block the signer and the owner are both 0x86f39145135f282afd9444ee2f82f6eb6079d0d5, an account with no code; presaleActive is false, publicSaleActive true, 34 of 50 minted. The owner can turn the presale back on with setPresaleStatus.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _isValidSignature only compares the recovered address (lines 590-594).
- Ruled out: a closed path: the presale is off, but the live owner can reopen it with setPresaleStatus, and supply remains (34 of 50).
- Ruled out: a signer nobody can replace: the owner is an account with no code at the block, and setSigner is owner-only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
