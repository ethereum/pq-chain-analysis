---
id: printlanesource-1e6af43d-rotate-signer-before-migrating
format: 2
title: Pyth price source rejects prints if Pyth's key takes code unreplaced
status: confirmed
severity: INFORMATIONAL
justification: 'If Pyth''s key takes real code, its prints fail; only a message Wormhole''s guardians sign lists another key.'
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x1e6af43d1f3ad8a38a9efc06021f48058df60616"
  name: "PrintLaneSource"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1e6af43d1f3ad8a38a9efc06021f48058df60616#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: 'Have Pyth list a replacement signing key in its verifier before its current key takes real code.'
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: ecrecover
  source: '0x1e6af43d1f3ad8a38a9efc06021f48058df60616'
  file: src/propamm/libraries/PythProCheck.sol
  line: 144
  has: pop(staticcall(gas(), 1, m, 0x80, 0, 0x20))
  says: a print's signer is recovered by the ecrecover precompile only
  for: [evidence-1, what]
- id: rule
  source: '0x1e6af43d1f3ad8a38a9efc06021f48058df60616'
  file: src/propamm/PrintLaneSource.sol
  line: 107
  has: bool pinOnly = !verify && s == PIN && block.timestamp <= PIN_UNTIL && l & OFF == 0;
  says: a print is kept on the pin alone only when the recovered signer equals the pinned key
  for: [evidence-1, what]
- id: isvalid
  source: '0x1e6af43d1f3ad8a38a9efc06021f48058df60616'
  file: src/propamm/libraries/PythProCheck.sol
  line: 181
  has: mstore(0, shl(224, 0xd5f50582)) // isValidSigner(address)
  says: the verifier is asked isValidSigner for a signer that is not the pin
  for: [what, action]
- id: post
  source: '0x1e6af43d1f3ad8a38a9efc06021f48058df60616'
  file: src/propamm/PrintLaneSource.sol
  line: 108
  has: if (!pinOnly && !PythProCheck.signerOk(s, address(0), VERIFIER)) revert BadPullSigner();
  says: any other print is kept only when Pyth's verifier accepts its recovered signer
  for: [evidence-1, what, justification]
- id: pinimmut
  source: '0x1e6af43d1f3ad8a38a9efc06021f48058df60616'
  file: src/propamm/PythProBase.sol
  line: 32
  has: address internal immutable PIN;
  says: the pinned key is fixed at deployment
  for: [what]
- id: config
  call: '0x1e6af43d1f3ad8a38a9efc06021f48058df60616'
  fn: config()(address,address,address,uint256,uint256)
  is: ['0x000000000035d750d1f69a9849e8a976f25c01ef', '0xacea761c27a909d4d3895128ebe6370fde2df481', '0x26fb61a864c758ae9fba027a96010480658385b9', '2077357410', '3000']
  says: the front, Pyth's verifier, the pinned key and the pin's end (2035)
  for: [action, what]
- id: pin-listed
  call: '0xacea761c27a909d4d3895128ebe6370fde2df481'
  fn: isValidSigner(address)(bool)
  args: ['0x26fb61a864c758ae9fba027a96010480658385b9']
  is: 'true'
  says: Pyth's verifier lists the pinned key at the block
  for: [action]
- id: pin-eoa
  code: '0x26fb61a864c758ae9fba027a96010480658385b9'
  is: empty
  says: the pinned key has no code at the block
  for: [what]
- id: who-sends
  source: '0x1e6af43d1f3ad8a38a9efc06021f48058df60616'
  file: 'src/propamm/PrintLaneSource.sol'
  line: 103
  has: 'function post(bytes calldata u, bool verify) external {'
  says: 'post has no caller check: anyone can bring a signed print'
  for:
  - what
  - justification
  - notes
