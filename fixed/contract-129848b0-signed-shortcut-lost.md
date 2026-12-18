---
id: contract-129848b0-signed-shortcut-lost
format: 2
title: Listing signer's signed orders stop counting if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the listing signer's account takes real code; the owner can still approve orders or
  set a new signer.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x129848b0c45cba2332321cf6bd930b5313e64388'
  code: bytecode
  code_url: https://etherscan.io/address/0x129848b0c45cba2332321cf6bd930b5313e64388#code
  proxy_of: '0x98874e981a1bc13c3946d8164486643042a1c4b8'
  copies: 247
  family: f6adb0e04f92426dab9f568ca5ca52d6
  upgradeable: 'no'
  admin: '0x4151871acbe6401ede54310140843665988cbb35'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new listing signer with setListingSigner, or approve orders through the controller, before the signer's
  account takes real code.
evidence_level: bytecode
checks:
- id: clone-of
  bytecode: '0x129848b0c45cba2332321cf6bd930b5313e64388'
  has: 7398874e981a1bc13c3946d8164486643042a1c4b85af4
  says: the address delegates every call to the implementation 0x9887…c4b8 (EIP-1167 clone)
  for:
  - what
- id: clone-owner
  call: '0x129848b0c45cba2332321cf6bd930b5313e64388'
  fn: owner()(address)
  is: '0x4151871acbe6401ede54310140843665988cbb35'
  says: the clone's owner is the controller contract
  for:
  - notes
- id: clone-index
  call: '0x4151871acbe6401ede54310140843665988cbb35'
  fn: cloneAt(uint256)(address)
  args:
  - 4
  is: '0x129848b0c45cba2332321cf6bd930b5313e64388'
  says: the controller lists this address as its clone number 4
  for:
  - notes
- id: approved-hash
  bytecode: '0x98874e981a1bc13c3946d8164486643042a1c4b8'
  has: 5460ff16156105025750630b135d3f60e11b6105e3565b604182
  says: isValidSignature returns 0x1626ba7e when the hash is set in the approved map, else requires a 65-byte signature
  for:
  - evidence-1
  - what
- id: listing-signer-read
  bytecode: '0x98874e981a1bc13c3946d8164486643042a1c4b8'
  has: 4151871acbe6401ede54310140843665988cbb356001600160a01b031663e65194326040518163ffffffff1660e01b8152600401602060405180830381865afa
  says: it reads listingSigner() (0xe6519432) from the controller fixed in the code, forwarding all gas
  for:
  - evidence-1
  - what
- id: recover-compare
  bytecode: '0x98874e981a1bc13c3946d8164486643042a1c4b8'
  has: 01600160a01b038116158015906105c15750806001600160a01b03166105b68686866108ba565b6001600160a01b0316145b156105d65750630b135d3f60e11b
  says: it returns 0x1626ba7e only when the listing signer is non-zero and equals the address the recovery returns
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-call
  bytecode: '0x98874e981a1bc13c3946d8164486643042a1c4b8'
  has: 606081018490526080810183905260019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to precompile 0x01 with all remaining gas
  for:
  - notes
- id: rejects-other
  call: '0x129848b0c45cba2332321cf6bd930b5313e64388'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333331b'
  is: '0xffffffff'
  says: a signature that does not recover to the listing signer is refused
  for:
  - notes
- id: approve-guard
  call: '0x129848b0c45cba2332321cf6bd930b5313e64388'
  data: '0xf115b1c12222222222222222222222222222222222222222222222222222222222222222'
  from: '0xfe191a3054ec412201c6506826254fbf9ba125f6'
  reverts_with: '0x82b42900'
  says: approveOrder on the clone refuses any caller but the controller, even its owner
  for:
  - what
- id: approve-by-controller
  call: '0x129848b0c45cba2332321cf6bd930b5313e64388'
  data: '0xf115b1c12222222222222222222222222222222222222222222222222222222222222222'
  from: '0x4151871acbe6401ede54310140843665988cbb35'
  is: ''
  says: approveOrder succeeds when the controller calls it
  for:
  - notes
- id: owner-approves
  call: '0x4151871acbe6401ede54310140843665988cbb35'
  data: '0x24881008000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000129848b0c45cba2332321cf6bd930b5313e6438800000000000000000000000000000000000000000000000000000000000000012222222222222222222222222222222222222222222222222222222222222222'
  from: '0xfe191a3054ec412201c6506826254fbf9ba125f6'
  is: ''
  says: the controller's owner approves an order hash on this clone by a direct call, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: controller-calls-approve
  bytecode: '0x4151871acbe6401ede54310140843665988cbb35'
  has: 63f115b1c1
  says: the controller's code calls approveOrder (0xf115b1c1) on its clones
  for:
  - notes
