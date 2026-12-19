---
id: pendlemorphometavaultsy-59e5a339-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed approval; approve by a direct call stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59e5a339701797a55465c590b2fe484855be1a7b'
  name: PendleMorphoMetaVaultSY
  code: verified
  code_url: https://etherscan.io/address/0x59e5a339701797a55465c590b2fe484855be1a7b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code.
evidence_level: source
checks:
- id: rec
  source: '0x59e5a339701797a55465c590b2fe484855be1a7b'
  file: PendleERC20Permit.sol
  line: 49
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: req
  source: '0x59e5a339701797a55465c590b2fe484855be1a7b'
  file: PendleERC20Permit.sol
  line: 50
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: sup
  call: '0x59e5a339701797a55465c590b2fe484855be1a7b'
  fn: totalSupply()(uint256)
  is: 37530788541056551
  says: total supply is above zero
  for:
  - what
- id: paused
  call: '0x59e5a339701797a55465c590b2fe484855be1a7b'
  fn: paused()(bool)
  is: false
  says: the paused flag reads false
  for:
  - what
- id: valid
  call: '0x59e5a339701797a55465c590b2fe484855be1a7b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - 1
  - 4102444800
  - 28
  - '0x66d0547ffbc7928518ddd4e3dd57a24059bf740b636ab35a715da8f3e30f5bca'
  - '0x6807d441b64a4185f775c66cd047512cc1a8db0b66296bafc61007ae45838253'
  is: null
  says: a signature by the owner's own key is accepted
  for:
  - what
- id: badowner
  call: '0x59e5a339701797a55465c590b2fe484855be1a7b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - 1
  - 4102444800
  - 28
  - '0x66d0547ffbc7928518ddd4e3dd57a24059bf740b636ab35a715da8f3e30f5bca'
  - '0x6807d441b64a4185f775c66cd047512cc1a8db0b66296bafc61007ae45838253'
  is: null
  reverts_with: 'ERC20Permit: invalid signature'
  says: a signature that does not recover to the owner is refused
  for:
  - notes
- id: stubbad
  call: '0x59e5a339701797a55465c590b2fe484855be1a7b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - 1
  - 4102444800
  - 28
  - '0x66d0547ffbc7928518ddd4e3dd57a24059bf740b636ab35a715da8f3e30f5bca'
  - '0x6807d441b64a4185f775c66cd047512cc1a8db0b66296bafc61007ae45838253'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call is still refused when the owner has code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0x59e5a339701797a55465c590b2fe484855be1a7b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - 1
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: true
  says: a direct approve from a holder succeeds
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x59e5a339, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit accepts only an ECDSA recovery equal to the owner, approve works;
    refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (PendleERC20Permit.sol:49-50); owner-key permit succeeds, ERC-1271 stub still reverts, direct approve works; supply>0, not paused."
  claims: "66a1e8ff5ff7e8f1d1e4862659e70744f4159d73522cc00ce5adb529ca212148"
related: []
---

## What happens

The token's permit accepts an approval signed by the owner's key; total supply is above zero and it is not paused. The signature is only recovered and compared with the owner, so an owner whose account takes real code can no longer sign one. A direct approve call from the holder still works.

## Evidence

- [permit](https://etherscan.io/address/0x59e5a339701797a55465c590b2fe484855be1a7b#code) recovers the signer and requires it to equal the owner, with no other signature check.

## Reviewer notes

### Mechanism

rec and req: permit recovers the signer from the signature and requires it to equal the owner. valid: a signature by a key for its own address is accepted. badowner and stubbad: a signature that does not recover to the owner reverts the same with and without ERC-1271-answering code at the owner. approve: a direct call from a holder succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: stubbad against badowner: code at the owner that answers the ERC-1271 magic value changes nothing, so permit has no ERC-1271 branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
