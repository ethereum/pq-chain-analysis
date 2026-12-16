---
id: twlmysterybox-00a217c9-rotate-signer-before-migrating
format: 2
title: Claim signatures stop if the trusted signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00a217c92a1c2b9f7297674ba488660ecb2eb049'
  name: TWLMysteryBox
  code: verified
  code_url: https://etherscan.io/address/0x00a217c92a1c2b9f7297674ba488660ecb2eb049#code
  copies: 1
  upgradeable: 'no'
  admin: '0x96d2a62eaf91421e6a14436d61d1ce125fd6d807'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the trusted signer with setTrustedSigner before its account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x00a217c92a1c2b9f7297674ba488660ecb2eb049'
  file: src/TWLMysteryBox.sol
  line: 167
  has: return signedHash.recover(signature) == trustedSigner;
  says: the recovered address is compared with the stored signer, with no other branch
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0x00a217c92a1c2b9f7297674ba488660ecb2eb049'
  file: src/TWLMysteryBox.sol
  line: 61
  has: require(isValidSignature(msg.sender, userNonce, tier, signature), "Invalid signature");
  says: claimMysteryBox requires the signature check
  for:
  - what
- id: setter
  source: '0x00a217c92a1c2b9f7297674ba488660ecb2eb049'
  file: src/TWLMysteryBox.sol
  line: 93
  has: function setTrustedSigner(address _trustedSigner) public onlyOwner {
  says: setTrustedSigner is owner-only
  for:
  - action
  - justification
- id: owner
  call: '0x00a217c92a1c2b9f7297674ba488660ecb2eb049'
  fn: owner()(address)
  args: []
  is: '0x96D2a62EAF91421E6A14436d61D1CE125fD6D807'
  says: the owner at the block
  for:
  - action
  - justification
- id: signer
  call: '0x00a217c92a1c2b9f7297674ba488660ecb2eb049'
  fn: trustedSigner()(address)
  args: []
  is: '0xCD13b939b7eF50aE90d8f105820B29D446EE7d4D'
  says: the stored trusted signer
  for:
  - what
- id: nocode
  code: '0xcd13b939b7ef50ae90d8f105820b29d446ee7d4d'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: nonce0
  nonce: '0xcd13b939b7ef50ae90d8f105820b29d446ee7d4d'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: pausedsrc
  source: '0x00a217c92a1c2b9f7297674ba488660ecb2eb049'
  file: src/TWLMysteryBox.sol
  line: 55
  has: require(!paused, "Contract is paused");
  says: claimMysteryBox reverts while paused is true
  for:
  - what
- id: paused
  call: '0x00a217c92a1c2b9f7297674ba488660ecb2eb049'
  fn: paused()(bool)
  args: []
  is: false
  says: the pause flag at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-00a217c9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: claimMysteryBox accepts a signature only when it recovers to the stored
    trusted signer, which only the owner can replace; the refuter agreed with no objections before the reviewer
    asked for a read of the pause flag, which the author then added (a source check and a paused() read) and which
    changes no claim the refuter checked; so no new refuter was run.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (src/TWLMysteryBox.sol:167) compares ECDSA recover with trustedSigner; claimMysteryBox (61) requires it; only guard is paused (55), read false; setTrustedSigner onlyOwner (93)."
  claims: "d24145132b37c77a5833f8c31746269969d9276a8b2a03358a7c4a107cdd8411"
related: []
---

## What happens

A claim mints only when the signature recovers, by ECDSA alone, to the stored trusted signer. That signer's account has no code and has sent no transaction at the block. If it takes real code, its signatures stop being accepted. At the block the claim function's pause flag reads false.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x00a217c92a1c2b9f7297674ba488660ecb2eb049#code) compares the ECDSA-recovered address with trustedSigner.

## Reviewer notes

### Mechanism

ecdsa: isValidSignature recovers the signer by ECDSA and compares it with trustedSigner. claim: claimMysteryBox requires that check. setter: setTrustedSigner is onlyOwner. owner: the owner read at the block. signer, nocode, nonce0: the signer read, its code and its nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: isValidSignature (ecdsa) has none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
