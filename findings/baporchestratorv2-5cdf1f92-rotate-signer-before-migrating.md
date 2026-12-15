---
id: baporchestratorv2-5cdf1f92-rotate-signer-before-migrating
format: 2
title: BAPOrchestratorV2 signer must rotate before that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace the stored key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  name: BAPOrchestratorV2
  code: verified
  code_url: https://etherscan.io/address/0x5cdf1f92f419c971951d8d91d19cba6439af042d#code
  copies: 2
  family: e9e9cf3e89f0c71fa5f3d315946bbcd7
  upgradeable: 'no'
  admin: '0xf83ce32008a042aad53e4a1fbb8330dde2e0fc53'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the secret address with setWhitelistedAddress before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  file: contracts/BAPOrchestratorV2.sol
  has: contract BAPOrchestratorV2 is
  says: the contract's declared name
  line: 27
  for:
  - name
- id: compare
  source: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  file: contracts/BAPOrchestratorV2.sol
  has: return secret == signer;
  says: the recovered address is compared with secret
  lines:
  - 410
  - 438
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  file: contracts/BAPOrchestratorV2.sol
  has: signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover
  line: 435
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  file: contracts/BAPOrchestratorV2.sol
  has: function setWhitelistedAddress(address _secret) external onlyOwner {
  says: setWhitelistedAddress replaces secret and is onlyOwner
  line: 167
  for:
  - action
  - justification
  - what
- id: methaddr
  source: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  file: contracts/BAPOrchestratorV2.sol
  has: address public bapMethAddr;
  says: the contract it calls for claim and pay is the bapMethAddr setting
  line: 31
  for:
  - what
- id: claim-line
  source: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  file: contracts/BAPOrchestratorV2.sol
  has: bapMeth.claim(_msgSender(), amount);
  says: claimMeth ends in a call to the bapMethAddr contract's claim
  line: 159
  for:
  - what
- id: pay-235
  source: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  file: contracts/BAPOrchestratorV2.sol
  has: bapMeth.pay(600, 300);
  says: generateTeenBull calls pay
  line: 235
  for:
  - what
- id: pay-255
  source: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  file: contracts/BAPOrchestratorV2.sol
  has: bapMeth.pay(4800, 2400);
  says: generateGodBull calls pay
  line: 255
  for:
  - what
- id: pay-275
  source: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  file: contracts/BAPOrchestratorV2.sol
  has: bapMeth.pay(600, 300);
  says: buyIncubator calls pay
  line: 275
  for:
  - what
- id: pay-287
  source: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  file: contracts/BAPOrchestratorV2.sol
  has: bapMeth.pay(2400, 1200);
  says: buyMergeOrb calls pay
  line: 287
  for:
  - what
- id: secret
  call: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  fn: secret()(address)
  is: '0xb1bbe302bb74f45564258a8eb00e7852230a33ff'
  says: the stored secret address at the block
  for:
  - evidence-2
- id: secret-code
  code: '0xb1bbe302bb74f45564258a8eb00e7852230a33ff'
  is: empty
  says: the secret address holds no code at the block
  for:
  - evidence-2
  - justification
- id: secret-nonce
  nonce: '0xb1bbe302bb74f45564258a8eb00e7852230a33ff'
  is: 0
  says: the secret address has sent no transaction
  for:
  - evidence-2
- id: owner
  call: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  fn: owner()(address)
  is: '0xf83ce32008a042aad53e4a1fbb8330dde2e0fc53'
  says: the owner that can replace secret
  for:
  - justification
  - what
- id: owner-code
  code: '0xf83ce32008a042aad53e4a1fbb8330dde2e0fc53'
  is: empty
  says: the owner holds no code at the block
  for:
  - notes
- id: setter-guard
  call: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  fn: setWhitelistedAddress(address)
  args:
  - '0x00000000000000000000000000000000000000aa'
  from: '0x00000000000000000000000000000000000000bb'
  reverts_with: 'Ownable: caller is not the owner'
  says: a non-owner's call is refused
  for:
  - action
  - justification
  - what
- id: setter-ok
  call: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  from: '0xf83ce32008a042aad53e4a1fbb8330dde2e0fc53'
  reverts: false
  says: the same call from the owner does not revert
  data: '0xf096b0ff00000000000000000000000000000000000000000000000000000000000000aa'
  for:
  - action
  - justification
  - what
- id: meth
  call: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  fn: bapMethAddr()(address)
  is: '0xed5464bd5c477b7f71739ce1d741b43e932b97b0'
  says: the bapMethAddr setting at the block
  for:
  - evidence-3
  - what
- id: refuse-claim
  call: '0xed5464bd5c477b7f71739ce1d741b43e932b97b0'
  fn: claim(address,uint256)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0'
  from: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  reverts_with: 500:UNAUTHORIZED
  says: the contract at bapMethAddr refuses this contract's call with 500:UNAUTHORIZED
  for:
  - evidence-3
  - what
- id: refuse-pay-1
  call: '0xed5464bd5c477b7f71739ce1d741b43e932b97b0'
  fn: pay(uint256,uint256)
  args:
  - '600'
  - '300'
  from: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  reverts_with: 500:UNAUTHORIZED
  says: the contract at bapMethAddr refuses this contract's call with 500:UNAUTHORIZED
  for:
  - evidence-3
  - what
- id: refuse-pay-2
  call: '0xed5464bd5c477b7f71739ce1d741b43e932b97b0'
  fn: pay(uint256,uint256)
  args:
  - '4800'
  - '2400'
  from: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  reverts_with: 500:UNAUTHORIZED
  says: the contract at bapMethAddr refuses this contract's call with 500:UNAUTHORIZED
  for:
  - what
- id: refuse-pay-3
  call: '0xed5464bd5c477b7f71739ce1d741b43e932b97b0'
  fn: pay(uint256,uint256)
  args:
  - '2400'
  - '1200'
  from: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  reverts_with: 500:UNAUTHORIZED
  says: the contract at bapMethAddr refuses this contract's call with 500:UNAUTHORIZED
  for:
  - what
- id: match
  call: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  data: '0x04e50b3b000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000414a7f2ac814c4c60cb2dc11cccce1b1b7ca4c28b682a0758c4a5648134af9820f6626c02bfe708fc6c8ba8a6106ac9c31fa7547305318563a01aa69c7acf70ee51b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x5cdf1f92f419c971951d8d91d19cba6439af042d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000010': '0x0000000000000000000000009e7aef334dce3258f156a469e6d3936bb0d03b62'
  reverts_with: 500:UNAUTHORIZED
  says: a matching signature (secret set to a test key's address) passes the check, then reverts 500:UNAUTHORIZED
  for:
  - what
- id: mismatch
  call: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  data: '0x04e50b3b000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000004125ea52a062b0c259c9fd7b559b834d9e748a4f02c9df3bcd920a0273dbe9700664ea0cf0982cd1eccb1e95591c20214d3dfb8bea13c1b661af12ec2f0c0a3e2f1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x5cdf1f92f419c971951d8d91d19cba6439af042d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000010': '0x0000000000000000000000009e7aef334dce3258f156a469e6d3936bb0d03b62'
  reverts_with: Invalid Signature
  says: the same call with another key's signature reverts Invalid Signature
  for:
  - what
- id: plain-owner-addr
  call: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  data: '0x04e50b3b000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000004125ea52a062b0c259c9fd7b559b834d9e748a4f02c9df3bcd920a0273dbe9700664ea0cf0982cd1eccb1e95591c20214d3dfb8bea13c1b661af12ec2f0c0a3e2f1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x5cdf1f92f419c971951d8d91d19cba6439af042d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000010': '0x0000000000000000000000000000000000000000000000000000000000005555'
  reverts_with: Invalid Signature
  says: 'secret set to an address with no code, another key''s signature: Invalid Signature'
  for:
  - notes
- id: stub-owner-addr
  call: '0x5cdf1f92f419c971951d8d91d19cba6439af042d'
  data: '0x04e50b3b000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000004125ea52a062b0c259c9fd7b559b834d9e748a4f02c9df3bcd920a0273dbe9700664ea0cf0982cd1eccb1e95591c20214d3dfb8bea13c1b661af12ec2f0c0a3e2f1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x5cdf1f92f419c971951d8d91d19cba6439af042d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000010': '0x0000000000000000000000000000000000000000000000000000000000005555'
    '0x0000000000000000000000000000000000005555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: Invalid Signature
  says: 'same call, that address holding ERC-1271-answering code: still Invalid Signature, so it is not asked'
  for:
  - what
- id: stub-answers
  call: '0x0000000000000000000000000000000000005555'
  data: '0x1626ba7e43f3a103d1d46e49f98965095eecc20569f8fb20eb3f64ea07659ee15154babd0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004125ea52a062b0c259c9fd7b559b834d9e748a4f02c9df3bcd920a0273dbe9700664ea0cf0982cd1eccb1e95591c20214d3dfb8bea13c1b661af12ec2f0c0a3e2f1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x0000000000000000000000000000000000005555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the stub code answers the ERC-1271 magic value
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
- who: r-0x5cdf1f92, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Nothing breaks unless the signer''s account takes real code; the owner can
    replace the stored key.; the refuter was agree, with no objections.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: compare/ecrecover (BAPOrchestratorV2.sol:410-438) match secret; bapMethAddr refuses claim and pay with 500:UNAUTHORIZED; code-stub differential shows no ERC-1271 path."
  claims: "2014a3ac105bf76005f22630a2329ad81e4b74157ea6b6e2297352a52ce8b337"
related: []
---

## What happens

Signed calls pass only if ecrecover returns the stored secret address. If that account takes real code, they revert until the owner replaces it. At the block the bapMethAddr contract refuses this contract's claim and pay calls with 500:UNAUTHORIZED, so even a valid signature reverts.

## Evidence

- [The verification](https://etherscan.io/address/0x5cdf1f92f419c971951d8d91d19cba6439af042d#code) compares the ecrecover result with secret.
- [The secret address](https://etherscan.io/address/0xb1bbe302bb74f45564258a8eb00e7852230a33ff) holds no code and has sent no transaction at the block.
- [The bapMethAddr contract](https://etherscan.io/address/0xed5464bd5c477b7f71739ce1d741b43e932b97b0#code) refuses this contract's claim and pay calls.

## Reviewer notes

### Mechanism

compare and ecrecover show the recovered address is compared with secret; setter and setter-guard show the owner replaces it. match and mismatch show a matching signature gets past the check and then reverts at the bapMethAddr contract.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a secret address with code: plain-owner-addr and stub-owner-addr give the same Invalid Signature, with stub-answers showing the stub answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
