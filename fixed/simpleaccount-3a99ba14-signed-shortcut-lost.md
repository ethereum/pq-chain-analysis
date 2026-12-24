---
id: simpleaccount-3a99ba14-signed-shortcut-lost
format: 2
title: Smart account owner loses signed operations once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a99ba1460efdb66dd43386a7041199b855a286c'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code
  proxy_of: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3037a32fc79ee1ad1f590c9204108a2347468822'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Before moving the owner key's account to real code, send its calls to execute directly or upgrade to a signer
  that still works.
evidence_level: source
checks:
- id: recover
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  line: 77
  has: if (owner != ECDSA.recover(userOpHash, userOp.signature))
  says: a user operation counts only when the ECDSA-recovered address equals the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  line: 69
  has: require(msg.sender == address(entryPoint()) || msg.sender == owner
  says: execute and executeBatch accept a direct call from the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  lines:
  - 105
  - 108
  has: _onlyOwner();
  says: the owner or the account itself authorises an upgrade
  for:
  - action
- id: owner
  call: '0x3a99ba1460efdb66dd43386a7041199b855a286c'
  fn: owner()(address)
  is: '0x3037a32fc79ee1ad1f590c9204108a2347468822'
  says: the account's stored owner at the block
  for:
  - action
  - what
  - whose
- id: ownercode
  code: '0x3037a32fc79ee1ad1f590c9204108a2347468822'
  is: empty
  says: the owner is an account without code at the block
  for:
  - whose
- id: entrypoint
  call: '0x3a99ba1460efdb66dd43386a7041199b855a286c'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the account trusts the EntryPoint v0.8 for signed operations
  for:
  - what
- id: impl
  storage: '0x3a99ba1460efdb66dd43386a7041199b855a286c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000028426d752372d68d34340bd94390950dce3c9ec3'
  says: the proxy runs the SimpleAccount implementation
  for:
  - evidence-1
  - evidence-2
- id: epnonce
  call: '0x3a99ba1460efdb66dd43386a7041199b855a286c'
  fn: getNonce()(uint256)
  is: '1'
  says: one signed operation has run through the entry point
  for:
  - notes
- id: init
  storage: '0x3a99ba1460efdb66dd43386a7041199b855a286c'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the account is initialized
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3a99ba1460efdb66dd43386a7041199b855a286c'
  is: '0'
  says: the account holds no ETH at the block
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.8 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-3a99ba14, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A SimpleAccount v0.8 proxy (not the family''s parent): user operations run only when ECDSA recovers
    the owner, which has no code and nonce 0, with no ERC-1271 path; the owner can still call execute and upgrade
    directly. Moved from signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL (PQ-19). It holds 0 ETH and
    its EntryPoint nonce is 1; project left empty. The refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the owner-only ECDSA recovery in _validateSignature, the owner's direct execute and upgrade paths, the stored owner and the balance. PQ-19 at INFORMATIONAL fits: only the signed path is lost if the owner's account takes real code."
  claims: "ee5cb9e2c7e8bd15f1ac71a6f5a09614db7086025e6ff8c7c38cb4e08eb01c64"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "3bfd37be4100b02609937c35c9a47e18a85e847d63c91f3145c70fd4aca664b4"
related: []
---

## What happens

This smart account runs operations sent through the ERC-4337 entry point only with an ECDSA signature of its stored owner, who can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.8: its wallet runs first and vouches.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) accepts an operation only when the recovered address equals the stored owner.
- [_requireForExecute](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) also lets the owner call execute directly, without a signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot points to SimpleAccount (EntryPoint v0.8, 0x4337084d...). validateUserOp (BaseAccount, lines 80-89) is callable only by the entry point and calls _validateSignature (SimpleAccount line 77), which compares ECDSA.recover(userOpHash, signature) with the stored owner 0x3037a32f..., an EOA without code at the block. execute and executeBatch accept the entry point or the owner as msg.sender (line 69). The owner is set once in initialize (initialized, version 1) and only an upgrade, authorised by the owner or the account itself (lines 105-108, 49), can change the logic or the owner. Under EIP-8151 an owner whose account takes real code no longer recovers, so user operations fail validation, while direct calls from the owner still pass.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rated issue: nothing fails with nobody migrating; the recovery is through OpenZeppelin ECDSA with all gas forwarded, and no real transaction of this account is in the dossier.
- Ruled out: an ERC-1271 or code-size branch for an owner with code: _validateSignature has none (line 77).
- Ruled out: a locked account: the owner can call execute and executeBatch directly (line 69), so the act stays open by a direct call; this is a signed shortcut, not a key only an upgrade can replace.
- Ruled out: an unused address: the account is initialized (slot 0xf0c57e16... is 1) and its entry point nonce is 1, so one signed operation ran; it holds no ETH at the block.
- Ruled out: an unset or migrated key: owner() is 0x3037a32f..., which has no code at the block.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.8 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
