---
id: yalasavings-3af3b5fd-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A permit is recovered with ECDSA and compared with the owner; the holder's direct approve call is
  declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3af3b5fd7903e17c578f910f8d23c1202ec2bb25'
  name: YalaSavings
  code: verified
  code_url: https://etherscan.io/address/0x8f417c2a1dd6ba742cdacb41e5c8b4cebfbf1dae#code
  proxy_of: '0x8f417c2a1dd6ba742cdacb41e5c8b4cebfbf1dae'
  copies: 2
  family: ad70e6a2e6c5bf322db0d9ffb32ef28c
  upgradeable: 'yes'
  admin: '0x876005f2000c03c28e579c346ad8412ea122dac7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: permit-head
  source: '0x8f417c2a1dd6ba742cdacb41e5c8b4cebfbf1dae'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 47
  has: function permit(
  says: the permit function header
  for:
  - what
- id: permit-body
  source: '0x8f417c2a1dd6ba742cdacb41e5c8b4cebfbf1dae'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 47
  - 70
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the whole permit function recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x8f417c2a1dd6ba742cdacb41e5c8b4cebfbf1dae'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 128
  - 154
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls the ecrecover precompile
  for:
  - what
- id: permit-cmp
  source: '0x8f417c2a1dd6ba742cdacb41e5c8b4cebfbf1dae'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 65
  has: if (signer != owner) {
  says: permit compares the recovered address with the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x8f417c2a1dd6ba742cdacb41e5c8b4cebfbf1dae'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 69
  has: _approve(owner, spender, value);
  says: permit approves for the owner
  for:
  - evidence-1
  - what
- id: approve-head
  source: '0x8f417c2a1dd6ba742cdacb41e5c8b4cebfbf1dae'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 143
  has: function approve(address spender, uint256 value)
  says: the direct approve header
  for:
  - justification
  - what
- id: approve-owner
  source: '0x8f417c2a1dd6ba742cdacb41e5c8b4cebfbf1dae'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 144
  has: address owner = _msgSender();
  says: approve acts for the caller
  for:
  - what
- id: approve-act
  source: '0x8f417c2a1dd6ba742cdacb41e5c8b4cebfbf1dae'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 145
  has: _approve(owner, spender, value);
  says: approve sets the allowance for the caller
  for:
  - justification
  - what
- id: no1271
  selector: '0x8f417c2a1dd6ba742cdacb41e5c8b4cebfbf1dae'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation's code carries no isValidSignature selector
  for:
  - notes
- id: nonce0
  call: '0x3af3b5fd7903e17c578f910f8d23c1202ec2bb25'
  fn: nonces(address)(uint256)
  args:
  - '0x705e096dC8bc938b96De5cB09Bcc19fB7623866D'
  is: 0
  says: the test key's nonce reads 0
  for:
  - what
- id: permit-ok
  call: '0x3af3b5fd7903e17c578f910f8d23c1202ec2bb25'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x705e096dC8bc938b96De5cB09Bcc19fB7623866D'
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  - 4102444800
  - 28
  - '0x742b84d9136df960d87ee9a940326710b1cafc616b32169f0c8ba54a550d351f'
  - '0x16c0b9e648217fb442818d3c17b679ae03a4b1efa770cd545551298ba7e81531'
  is: ''
  says: permit with a valid signature of the test key does not revert
  for:
  - what
- id: permit-bad
  call: '0x3af3b5fd7903e17c578f910f8d23c1202ec2bb25'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x705e096dC8bc938b96De5cB09Bcc19fB7623866D'
  - '0x00000000000000000000000000000000000000aa'
  - '1001'
  - 4102444800
  - 28
  - '0x742b84d9136df960d87ee9a940326710b1cafc616b32169f0c8ba54a550d351f'
  - '0x16c0b9e648217fb442818d3c17b679ae03a4b1efa770cd545551298ba7e81531'
  says: the same call with the value changed reverts with ERC2612InvalidSigner
  reverts_with: '0x4b800e46'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x3af3b5fd, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A permit is recovered with ECDSA and compared with the owner; the holder''s
    direct approve call is declared.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover (permit-body, ecrecover), compares with owner (permit-cmp line 65), approves (line 69); direct approve twin read (lines 143-145); permit-ok shows the path live."
  claims: "6bc763b3e45f2640072da3daa0501a6f88488af6ebcb2807a4d79998c4aa329c"
related: []
---

## What happens

permit recovers an ECDSA signature and requires the recovered address to equal the owner, then approves. The holder's direct approve call is declared and approves for the caller. A permit signed by a test key runs; a changed value reverts.

## Evidence

- [permit](https://etherscan.io/address/0x8f417c2a1dd6ba742cdacb41e5c8b4cebfbf1dae#code) compares the recovered address with the owner and calls _approve.

## Reviewer notes

### Mechanism

permit-body recovers with ECDSA (ecrecover shows the precompile call); permit-cmp compares with the owner; permit-act approves; approve-head, approve-owner and approve-act show the direct call. no1271 reads the implementation's code. permit-ok and permit-bad are a differential through the proxy with one argument changed.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 branch: no1271 reads the implementation's code for the selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
