---
id: contract-1af001bb-rotate-signer-before-migrating
format: 2
title: PartyAnimalz signer key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer takes real code; the owner can replace the key, and the signed entry is closed
  at mode 2.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1af001bbda7a314bdd4563453b7b21a016ad590a'
  code: bytecode
  code_url: https://etherscan.io/address/0x1af001bbda7a314bdd4563453b7b21a016ad590a#code
  proxy_of: '0x0ce3675412942492e4c92d67c2ee6dafa3e58315'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe780b9a248e847865a362a4d9ce426bd34a8182e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer key with the owner-only setter before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x1af001bbda7a314bdd4563453b7b21a016ad590a'
  fn: name()(string)
  is: PartyAnimalz
  says: the proxy's name() answers PartyAnimalz
  for:
  - notes
- id: impl
  storage: '0x1af001bbda7a314bdd4563453b7b21a016ad590a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0ce3675412942492e4c92d67c2ee6dafa3e58315'
  says: the proxy runs the code at this implementation address
  for:
  - notes
- id: mode
  call: '0x1af001bbda7a314bdd4563453b7b21a016ad590a'
  fn: state()(uint256)
  is: 2
  says: the stored mode reads 2
  for:
  - evidence-2
  - what
- id: refuse
  call: '0x1af001bbda7a314bdd4563453b7b21a016ad590a'
  data: '0xb7da415e000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004173b3be4fa7630fa72def47351733a2e0c642d2c0c219635ba54cd22119183b886e61dee47637cc5663cec4c96d8db5167825e56af8114055a93e42108acc5a311c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x1af001bbda7a314bdd4563453b7b21a016ad590a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000134': '0x0000000000000000000000004cc41bdcab78052d94b0fbb30e751361ec4868ae'
  reverts_with: pre-party hasn't started
  says: with a throwaway signer and its valid signature, the signed entry refuses at the real mode 2
  for:
  - evidence-2
  - justification
  - what
- id: accept
  call: '0x1af001bbda7a314bdd4563453b7b21a016ad590a'
  data: '0xb7da415e000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004173b3be4fa7630fa72def47351733a2e0c642d2c0c219635ba54cd22119183b886e61dee47637cc5663cec4c96d8db5167825e56af8114055a93e42108acc5a311c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x1af001bbda7a314bdd4563453b7b21a016ad590a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000134': '0x0000000000000000000000004cc41bdcab78052d94b0fbb30e751361ec4868ae'
        '0x000000000000000000000000000000000000000000000000000000000000012d': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same call with only the mode set to 1 accepts the signature and returns 1
  for:
  - evidence-1
  - justification
  - what
- id: wrong
  call: '0x1af001bbda7a314bdd4563453b7b21a016ad590a'
  data: '0xb7da415e000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004173b3be4fa7630fa72def47351733a2e0c642d2c0c219635ba54cd22119183b886e61dee47637cc5663cec4c96d8db5167825e56af8114055a93e42108acc5a311c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x1af001bbda7a314bdd4563453b7b21a016ad590a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000134': '0x0000000000000000000000001111111111111111111111111111111111111111'
        '0x000000000000000000000000000000000000000000000000000000000000012d': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: invalid signature
  says: at mode 1, the same signature with a different stored signer reverts as an invalid signature
  for:
  - evidence-1
  - what
- id: stub
  call: '0x1af001bbda7a314bdd4563453b7b21a016ad590a'
  data: '0xb7da415e000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004173b3be4fa7630fa72def47351733a2e0c642d2c0c219635ba54cd22119183b886e61dee47637cc5663cec4c96d8db5167825e56af8114055a93e42108acc5a311c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x1af001bbda7a314bdd4563453b7b21a016ad590a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000134': '0x0000000000000000000000005151515151515151515151515151515151515151'
        '0x000000000000000000000000000000000000000000000000000000000000012d': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x5151515151515151515151515151515151515151':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: invalid signature
  says: 'at mode 1, a stored signer whose account has code that answers the ERC-1271 magic value still gets the
    signature refused: no ERC-1271 branch'
  for:
  - justification
  - what
- id: signer
  storage: '0x1af001bbda7a314bdd4563453b7b21a016ad590a'
  slot: '0x134'
  is: '0xaa59b3c32b6501ced0b301050c25dca180b5b9f4'
  says: the stored signer read from the proxy's storage is this address
  for:
  - what
