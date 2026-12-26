---
id: contract-002d8611-owner-ecdsa-keys
format: 2
title: "Smart account obeys its signer's or any guardian's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged guardian key takes over the account; its owner can remove guardians or change the account's code."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x002d86112ceb467eaa7e2ec9dbec2c55feb419a4"
  name:
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc915be4674907da70301b93544edfc8b581f32c2#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the account to code that checks post-quantum signatures, and remove the guardians."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xc915be4674907da70301b93544edfc8b581f32c2"
  file: "src/contracts/accounts/AccountXCareModular.sol"
  line: 88
  has: "address recovered = hash.recover(signature);"
  says: "the signature of an operation is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "signerok"
  source: "0xc915be4674907da70301b93544edfc8b581f32c2"
  file: "src/contracts/accounts/AccountXCareModular.sol"
  line: 94
  has: "if (recovered == activeSigner) {"
  says: "the active signer's signature is accepted"
  for:
  - evidence-1
  - what
- id: "accept"
  source: "0xc915be4674907da70301b93544edfc8b581f32c2"
  file: "src/contracts/accounts/AccountXCareModular.sol"
  line: 98
  has: "if (guardians[recovered]) {"
  says: "any guardian's signature is also accepted"
  for:
  - evidence-1
  - what
- id: "recover"
  source: "0xc915be4674907da70301b93544edfc8b581f32c2"
  file: "src/contracts/accounts/AccountXCareModular.sol"
  lines: [121, 123]
  has: "require(guardians[recovered], 'guardian signature not valid');"
  says: "recover takes one guardian's ECDSA signature"
  for:
  - evidence-1
- id: "rotate"
  source: "0xc915be4674907da70301b93544edfc8b581f32c2"
  file: "src/contracts/accounts/AccountXCareModular.sol"
  lines: [72, 74]
  has: "require(msg.sender == activeSigner, 'not signer');"
  says: "addGuardian is called directly by the active signer"
  for:
  - evidence-2
  - justification
  - action
- id: "remove"
  source: "0xc915be4674907da70301b93544edfc8b581f32c2"
  file: "src/contracts/accounts/AccountXCareModular.sol"
  lines: [78, 80]
  has: "guardians[guardian] = false;"
  says: "removeGuardian, gated the same way, removes a guardian"
  for:
  - evidence-2
  - justification
  - action
- id: "signer"
  call: "0x002d86112ceb467eaa7e2ec9dbec2c55feb419a4"
  fn: "activeSigner()(address)"
  is: "0x9cab6287b969a7167f42c9ff4a81717565212795"
  says: "the active signer at the block, which can replace guardians"
  for:
  - evidence-2
  - justification
  - action
- id: "g1"
  call: "0x002d86112ceb467eaa7e2ec9dbec2c55feb419a4"
  fn: "guardians(address)(bool)"
  args: ["0xefebac00e4a1f07e430a069542209881b1d443ba"]
  is: true
  says: "the first guardian is set"
  for:
  - evidence-2
  - what
- id: "deleg"
  code: "0x002d86112ceb467eaa7e2ec9dbec2c55feb419a4"
  is: "delegation"
  target: "0xc915be4674907da70301b93544edfc8b581f32c2"
  says: "the address is a user account delegated by EIP-7702 to the AccountXCareModular code"
  for:
  - notes
  - what
  - evidence-2
- id: "signercode"
  code: "0x9cab6287b969a7167f42c9ff4a81717565212795"
  is: "empty"
  says: "the active signer is a key with no code"
  for:
  - notes
  - what
  - evidence-2
- id: "g2"
  call: "0x002d86112ceb467eaa7e2ec9dbec2c55feb419a4"
  fn: "guardians(address)(bool)"
  args: ["0x4f070631a2c43787e1ccb8174148771fb42e3de5"]
  is: true
  says: "the second guardian is set"
  for:
  - notes
  - what
  - evidence-2
- id: "g2code"
  code: "0x4f070631a2c43787e1ccb8174148771fb42e3de5"
  is: "delegation"
  target: "0x9ae4367be2f8b4077c4e9fa59e324338188b1de3"
  says: "the second guardian holds an EIP-7702 delegation, which still signs under the change"
  for:
  - notes
  - what
  - evidence-2
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x002d86112ceb467eaa7e2ec9dbec2c55feb419a4"]
  is: "0"
  says: "the account holds no ETH at the block"
  for:
  - notes
  - what
  - evidence-2
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified code: 7702 account with a key signer and two guardians set, holds no ETH; owner changes its own code or keys; MEDIUM per step 3."
  claims: "e9c3c8ff021875e8ac0c0ab289b7ffa870a274c71eb5adb4a7ef6d98bda7589f"
related:
- contract-002d8611-rotate-signer-before-migrating
---

## What happens

This account accepts operations signed with ECDSA by its active signer or by either of two guardians, and one guardian's signature can name a new signer. A quantum attacker who derives any of these keys controls the account. It holds no ETH.

## Evidence

- [The account code](https://etherscan.io/address/0xc915be4674907da70301b93544edfc8b581f32c2#code) recovers with ECDSA and accepts the active signer or a guardian; one guardian's signature can replace the signer.
- [This account](https://etherscan.io/address/0x002d86112ceb467eaa7e2ec9dbec2c55feb419a4) has two guardians set, and its active signer can remove or add guardians.

## Reviewer notes

### Mechanism

recover (lines 105-128) recovers a personal-sign message 'Recover:' plus the new signer and, if the recovered address is a guardian, stores it as activeSigner. addGuardian and removeGuardian (lines 72-82) require msg.sender == activeSigner. Rated MEDIUM (exposure rubric, step 3): the account's owner has to change its own code or keys. At the block the address is a user account delegated by EIP-7702 to this code; the active signer is a key account without code, both guardians are set, and the account holds no ETH.

### Checks

- eth_getCode at block 26,700,000: 23 bytes (an EIP-7702 delegation to 0xc915be4674907da70301b93544edfc8b581f32c2)
- the delegate 0xc915be4674907da70301b93544edfc8b581f32c2 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x002d86112ceb467eaa7e2ec9dbec2c55feb419a4: not verified
- Sourcify for 0xc915be4674907da70301b93544edfc8b581f32c2: verified, name AccountXCareModular
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the delegation, the active signer, both guardians and the ETH held read at the block; MEDIUM kept (exposure rubric, step 3: the account's owner changes its own code or keys).