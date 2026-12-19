---
id: leaftoken-d8015887-rotate-signer-before-migrating
format: 2
title: Drop signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the drop signer's account takes real code; governance can then replace the
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd80158874faf522b35f30484ae70052a0a0bafab'
  name: LeafToken
  code: verified
  code_url: https://etherscan.io/address/0xd80158874faf522b35f30484ae70052a0a0bafab#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the drop signer with setdropsigner before its account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xd80158874faf522b35f30484ae70052a0a0bafab'
  file: LeafToken.sol
  has: require(dropsigner == ecrecover(digest, v, r, s), "invalid-permit");
  says: mintDrop compares the address recovered by ecrecover with the stored drop signer
  lines:
  - 424
  - 453
  for:
  - evidence-1
  - justification
  - what
- id: mints
  source: '0xd80158874faf522b35f30484ae70052a0a0bafab'
  file: LeafToken.sol
  has: _balances[spender] = _balances[spender].add(value);
  says: mintDrop adds the signed value to the spender's balance
  lines:
  - 449
  - 452
  for:
  - what
- id: setter
  source: '0xd80158874faf522b35f30484ae70052a0a0bafab'
  file: LeafToken.sol
  has: function setdropsigner(address _signer) public onlyGovernance {
  says: setdropsigner is guarded by onlyGovernance
  line: 696
  for:
  - action
  - evidence-2
  - what
- id: gov-mod
  source: '0xd80158874faf522b35f30484ae70052a0a0bafab'
  file: LeafToken.sol
  has: require(msg.sender == governance, "Sender not governance");
  says: onlyGovernance requires the caller to be the stored governance address
  line: 303
  for:
  - evidence-2
- id: slot5
  storage: '0xd80158874faf522b35f30484ae70052a0a0bafab'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000005'
  is: '0x00000000000000000000000096f0f070f68962dcd3040c84f2979788c9a94274'
  says: storage slot 5 holds the drop signer address (confirmed by the override probes)
  for:
  - what
- id: signer-code
  code: '0x96f0f070f68962dcd3040c84f2979788c9a94274'
  is: empty
  says: the drop signer account holds no code at the block
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x96f0f070f68962dcd3040c84f2979788c9a94274'
  min: 1
  says: the drop signer account has sent transactions
  for:
  - notes
- id: gov
  call: '0xd80158874faf522b35f30484ae70052a0a0bafab'
  fn: governance()(address)
  is: '0x488669b5362985a9640584a05e833c2006be61e7'
  says: the governance address stored at the block
  for:
  - what
- id: gov-code
  code: '0x488669b5362985a9640584a05e833c2006be61e7'
  is: empty
  says: the governance account holds no code at the block
  for:
  - what
- id: gov-nonce
  nonce: '0x488669b5362985a9640584a05e833c2006be61e7'
  min: 1
  says: the governance account has sent transactions
  for:
  - notes
- id: rotate-guard
  call: '0xd80158874faf522b35f30484ae70052a0a0bafab'
  fn: setdropsigner(address)
  args:
  - '0x96f0f070f68962dcd3040c84f2979788c9a94274'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Sender not governance
  says: setdropsigner reverts for a caller that is not governance
  for:
  - action
  - justification
  - what
- id: rotate-ok
  call: '0xd80158874faf522b35f30484ae70052a0a0bafab'
  data: '0x5ebb3dad00000000000000000000000096f0f070f68962dcd3040c84f2979788c9a94274'
  from: '0x488669b5362985a9640584a05e833c2006be61e7'
  reverts: false
  says: the same call from governance passes
  for:
  - action
  - justification
  - what
- id: accept-probe
  call: '0xd80158874faf522b35f30484ae70052a0a0bafab'
  data: '0x8c31c01b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000001e6100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001cc9b871b96125c278a96c88b9ae13bd73474bacf5ff0605bd1c6b14d941cfd18c74f35a561b9d321d7144358d64744b3ada480a70d23ad67562e3ed2786b0b925'
  override:
    '0xd80158874faf522b35f30484ae70052a0a0bafab':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000000267b5353b6d2509497a38dbf9ffa2550cf137f8f'
  reverts: false
  says: with slot 5 set to a test key's address, mintDrop accepts that key's signature at the block
  for:
  - what
- id: refuse-probe
  call: '0xd80158874faf522b35f30484ae70052a0a0bafab'
  data: '0x8c31c01b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000001e6100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001cc9b871b96125c278a96c88b9ae13bd73474bacf5ff0605bd1c6b14d941cfd18c74f35a561b9d321d7144358d64744b3ada480a70d23ad67562e3ed2786b0b925'
  reverts_with: invalid-permit
  says: the same signature without that slot change reverts invalid-permit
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
- who: r-0xd8015887, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Nothing breaks unless the drop signer''s account takes real code; governance
    can then replace the key.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: recover/mints/setter/gov-mod source lines match LeafToken.sol, slot5 and signer-code/gov-code read the signer and governance, and the probes show a slot-5 change flips refusal to acceptance."
  claims: "aca0d9128ff51a04e66651f64035fa4e6890d81cc8e9acdd4720614aaa4fba97"
related: []
---

## What happens

mintDrop adds tokens to a balance when a signature recovers to the stored drop signer. The drop signer's account has no code at the block. Governance, an account with no code, can replace it with setdropsigner.

## Evidence

- [mintDrop](https://etherscan.io/address/0xd80158874faf522b35f30484ae70052a0a0bafab#code) compares the recovered address with the stored drop signer.
- [setdropsigner](https://etherscan.io/address/0xd80158874faf522b35f30484ae70052a0a0bafab#code) is guarded by onlyGovernance.

## Reviewer notes

### Mechanism

recover and mints: mintDrop recovers with ecrecover and compares with the stored drop signer. accept-probe and refuse-probe: changing only slot 5 flips the signature from refused to accepted. setter, gov-mod, rotate-guard, rotate-ok: governance replaces the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: the whole mintDrop function (recover) has one ecrecover compare.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