- id: signer-code
  code: '0xaa59b3c32b6501ced0b301050c25dca180b5b9f4'
  is: empty
  says: the stored signer's account has no code
  for:
  - action
  - what
- id: signer-nonce
  nonce: '0xaa59b3c32b6501ced0b301050c25dca180b5b9f4'
  is: 0
  says: the stored signer has sent no transaction
  for:
  - what
- id: owner
  call: '0x1af001bbda7a314bdd4563453b7b21a016ad590a'
  fn: owner()(address)
  is: '0x5d7EF7b102D75E5E4423c682082FffB5491F841D'
  says: the proxy's owner() answers this address
  for:
  - notes
- id: owner-code
  code: '0x5d7ef7b102d75e5e4423c682082fffb5491f841d'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x5d7ef7b102d75e5e4423c682082fffb5491f841d'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: set-guard
  call: '0x1af001bbda7a314bdd4563453b7b21a016ad590a'
  data: '0x046dc1660000000000000000000000001111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'a call to the signer-address setter from another account reverts: owner only'
  for:
  - action
  - what
- id: set-owner
  call: '0x1af001bbda7a314bdd4563453b7b21a016ad590a'
  data: '0x046dc1660000000000000000000000001111111111111111111111111111111111111111'
  from: '0x5d7EF7b102D75E5E4423c682082FffB5491F841D'
  is: ''
  says: the same call from the owner succeeds
  for:
  - action
  - justification
  - what
- id: set-code
  bytecode: '0x0ce3675412942492e4c92d67c2ee6dafa3e58315'
  has: 6033546001600160a01b031633146107965760405162461bcd60e51b815260040161078d90613455565b60405180910390fd5b61013480546001600160a01b0319166001600160a01b0392909216919091179055565b
  says: in the implementation, the setter's owner check is followed by a write of the address argument to the signer
    slot
  for:
  - action
  - what
- id: mode-guard
  call: '0x1af001bbda7a314bdd4563453b7b21a016ad590a'
  data: '0xaf20b883'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'a call to the mode-1 setter from another account reverts: owner only'
  for:
  - what
- id: mode-owner
  call: '0x1af001bbda7a314bdd4563453b7b21a016ad590a'
  data: '0xaf20b883'
  from: '0x5d7EF7b102D75E5E4423c682082FffB5491F841D'
  is: ''
  says: the same call from the owner succeeds
  for:
  - what
- id: mode-code
  bytecode: '0x0ce3675412942492e4c92d67c2ee6dafa3e58315'
  has: 6033546001600160a01b0316331461138d5760405162461bcd60e51b815260040161078d90613455565b61012d80546001919060ff19168280610ca8565b
  says: in the implementation, this entry's owner check is followed by a write of 1 to the mode slot
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x1af001bb, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a proxy''s stored signer checked by bare ecrecover (no ERC-1271 branch)
    that its owner can replace; the signed path is dormant at the block (stored mode 2, the owner can set it to
    1); unverified implementation: a candidate at bytecode level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed entry compares the recovered key with the stored signer (accept/wrong/stub), is closed at mode 2 (refuse), owner-only setters succeed (set-owner, mode-owner)."
  claims: "280c1b283348df234d6dca933d706f0e2fe1c2a77b25746141f453fb29c82ba6"
related: []
---

## What happens

PartyAnimalz accepts a signed request only if it recovers to one stored signer key; no ERC-1271 branch. The signer's account has no code and has sent no transaction; the owner can replace the key. The signed entry refuses requests while the stored mode reads 2; the owner can set it to 1.

## Evidence

- [Implementation code](https://etherscan.io/address/0x0ce3675412942492e4c92d67c2ee6dafa3e58315#code): a throwaway key's signature is accepted only when its address is stored as signer.
- [Proxy](https://etherscan.io/address/0x1af001bbda7a314bdd4563453b7b21a016ad590a#readProxyContract) reads mode 2, and the signed entry refuses it.

## Reviewer notes

### Mechanism

accept, wrong and stub show the signed entry recovers one key and compares it with the stored signer, with no ERC-1271 branch. refuse and accept differ only in the mode slot. set-guard, set-owner and set-code show the signer setter is owner-only; mode-guard, mode-owner and mode-code the same for the mode-1 entry. impl shows the proxy runs this code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a signer with code: stub.
- Ruled out: A signer that has moved: signer-code and signer-nonce.
- Ruled out: Other owner-only entries exist; only the two read here are claimed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
