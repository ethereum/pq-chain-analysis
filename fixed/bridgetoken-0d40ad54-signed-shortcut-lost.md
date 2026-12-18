---
id: bridgetoken-0d40ad54-signed-shortcut-lost
format: 2
title: Owner's signed mint stops if the owner account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The owner's signed mint stops for an owner account with real code; its direct mint call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d40ad54edc0a3632a1996e5f8fd10b91f298a27'
  name: BridgeToken
  code: verified
  code_url: https://etherscan.io/address/0x0d40ad54edc0a3632a1996e5f8fd10b91f298a27#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdd81467f9fedc66a05641d75b3039950b7217f2a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call mint directly instead of signing once the owner account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x0d40ad54edc0a3632a1996e5f8fd10b91f298a27'
  file: contracts/BridgeToken.sol
  lines:
  - 35
  - 52
  has: address signer = ECDSA.recover(hash, signature);
  says: mintTokens recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x0d40ad54edc0a3632a1996e5f8fd10b91f298a27'
  file: contracts/BridgeToken.sol
  line: 49
  has: 'require(signer == owner(), "BridgeToken: invalid signature");'
  says: the recovered signer must equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x0d40ad54edc0a3632a1996e5f8fd10b91f298a27'
  file: contracts/BridgeToken.sol
  line: 31
  has: function mint(address to, uint256 amount) public onlyOwner {
  says: the owner can mint by a direct call
  for:
  - action
  - justification
  - what
- id: setter
  source: '0x0d40ad54edc0a3632a1996e5f8fd10b91f298a27'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 84
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can transfer ownership
  for:
  - notes
- id: owner
  call: '0x0d40ad54edc0a3632a1996e5f8fd10b91f298a27'
  fn: owner()(address)
  is: '0xdd81467f9fedc66a05641d75b3039950b7217f2a'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0xdd81467f9fedc66a05641d75b3039950b7217f2a'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: ownernonce
  nonce: '0xdd81467f9fedc66a05641d75b3039950b7217f2a'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: mintbody
  source: '0x0d40ad54edc0a3632a1996e5f8fd10b91f298a27'
  file: contracts/BridgeToken.sol
  lines:
  - 31
  - 33
  has: _mint(to, amount);
  says: the direct mint calls the same mint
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
- who: r2-0x0d40ad54, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PQ-19 INFORMATIONAL, moved to signed-shortcut-lost: the owner''s signed mintTokens has a direct
    twin, the owner-only mint, that does the same mint; the first reviewer rejected the PQ-17 version for that reason
    and the author redid the card; the refuter agreed with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintTokens requires ECDSA signer == owner() (BridgeToken.sol:49); owner-only mint (line 31) does the same _mint; owner is an EOA at the block; no pause or end flag guards mintTokens."
  claims: "872a57ef9abdae862f15c24893142e32525e18a16949017a80b14097739176fb"
related: []
---

## What happens

A signature that recovers to the current owner lets anyone mint to an address. An owner account with real code no longer matches; the owner's direct mint call does the same mint.

## Evidence

- [mintTokens](https://etherscan.io/address/0x0d40ad54edc0a3632a1996e5f8fd10b91f298a27#code) recovers the signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

recover and compare: mintTokens recovers with ECDSA and requires the signer to equal owner(). direct and mintbody: mint is owner-only and mints the same way. owner, ownercode, ownernonce read the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: setter shows the owner can also transfer ownership; the direct mint call avoids needing a new key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
