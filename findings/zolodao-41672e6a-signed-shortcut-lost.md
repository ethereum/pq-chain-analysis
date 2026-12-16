---
id: zolodao-41672e6a-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed permit and claim depend on ecrecover; the holder's own approve and transfer calls are declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41672e6ad3cdebcf2943c1eb3384ce74e8324c4f'
  name: ZOLODAO
  code: verified
  code_url: https://etherscan.io/address/0x41672e6ad3cdebcf2943c1eb3384ce74e8324c4f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xef2be64b383561c2446fc0daebaefffaac795db7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name-src
  source: '0x41672e6ad3cdebcf2943c1eb3384ce74e8324c4f'
  file: contracts/ZOLODAO.sol
  has: contract ZOLODAO is
  says: the contract declaration line
  line: 13
  for:
  - name
- id: permit-hdr
  source: '0x41672e6ad3cdebcf2943c1eb3384ce74e8324c4f'
  file: contracts/token/ERC20/extensions/draft-ERC20Permit.sol
  has: function permit(
  says: header of permit
  line: 38
  for:
  - what
- id: permit-body
  source: '0x41672e6ad3cdebcf2943c1eb3384ce74e8324c4f'
  file: contracts/token/ERC20/extensions/draft-ERC20Permit.sol
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the whole permit function recovers the signer with ECDSA.recover and compares it with owner
  lines:
  - 38
  - 57
  for:
  - justification
  - what
- id: permit-cmp
  source: '0x41672e6ad3cdebcf2943c1eb3384ce74e8324c4f'
  file: contracts/token/ERC20/extensions/draft-ERC20Permit.sol
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered signer to equal the owner argument
  line: 54
  for:
  - evidence-1
  - what
- id: permit-rec
  source: '0x41672e6ad3cdebcf2943c1eb3384ce74e8324c4f'
  file: contracts/token/ERC20/extensions/draft-ERC20Permit.sol
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA.recover
  line: 53
  for:
  - evidence-1
- id: permit-act
  source: '0x41672e6ad3cdebcf2943c1eb3384ce74e8324c4f'
  file: contracts/token/ERC20/extensions/draft-ERC20Permit.sol
  has: _approve(owner, spender, value);
  says: permit approves for owner
  line: 56
  for:
  - what
- id: claim-hdr
  source: '0x41672e6ad3cdebcf2943c1eb3384ce74e8324c4f'
  file: contracts/token/ERC20/extensions/draft-ERC20Permit.sol
  has: function claim(
  says: header of claim
  line: 59
  for:
  - what
- id: claim-body
  source: '0x41672e6ad3cdebcf2943c1eb3384ce74e8324c4f'
  file: contracts/token/ERC20/extensions/draft-ERC20Permit.sol
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the whole claim function recovers the signer and compares it with owner
  lines:
  - 59
  - 78
  for:
  - justification
  - what
- id: claim-act
  source: '0x41672e6ad3cdebcf2943c1eb3384ce74e8324c4f'
  file: contracts/token/ERC20/extensions/draft-ERC20Permit.sol
  has: _transfer(owner, spender, value);
  says: claim transfers from owner
  line: 77
  for:
  - what
- id: ecrecover-src
  source: '0x41672e6ad3cdebcf2943c1eb3384ce74e8324c4f'
  file: contracts/utils/cryptography/ECDSA.sol
  has: address signer = ecrecover(hash, v, r, s);
  says: the whole ECDSA tryRecover(hash, v, r, s) function calls ecrecover
  lines:
  - 147
  - 176
  for:
  - evidence-2
  - justification
- id: approve-hdr
  source: '0x41672e6ad3cdebcf2943c1eb3384ce74e8324c4f'
  file: contracts/token/ERC20/ERC20.sol
  has: function approve(
  says: header of approve
  line: 131
  for:
  - what
- id: approve-act
  source: '0x41672e6ad3cdebcf2943c1eb3384ce74e8324c4f'
  file: contracts/token/ERC20/ERC20.sol
  has: _approve(_msgSender(), spender, amount);
  says: approve passes the caller as the owner
  line: 132
  for:
  - evidence-3
  - justification
  - what
- id: transfer-hdr
  source: '0x41672e6ad3cdebcf2943c1eb3384ce74e8324c4f'
  file: contracts/token/ERC20/ERC20.sol
  has: function transfer(
  says: header of transfer
  line: 112
  for:
  - what
- id: transfer-act
  source: '0x41672e6ad3cdebcf2943c1eb3384ce74e8324c4f'
  file: contracts/token/ERC20/ERC20.sol
  has: _transfer(_msgSender(), recipient, amount);
  says: transfer passes the caller as the sender
  line: 113
  for:
  - justification
  - what
- id: no1271
  bytecode: '0x41672e6ad3cdebcf2943c1eb3384ce74e8324c4f'
  has: 1626ba7e
  absent: true
  says: selector 1626ba7e is absent from the runtime code
  for:
  - justification
  - what
- id: paused
  call: '0x41672e6ad3cdebcf2943c1eb3384ce74e8324c4f'
  fn: paused()(bool)
  is: 'false'
  says: paused() reads false
  for:
  - what
- id: valid
  call: '0x41672e6ad3cdebcf2943c1eb3384ce74e8324c4f'
  fn: checkPermit(address,address,uint256,uint256,uint8,bytes32,bytes32)(string)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '0'
  - '27'
  - '0x0792f261ba5efdba6360b3c12df10e1cee42b2f00cc1a2a5c45441885af9d2dd'
  - '0x7f14a4079b5d60aba093090ce1d942aa2a26f8ab5ff0572d2f76375acb3013b8'
  is: 'ERC20Permit: signature valid'
  says: checkPermit returns valid for a signature made over value 5 by the owner key
  for:
  - what
- id: invalid
  call: '0x41672e6ad3cdebcf2943c1eb3384ce74e8324c4f'
  fn: checkPermit(address,address,uint256,uint256,uint8,bytes32,bytes32)(string)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - '6'
  - '0'
  - '27'
  - '0x0792f261ba5efdba6360b3c12df10e1cee42b2f00cc1a2a5c45441885af9d2dd'
  - '0x7f14a4079b5d60aba093090ce1d942aa2a26f8ab5ff0572d2f76375acb3013b8'
  is: 'ERC20Permit: signature invalid'
  says: the same call with value 6 returns invalid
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
- who: r-0x41672e6a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Signed permit and claim depend on ecrecover; the holder''s own approve and
    transfer calls are declared.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (draft-ERC20Permit.sol:53-56) and claim (:74-77) recover via ECDSA.recover and compare with owner; ERC20.approve (:132) and transfer (:113) are the direct twins, no override or 1271 path."
  claims: "1c6fcc93a2056a91bccb75619de9cfb2c62cccc3c56ceef243258ddea319aa6f"
related: []
---

## What happens

permit approves a spender if the recovered signer equals the owner argument; claim transfers by the same check. approve and transfer pass the caller as owner. Selector 1626ba7e is absent. paused() reads false; a valid signature reads valid, a changed value invalid.

## Evidence

- [permit](https://etherscan.io/address/0x41672e6ad3cdebcf2943c1eb3384ce74e8324c4f#code) calls ECDSA.recover and requires the signer to equal owner.
- [ecrecover](https://etherscan.io/address/0x41672e6ad3cdebcf2943c1eb3384ce74e8324c4f#code) is called inside ECDSA tryRecover.
- [approve](https://etherscan.io/address/0x41672e6ad3cdebcf2943c1eb3384ce74e8324c4f#code) passes the caller as owner to _approve.

## Reviewer notes

### Mechanism

permit-body and claim-body recover with ECDSA (ecrecover-src); permit-act and claim-act act for owner; approve-act and transfer-act act for the caller; no1271 shows no isValidSignature selector; valid and invalid show the signature check runs.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: no1271 reads selector 1626ba7e absent; permit-body and claim-body hold no isValidSignature call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
