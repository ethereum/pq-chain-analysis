---
id: stringifydoor-f4794aeb-rotate-signer-before-migrating
format: 2
title: Stringify(door) presale keys must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a key moves to real code; the owner can then replace it with setPrivateKeys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4794aeb9d243c024cf59b85b30ed94f5014168a'
  name: StringifyDoor
  code: verified
  code_url: https://etherscan.io/address/0xf4794aeb9d243c024cf59b85b30ed94f5014168a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x048fd2bc0621c3d60ae5d279aadd52ed1a7f41fb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 41
impact: liveness
action: Replace a presale key with setPrivateKeys before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf4794aeb9d243c024cf59b85b30ed94f5014168a'
  file: contracts/StringifyDoor.sol
  line: 240
  has: toEthSignedMessageHash().recover(signature)
  says: the presale signature is recovered with plain ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xf4794aeb9d243c024cf59b85b30ed94f5014168a'
  file: contracts/StringifyDoor.sol
  line: 241
  has: recoveredKey == privateKeys.earlyInsider || recoveredKey == privateKeys.regularInsider || recoveredKey ==
    privateKeys.lateInsider
  says: the recovered address must equal one of three stored keys
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf4794aeb9d243c024cf59b85b30ed94f5014168a'
  file: contracts/StringifyDoor.sol
  line: 259
  has: function setPrivateKeys(address[3] memory keys) public onlyOwner
  says: the owner can replace the keys
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xf4794aeb9d243c024cf59b85b30ed94f5014168a'
  fn: owner()(address)
  is: '0x048fD2BC0621C3d60ae5D279aAdD52ed1A7F41fB'
  says: the owner is a live account at the block
  for:
  - action
  - justification
  - what
- id: presaleoff
  call: '0xf4794aeb9d243c024cf59b85b30ed94f5014168a'
  fn: presaleMintIsActive()(bool)
  is: 'false'
  says: the presale is switched off at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f4794aeb, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-1 says three stored keys but all three slots hold one address (minor wording) (the card was
    edited after this answer)'
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; its wording point (three stored keys that are one address) is fixed: the card
    says a stored key. Re-checked with the node and accepted by a reviewer model.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint (StringifyDoor.sol 234-241) recovers via plain ECDSA and matches three stored keys; no ERC-1271 path; owner setPrivateKeys replaces them; presale off as stated."
  claims: "cd1f50148f6dd0975c43246b0c2df7c7b11613ade12ac07075f081815ed32095"
related: []
---

## What happens

Stringify(door) sells presale NFTs to wallets holding a signature from a stored key. A key that moves its account to real code stops counting; an EIP-7702 delegation keeps working. The presale is off at the block; the owner can replace the keys.

## Evidence

- [presaleMint](https://etherscan.io/address/0xf4794aeb9d243c024cf59b85b30ed94f5014168a#code) recovers the signer with ECDSA and compares it with the three stored keys.

## Reviewer notes

### Mechanism

presaleMint (StringifyDoor.sol 234-241) recovers the signer of a hash of msg.sender with OpenZeppelin ECDSA.recover (plain ecrecover, no ERC-1271 path) and requires it to equal one of the three stored keys. setPrivateKeys (onlyOwner) replaces them. Presale and public mint flags are false at the block; supply 7500 of 10000.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: the source only calls ECDSA.recover.
- Ruled out: a presale mint in the last 90 days: the dossier's latest calls are other selectors and the presale flag is off.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
