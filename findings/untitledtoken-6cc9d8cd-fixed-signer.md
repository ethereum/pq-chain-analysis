---
id: untitledtoken-6cc9d8cd-fixed-signer
format: 2
title: Untitled Token presale stops if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6cc9d8cd5faab62a3249efab3e2f2d7c3147da24'
  name: UntitledToken
  code: verified
  code_url: https://etherscan.io/address/0x6cc9d8cd5faab62a3249efab3e2f2d7c3147da24#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0000000009f17de301aa93489f80d6163ded5036'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: "Keep the presale off and use the public mint once the presale key's account takes real code."
evidence_level: source
checks:
- id: const
  source: '0x6cc9d8cd5faab62a3249efab3e2f2d7c3147da24'
  file: UntitledToken.sol
  lines:
  - 864
  - 865
  has: '0xb997ADc54278348FDD86A5543c0250774F55c729'
  says: the signer is a constant in the code
  for:
  - evidence-1
  - justification
  - what
  - action
- id: verify
  source: '0x6cc9d8cd5faab62a3249efab3e2f2d7c3147da24'
  file: UntitledToken.sol
  line: 872
  has: return recover(signature, getSignedMessageHash(h)) == VERIFY_ADDRESS;
  says: the recovered address must equal the constant
  for:
  - evidence-1
  - justification
  - what
- id: presale
  source: '0x6cc9d8cd5faab62a3249efab3e2f2d7c3147da24'
  file: UntitledToken.sol
  line: 860
  has: require(verify(abi.encodePacked(msg.sender), signature));
  says: presale mint requires the signature
  for:
  - evidence-1
  - justification
  - what
- id: setpremint
  source: '0x6cc9d8cd5faab62a3249efab3e2f2d7c3147da24'
  file: UntitledToken.sol
  lines:
  - 725
  - 726
  has: function setPremintEnabled(bool enabled) public onlyOwner {
  says: the owner switches the presale on or off
  for:
  - action
  - what
  - action
- id: premint-off
  call: '0x6cc9d8cd5faab62a3249efab3e2f2d7c3147da24'
  fn: premintEnabled()(bool)
  is: 'false'
  says: the presale is off at the block
  for:
  - what
- id: mint-on
  call: '0x6cc9d8cd5faab62a3249efab3e2f2d7c3147da24'
  fn: mintEnabled()(bool)
  is: 'true'
  says: the public mint is open at the block
  for:
  - action
  - what
  - action
- id: owner
  call: '0x6cc9d8cd5faab62a3249efab3e2f2d7c3147da24'
  fn: owner()(address)
  is: '0x0000000009f17de301aa93489f80d6163ded5036'
  says: the owner
  for:
  - what
- id: owner-code
  code: '0x0000000009f17de301aa93489f80d6163ded5036'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-nonce
  nonce: '0x0000000009f17de301aa93489f80d6163ded5036'
  is: 20
  says: the owner has sent transactions
  for:
  - what
- id: signer-code
  code: '0xb997adc54278348fdd86a5543c0250774f55c729'
  is: empty
  says: the signer has no code today
  for:
  - what
- id: "who-sends"
  source: "0x6cc9d8cd5faab62a3249efab3e2f2d7c3147da24"
  file: "UntitledToken.sol"
  line: 848
  has: "_safeMint(msg.sender, totalSupply());"
  says: "presaleMintMany acts for its sender: presale buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-6cc9d8cd, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UntitledToken (verified): the presale mint trusts VERIFY_ADDRESS, a constant with no setter (plain,
    nonce 0); the public mint needs no signature at the same price. Presale is off (premintEnabled false) and the
    live owner can turn it back on. Re-rated from MEDIUM to INFORMATIONAL PQ-17. The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: VERIFY_ADDRESS is a constant (UntitledToken.sol:864) that presaleMint/presaleMintMany check via verify (:872); nothing sets it; node confirms premint off, owner EOA"
  claims: "8766cc02e48dc1ff155469a4081ac7fb631958728120491d7305fd01d6fa2f4f"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness; the action rests on the checks that show the signer fixed in code"
  claims: "006d55227d6b800082bf354898152f2e3dd9f20b1815e4f5ae668821c486afa4"
related: []
---

## What happens

Untitled Token's presale mint accepts a buyer only with a signature of a key fixed in the code; no function can replace it. If that account takes real code, presale minting stops. Presale buyers cannot make it vouch. The presale is off; the owner can turn it back on, and the public mint is open.

## Evidence

- [presaleMint](https://sourcify.dev/#/lookup/0x6cc9d8cd5faab62a3249efab3e2f2d7c3147da24) recovers the buyer's signature and compares it with the constant VERIFY_ADDRESS.

## Reviewer notes

### Mechanism

presaleMint and presaleMintMany (lines 838-862) require verify(abi.encodePacked(msg.sender), signature). verify (line 872) recovers the signature over the personal-sign hash with ecrecover (line 882, all gas forwarded) and compares it with VERIFY_ADDRESS, a constant (lines 864-865). No function writes it. Both functions are gated by onPremint (premintEnabled), which is false at the block; setPremintEnabled (onlyOwner) can turn it on, and the owner is an account without code that has sent 20 transactions. The public mint (mintEnabled true) needs no signature, at the same price. Amended text: presale buyers need the key's signature and lose the presale mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: verify has none (lines 867-873).
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover (line 882).
- Ruled out: a closed path: presale is off, but the owner (no code, nonce 20) can call setPremintEnabled.
- Ruled out: the signer already having code: VERIFY_ADDRESS has no code and nonce 0 at the block.
- Ruled out: a direct call by the key holder: the signature allowlists each buyer; the key holder cannot mint for them, though buyers can use the public mint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the action was empty; filled (#6011).
