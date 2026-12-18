---
id: nodevendingmachineupgradeable-7233667e-rotate-signer-before-migrating
format: 2
title: Stored signer must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the stored
  signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7233667e96b2ef27d97411527d7856bf0f249371'
  name: NodeVendingMachineUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0xa2218db5147a6799db2f5cb9cf499ccae766543c#code
  proxy_of: '0xa2218db5147a6799db2f5cb9cf499ccae766543c'
  copies: 2
  family: 638f7f05c4da960ea4f70b92b1a0bde2
  upgradeable: 'yes'
  admin: '0x2c085411ca401a84a9d98dec415282fa239d53bb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored signer with changeConsoleConfig before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xa2218db5147a6799db2f5cb9cf499ccae766543c'
  file: NodeVendingMachineUpgradeable.sol
  line: 524
  has: contract NodeVendingMachineUpgradeable is OwnableUpgradeable {
  says: the contract declaration line
  for:
  - name
- id: fn-head
  source: '0xa2218db5147a6799db2f5cb9cf499ccae766543c'
  file: NodeVendingMachineUpgradeable.sol
  lines:
  - 602
  - 613
  has: function safeBuyToken(address addressThis, address _commodityToken, uint256 _powerLevel, address toAddress,
    uint256 nonce, bytes calldata flatSig) public {
  says: the signed purchase function, read whole
  for:
  - what
- id: compare
  source: '0xa2218db5147a6799db2f5cb9cf499ccae766543c'
  file: NodeVendingMachineUpgradeable.sol
  lines:
  - 602
  - 613
  has: require(EIP4337Signer == recoveredSigner, "Unauthorized signature");
  says: the function requires the recovered address to equal EIP4337Signer
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x7233667e96b2ef27d97411527d7856bf0f249371'
  fn: EIP4337Signer()(address)
  is: '0x56eccC12eC8c08696CB4962E59470b34F7b011D5'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0x56eccc12ec8c08696cb4962e59470b34f7b011d5'
  is: empty
  says: the stored signer holds no code
  for:
  - what
- id: signer-nonce
  nonce: '0x56eccc12ec8c08696cb4962e59470b34f7b011d5'
  is: 0
  says: the stored signer has sent no transaction
  for:
  - what
- id: rotate-line
  source: '0xa2218db5147a6799db2f5cb9cf499ccae766543c'
  file: NodeVendingMachineUpgradeable.sol
  line: 558
  has: function changeConsoleConfig(address _EIP4337Signer) public onlyOwner {
  says: the setter that stores a new signer carries the owner modifier
  for:
  - action
  - justification
- id: rotate-guard
  call: '0x7233667e96b2ef27d97411527d7856bf0f249371'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a caller other than the owner is refused
  data: '0xd43d277500000000000000000000000056eccc12ec8c08696cb4962e59470b34f7b011d5'
  for:
  - action
  - justification
  - what
- id: rotate-ok
  call: '0x7233667e96b2ef27d97411527d7856bf0f249371'
  from: '0x006584e20A1E48355A01Cc9E3ac921A0265e3c7F'
  reverts: false
  says: the same call from the owner does not revert
  data: '0xd43d277500000000000000000000000056eccc12ec8c08696cb4962e59470b34f7b011d5'
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x7233667e96b2ef27d97411527d7856bf0f249371'
  fn: owner()(address)
  is: '0x006584e20A1E48355A01Cc9E3ac921A0265e3c7F'
  says: the owner at the block
  for:
  - justification
  - what
- id: owner-code
  code: '0x006584e20a1e48355a01cc9e3ac921a0265e3c7f'
  is: empty
  says: the owner holds no code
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
- who: r-0x7233667e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Nothing breaks unless the signer''s account takes real code, and the owner
    can replace the stored signer. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: compare reads the require against EIP4337Signer in safeBuyToken (602-613); signer, signer-code and signer-nonce read the stored signer (no code, nonce 0); rotate-line, rotate-guard, rotate-ok, owner and owner-code back the owner-only replacement by an owner with no code. The card states what it reads and leaves whether the signed purchase is live (registered commodities) as an open question of a candidate."
  claims: "a0bbb1ace91fdedc7e03d3230934b548a9f54900bd51861db9cd4b1baeffa2b5"
related: []
---

## What happens

The signed purchase function compares the recovered address with the stored signer. The stored signer is an address with no code that has sent no transaction. The owner, an address with no code, can replace it.

## Evidence

- [The signed function](https://etherscan.io/address/0xa2218db5147a6799db2f5cb9cf499ccae766543c#code) requires the recovered address to equal the stored signer.

## Reviewer notes

### Mechanism

Check compare reads the line comparing the recovered address with the stored signer; checks signer, signer-code and signer-nonce read that signer; checks rotate-line, rotate-guard and rotate-ok show the owner-guarded setter.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Whether a commodity token is registered for sale on this proxy is not read here (see Questions).

### Questions

- Which commodity tokens, if any, are registered on this proxy (their sale data and purchase limits)? That needs logs of SaleInfoUpdated, which the gateway refuses; until read, the card does not say whether the signed purchase can run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
