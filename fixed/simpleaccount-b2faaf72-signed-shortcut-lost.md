---
id: simpleaccount-b2faaf72-signed-shortcut-lost
format: 2
title: Smart account owner loses signed operations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2faaf72b3863da899cbed83b03ebcb361280379'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code
  proxy_of: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe0f93e195f54a3c367b9a15127a592dc3dd7d914'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call execute directly from the owner account, or upgrade to logic with another signer, before giving that
  account real code.
evidence_level: source
checks:
- id: impl
  storage: '0xb2faaf72b3863da899cbed83b03ebcb361280379'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000028426d752372d68d34340bd94390950dce3c9ec3'
  says: the proxy runs the verified SimpleAccount implementation
  for:
  - what
- id: recover
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  lines:
  - 73
  - 80
  has: if (owner != ECDSA.recover(userOpHash, userOp.signature))
  says: a user operation is valid only if ECDSA recovers the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: validate
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/core/BaseAccount.sol
  lines:
  - 80
  - 89
  has: validationData = _validateSignature(userOp, userOpHash);
  says: validateUserOp checks the signature through _validateSignature
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: exec-src
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  line: 69
  has: 'require(msg.sender == address(entryPoint()) || msg.sender == owner, "account: not Owner or EntryPoint");'
  says: execute and executeBatch accept the EntryPoint or a direct call from the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upg-src
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  lines:
  - 47
  - 50
  has: require(msg.sender == owner || msg.sender == address(this), "only owner");
  says: _onlyOwner admits the owner or the account itself; _authorizeUpgrade uses it
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xb2faaf72b3863da899cbed83b03ebcb361280379'
  fn: owner()(address)
  is: '0xe0f93e195f54a3c367b9a15127a592dc3dd7d914'
  says: the account's owner at the block
  for:
  - what
  - whose
- id: owner-code
  code: '0xe0f93e195f54a3c367b9a15127a592dc3dd7d914'
  is: empty
  says: the owner is a plain address
  for:
  - what
  - whose
- id: owner-nonce
  nonce: '0xe0f93e195f54a3c367b9a15127a592dc3dd7d914'
  is: 0
  says: the owner has never sent a transaction
  for:
  - notes
- id: ep
  call: '0xb2faaf72b3863da899cbed83b03ebcb361280379'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the account uses the ERC-4337 v0.8 entry point
  for:
  - what
- id: exec-owner
  call: '0xb2faaf72b3863da899cbed83b03ebcb361280379'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xe0f93e195f54a3c367b9a15127a592dc3dd7d914'
  is: 0x
  says: the owner can call execute directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0xb2faaf72b3863da899cbed83b03ebcb361280379'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: another address cannot call execute
  for:
  - evidence-2
- id: upg-owner
  call: '0xb2faaf72b3863da899cbed83b03ebcb361280379'
  data: '0x4f1ef28600000000000000000000000028426d752372d68d34340bd94390950dce3c9ec300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0xe0f93e195f54a3c367b9a15127a592dc3dd7d914'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - evidence-2
  - what
- id: upg-other
  call: '0xb2faaf72b3863da899cbed83b03ebcb361280379'
  data: '0x4f1ef28600000000000000000000000028426d752372d68d34340bd94390950dce3c9ec300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: another address cannot upgrade the account
  for:
  - evidence-2
- id: init
  call: '0xb2faaf72b3863da899cbed83b03ebcb361280379'
  data: '0xc4d66de8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xf92ee8a9'
  says: initialize cannot set another owner
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb2faaf72b3863da899cbed83b03ebcb361280379'
  is: 0
  says: the account holds no ETH
  for:
  - evidence-3
- id: deposit
  call: '0xb2faaf72b3863da899cbed83b03ebcb361280379'
  fn: getDeposit()(uint256)
  is: 0
  says: nothing is deposited for the account at the entry point
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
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
- who: r-b2faaf72, the row's refuter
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
    the owner, a plain address with nonce 0, with no ERC-1271 path; the owner can still call execute and upgradeToAndCall
    directly, and other callers are refused. Moved from signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL
    (PQ-19). It holds no ETH and no EntryPoint deposit; project left empty. The refuter agrees; no correction to
    the author''s draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the owner-only ECDSA recovery in _validateSignature, the owner direct execute and upgrade paths, the stored owner, the balance and the deposit. PQ-19 at INFORMATIONAL fits: only the signed path is lost if the owner account takes real code."
  claims: "e46e29775c7b5dec050cae4934bf1e030b7b02b4109a450f29cc2aa2bb56fb2b"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "22c161099690733a17f26caced2c5463c6275df720e28ed8397f98741ac1632d"
related: []
---

## What happens

This SimpleAccount accepts a user operation only if ECDSA recovers its owner; it has no ERC-1271 path, and the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.8: its wallet runs first and vouches.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) accepts a user operation only if ECDSA recovers the stored owner.
- [execute](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) also accepts a direct call from the owner; only the owner or the account itself can upgrade.
- The [account](https://etherscan.io/address/0xb2faaf72b3863da899cbed83b03ebcb361280379) holds no ETH and has nothing deposited at the entry point.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot points to SimpleAccount 0x2842...9ec3 (EntryPoint v0.8 0x4337...f108). validateUserOp (BaseAccount, line 86) calls _validateSignature (SimpleAccount, lines 73-80), which compares the stored owner with OpenZeppelin ECDSA.recover of the user operation hash; the recovery forwards all gas and there is no ERC-1271 branch. owner is written only by initialize (lines 58-65), which reverts with InvalidInitialization at the block. execute and executeBatch pass _requireForExecute (line 69), which accepts the EntryPoint or msg.sender == owner; _authorizeUpgrade (lines 105-108) uses _onlyOwner (line 49): the owner or the account itself. The owner 0xe0f9...d914 has no code and nonce 0 at the block: it has never sent a transaction and is presumed live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only (the row's old issue): the owner does not lose control when its account takes real code, since execute and upgradeToAndCall accept a direct call from the owner (eth_call from the owner returns at the block); the act stays open by a direct call, so this is a lost signed path.
- Ruled out: an ERC-1271 path: the implementation's code has no isValidSignature(bytes32,bytes) selector, and _validateSignature asks no account.
- Ruled out: a setter for the owner: none; initialize reverts as already initialized at the block.
- Ruled out: a break with nobody migrating: ECDSA.recover forwards all gas; the dossier has no replay or recovery leads for this address, so no run is cited.
- Ruled out: an unused implementation: this address is a proxy with its own initialized owner, not the implementation; the dossier lists no copies.
- Ruled out: a project name: the proxy's verified source sits in a ParkToken project, but nothing on chain ties the account to a team, so no project is set.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.8 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