- id: verifier-owner
  call: '0xacea761c27a909d4d3895128ebe6370fde2df481'
  fn: 'owner()(address)'
  is: '0xccd7e24e71ba746cbc758c39cbab11f4e0dfc46f'
  says: 'Pyth''s verifier is owned by Pyth''s executor contract'
  for:
  - what
  - justification
  - notes
- id: add-key
  source: '0xa089a10d05ce37f4b99dc4f1824ba253434a779e'
  file: 'src/PythLazer.sol'
  lines: [58, 61]
  has: 'external onlyOwner {'
  says: 'only the verifier''s owner adds or removes a key'
  for:
  - what
  - justification
  - notes
- id: executor-ran
  tx: '0x960a2d4c8764a5e691234bf07c80cb22f6a9b88044a0319d189f0e1acfed90c6'
  to: '0xccd7e24e71ba746cbc758c39cbab11f4e0dfc46f'
  ok: true
  says: 'the executor carried out a message for the verifier in this transaction'
  for:
  - notes
- id: guardians
  call: '0xccd7e24e71ba746cbc758c39cbab11f4e0dfc46f'
  data: '0x09c5eabe0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040701000000070d0036bf66e75499b74fd07b395f9497a04f65b2c1365cb86b8877f82c7c3408e53a5cbb085256a1e55903e1c0e5d8c7705e9d11ce2be0e7a62fd5c8dab0305e46cf0102a271773f92f2ab2a7eb63d9a4ed4b41b735b4f9b1e1e1d34adaa4f075aadbc1514ba42f89b4526afc83dd145b89a8298fb0d9e1a8ff9cd53c7c82e83a177b53e0004eb9ba6dabcbdd954498ca946f2ac1bcd67730951edb51e0e723d32ef8db790fb291534689f244c56f5ac76712f1ec3fc4fc91c8539df54a1811f98fe1f32e3300006c4b9e1cd1e4ffd3e9a22a2967d30afc345237e53d5ad890f1ad66fd6564002f8063a4810d86655e223f8b0cf0587604253da6a38dcd550c65cebed541ee369900007048c81e87231f2ba4f9d0381b5837382332c61e3a4bddfd92d109ab31f55fa786f73fa87e849832d3d077eb98aa0b0831b0fbf0089d8eed6763ed0c9be5878d70008f51ba8417b62178e07ffb322a6f8697ef263ebebb1374e886f744cbc818783824b7497db18f1962c4dc0c10f97c770358b18750c78851812b8411677828a417e00093ba95caee1c52acbc55b89f837975235b85617ed658aeb7396d54cc027e177cb1bf5072f67846ff13934e066a6ede00820f63210852ac8dce53b8c78736ada94000a7d645b78244d16d8bd54473c375895fb882365f724ff05792ee168fff74c2e8e02f50d7a8326bb2fd1f5d7692bfa06f12261be7752ad3e8307ce8229483d294f000c0e4ad738365d82e9a396e1bc74db194669d3058890723d325a7821e77260a1e52b1e46e5e840f9e8823fd3a74119aa386c25bb5153cd370b492fcc118c57fc7e000d4b62f48accdcf16ac34f471832d1ed75477c5b9780682e50c27efbdcb5ca3b9163c2b8f040f3060ae202bd8ce85d073b54b8e7158da0d964f3d02e4931188764000e0a995b4e83e70caf23ee2c8dc60d88b0f18ec5ce9bd26bbecb66deba3e7c64945978f852dc807e2094182abca372cda1b1a06b8bdd757d931853938e14630d0d000fef5d6f59495ca117da1234030a0fc48b55f4368c9fbfd442c96e3be40533520c5f5733d4460685a7ba51847a0362d23a3c62d82f855fda8da74ab688be90a39c0012346d908355d8ada9844cbb3c6816db775ffe794a21a7716d0fd93dc0c6c58e7c2a511babac7ee3562b3b082aa390932a9a8f9bb9ce4f1eb9286e1fd37b5fef4e006ae4a2e90000000000015635979a221c34931e32620b9293a463065555ea71fe97cd6237ade875b12e9e0000000000000435015054474d02000002ccd7e24e71ba746cbc758c39cbab11f4e0dfc46facea761c27a909d4d3895128ebe6370fde2df4810000000000000000000000000000000000000000000000000000000000000000aae9d5f2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x78357316239040e19fc823372cc179ca75e64b81'
  at: 26306171
  reverts_with: '0x2acbe915'
  says: 'the same message with one digit of a guardian signature changed is refused as an invalid Wormhole message'
  for:
  - what
  - justification
  - notes