- id: owner-sets
  call: '0x4151871acbe6401ede54310140843665988cbb35'
  data: '0xca0776b60000000000000000000000001111111111111111111111111111111111111111'
  from: '0xfe191a3054ec412201c6506826254fbf9ba125f6'
  is: ''
  says: setListingSigner succeeds when the owner calls it
  for:
  - action
  - evidence-2
  - justification
- id: other-cannot-set
  call: '0x4151871acbe6401ede54310140843665988cbb35'
  data: '0xca0776b60000000000000000000000001111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x82b42900'
  says: setListingSigner refuses another caller
  for:
  - evidence-2
- id: signer-is-owner
  call: '0x4151871acbe6401ede54310140843665988cbb35'
  fn: listingSigner()(address)
  is: '0xfe191a3054ec412201c6506826254fbf9ba125f6'
  says: the listing signer at the block is the controller's owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: controller-owner
  call: '0x4151871acbe6401ede54310140843665988cbb35'
  fn: owner()(address)
  is: '0xfe191a3054ec412201c6506826254fbf9ba125f6'
  says: the controller's owner is 0xfE19…25f6
  for:
  - notes
- id: owner-eoa
  code: '0xfe191a3054ec412201c6506826254fbf9ba125f6'
  is: empty
  says: the owner and listing signer has no code at the block
  for:
  - evidence-2
- id: owner-live
  nonce: '0xfe191a3054ec412201c6506826254fbf9ba125f6'
  is: 155
  says: the owner key has sent 155 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-129848b0, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Wallet clone (number 4 of the controller''s 45). It accepts an order hash if the controller approved
    it, or if the controller''s listing signer signed it with plain ecrecover. If that signer''s account takes real
    code, the signature stops counting, but the controller''s owner (no code, 155 transactions) can still approve
    the hash directly or set a new signer. So it is PQ-19 signed-shortcut-lost, INFORMATIONAL, not a fixed signer.
    The refuter agreed and noted whose is empty; the code suggests the money is the operator''s, but no check backs
    that, so it stays empty. The card is a candidate on unverified bytecode.'
- who: "reader-17"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature accepts an approved hash or an ecrecover match to listingSigner (bytecode checks); owner-approves and owner-sets show the direct path left at the block"
  claims: "71c952e011a8d7a03b4a311cd55bb09f8cee010d6792fb88bc5e03110de2ce78"
related: []
---

## What happens

This wallet accepts an order hash if its controller approved it or the controller's listing signer signed it with ECDSA. If the signer's account takes real code, its signatures stop counting (an EIP-7702 delegation still works); the owner can still approve hashes directly.

## Evidence

- Its [code](https://etherscan.io/address/0x98874e981a1bc13c3946d8164486643042a1c4b8#code) answers isValidSignature for an approved hash, or when ecrecover returns the controller's listingSigner().
- The [controller](https://etherscan.io/address/0x4151871acbe6401ede54310140843665988cbb35#code)'s owner, an account without code, can replace the listing signer and approve order hashes on this wallet.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of 0x9887…c4b8, deployed by the controller 0x4151…bb35 (cloneAt(4)); owner() is the controller. isValidSignature(bytes32,bytes) first reads an approved-hash map and returns 0x1626ba7e when the hash is set. Otherwise, for a 65-byte signature, it reads listingSigner() from the controller (address fixed in the code), requires it non-zero, recovers the signer through the ecrecover precompile with all remaining gas, and returns 0x1626ba7e only if the two are equal; else 0xffffffff. approveOrder(bytes32) sets the approved-hash map and accepts only the controller as caller. The controller's function 0x24881008(address[],bytes32[]) calls approveOrder on the listed clones for its owner (or operator); setListingSigner(address) replaces the listing signer for the owner. At the block listingSigner(), operator() and the owner are all 0xfE19…25f6, an account without code (nonce 155).

### Checks

- Header facts: this address alone, at block 26,438,999; 247 addresses run this code.
- Ruled out: a gas amount fixed in the code: both STATICCALLs on the path forward all remaining gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path for a listing signer with code: the recovered address is only compared with listingSigner(); the direct approval through the controller is the alternative.
- Ruled out: a key fixed in code (the row's root issue): the listing signer is stored on the controller and the owner replaces it with setListingSigner; and since the same order hash can be approved by a direct call, the notice is a lost signed shortcut, not a stuck signer.
- Ruled out: not in use: the controller still lists this clone (cloneAt(4) of 45) and its owner key is live; the earlier removal did not show the path closed. What the clone holds beyond ETH and priced tokens (NFTs) was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
