---
id: layroot-84e7e506-signed-shortcut-lost
format: 2
title: Signed calls stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed path accepts only ECDSA signers; the holder keeps the direct call, so only the shortcut is
  lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x84e7e506fd3bccdd5c77f0d0a10e3fc6386f9261'
  name: LayRoot
  code: verified
  code_url: https://etherscan.io/address/0x84e7e506fd3bccdd5c77f0d0a10e3fc6386f9261#code
  copies: 2
  family: d95c1500b4096cb03f214c9b57d21ce3
  upgradeable: 'no'
  admin: '0x322ec78cc94b04410ac43c2c8da7013a294bae3d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call the function directly, not by signature, once their account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x84e7e506fd3bccdd5c77f0d0a10e3fc6386f9261'
  file: NativeMetaTransaction.sol
  line: 70
  has: return signer == ecrecover(
  says: the signer is accepted only if it equals the ecrecover result
  for:
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x84e7e506fd3bccdd5c77f0d0a10e3fc6386f9261'
  file: NativeMetaTransaction.sol
  line: 37
  has: require(verify(userAddress, metaTx, sigR, sigS, sigV), "Signer and signature do not match");
  says: the signed call runs only after verify passes
  for:
  - what
- id: name
  source: '0x84e7e506fd3bccdd5c77f0d0a10e3fc6386f9261'
  file: LayRoot.sol
  line: 19
  has: contract LayRoot is
  says: the contract's declaration
  for:
  - name
- id: supply
  call: '0x84e7e506fd3bccdd5c77f0d0a10e3fc6386f9261'
  fn: totalSupply()(uint256)
  says: total supply reads 0
  is: 0
  for:
  - what
- id: paused
  call: '0x84e7e506fd3bccdd5c77f0d0a10e3fc6386f9261'
  fn: paused()(bool)
  says: the pause flag reads false
  is: false
  for:
  - what
- id: signedok
  says: a valid ECDSA signature by a throwaway key is accepted and the signed approve call runs
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x095ea7b300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  - '0x34316455fe65f5fb12de38178b0e2b384f506f953b0284aaf27d265822175336'
  - '0x52d0b94a4c04129547852d9a27f56d677368057f1ef91574f84290f8112180eb'
  - 28
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  call: '0x84e7e506fd3bccdd5c77f0d0a10e3fc6386f9261'
  for:
  - what
- id: directok
  call: '0x84e7e506fd3bccdd5c77f0d0a10e3fc6386f9261'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  says: the same signer calls approve directly and it returns true
  is: true
  for:
  - action
  - justification
  - what
- id: badplain
  says: a signature that does not recover to the signer is refused
  reverts_with: Signer and signature do not match
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x095ea7b300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  - '0x34316455fe65f5fb12de38178b0e2b384f506f953b0284aaf27d265822175336'
  - '0x52d0b94a4c04129547852d9a27f56d677368057f1ef91574f84290f8112180eb'
  - 27
  call: '0x84e7e506fd3bccdd5c77f0d0a10e3fc6386f9261'
  for:
  - what
- id: badstub
  says: the same call is refused the same way when the signer's address holds code that answers the ERC-1271 magic
    value
  reverts_with: Signer and signature do not match
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x095ea7b300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  - '0x34316455fe65f5fb12de38178b0e2b384f506f953b0284aaf27d265822175336'
  - '0x52d0b94a4c04129547852d9a27f56d677368057f1ef91574f84290f8112180eb'
  - 27
  call: '0x84e7e506fd3bccdd5c77f0d0a10e3fc6386f9261'
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x84e7e506, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify() requires signer == ecrecover (NativeMetaTransaction.sol:70), badstub refuses an ERC-1271 stub like badplain, signedok/directok show live path and direct approve."
  claims: "2842820f0963c97ee1f81b86404855d215ef0d9b62e684b9a7938c43666c5dad"
related: []
---

## What happens

A signed call is accepted only if its signature recovers to the signer's own address. A signer address holding code that answers ERC-1271 is still refused. Total supply is 0 and the pause flag reads false. The signer can call the same function directly.

## Evidence

- [verify](https://etherscan.io/address/0x84e7e506fd3bccdd5c77f0d0a10e3fc6386f9261#code) compares the signer with the ecrecover result.

## Reviewer notes

### Mechanism

recover: the signer must equal the ecrecover result; exec: the signed call runs only after that. badstub and badplain refuse alike, so a signer with code is not asked. signedok and directok show both paths work for a plain key.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path: badstub is refused exactly as badplain is.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