sources:
- who: "fradamt-agent:01a25d0c-d6be (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a261d8-9b70-76ac-90b2-450179723d5d, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: post keeps a print when the recovered signer equals PIN (PrintLaneSource.sol:107), else only when Pyth's verifier lists it (108); the pin is immutable"
  claims: "55707c5b5343fd54dcfb0470b143acf83648838f4aee1f4c0e37241e92c66602"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: readers lose the prints of a key with real code; another key enters Pyth's verifier only by a message with Wormhole guardian signatures, which the call check shows"
  claims: "88f1da017de32a79299ebf2e8475027e6870290debea813acb0d5ec63c537877"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and facts pass; the record found no readers and the source holds nothing, so INFORMATIONAL holds. Pyth's verifier lists the pin and its live owner can list another key."
  claims: "73ad493636ea1d341a3daf2e37b1652dab17cb296fc3a73368773d4df2d5506b"
related: [pythlazer-acea761c-wormhole-receiver]
---

## What happens

This price source keeps a Pyth Pro print only if a pinned Pyth key, or a key Pyth's verifier lists, signed it. If Pyth's key takes real code, its prints fail and readers can't make it vouch. Only a message signed by Wormhole's guardians lists another key, and the same change can refuse them.

## Evidence

- [post](https://etherscan.io/address/0x1e6af43d1f3ad8a38a9efc06021f48058df60616#code) keeps a print whose ecrecover result equals the pinned key, or else asks Pyth's verifier isValidSigner for it.

## Reviewer notes

### Mechanism

PythProCheck.check recovers the print's signer with the ecrecover precompile (144). post (PrintLaneSource.sol 103-130) keeps a print on the pin alone when the recovered signer equals the pin (107; immutable, PythProBase.sol 32, valid until 2035 by config) and the poster does not ask for verification; otherwise only when Pyth's verifier 0xacea761c answers isValidSigner true (108, signerOk called with a zero pin, 178-187). Under EIP-8151 a key with real code recovers no address, so neither branch passes for it; a key Pyth newly lists in the verifier passes the second branch. Fills read the kept print through the front; nothing here holds funds. A new key enters the verifier by updateTrustedSigner, which only its owner calls: Pyth's executor 0xccd7e24e, which acts on a Wormhole message with a quorum of guardian signatures, recovered with ecrecover. So the replacement needs signatures that the same change can refuse, and whoever sends the message can't make a guardian vouch: third-party.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): none found. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,590,000; it holds nothing.
- Ruled out: an ERC-1271 path for a signer with code: the check calls the ecrecover precompile only.
- Ruled out: a fixed-signer card: the pin is fixed, but any key Pyth's verifier lists also passes, so Pyth can replace its key there.
- Not read here: the verifier's own setter for listed keys; it is Pyth's contract, already a card of its own.

### History

- 2026-12-09: flagged by the post-snapshot scan (#465).
- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000 and judged from verified source.
- 2026-12-10: checked by skylenet:T-01a261d8 (Claude), task #1427: comparison of the recovered signer re-read, facts re-run at the block; confirmed.
- 2026-12-24: #4903: moved back from fixed/ with unfixed third-party: another key is listed only by a message signed by the Wormhole guardians, which is no direct replacement (the lead on #4989).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
