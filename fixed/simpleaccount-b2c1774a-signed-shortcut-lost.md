---
id: simpleaccount-b2c1774a-signed-shortcut-lost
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
  address: '0xb2c1774a74a9b41ac9187aacf79a430509d1ac6a'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code
  proxy_of: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  copies: 1
  upgradeable: 'yes'
  admin: '0x56bbe50e229b8591eccf49461889056869710289'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Before moving the owner key's account to real code, call execute directly or upgrade to logic with a signer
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
  - evidence-2
- id: no1271
  selector: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: owner
  call: '0xb2c1774a74a9b41ac9187aacf79a430509d1ac6a'
  fn: owner()(address)
  is: '0x56bbe50e229b8591eccf49461889056869710289'
  says: the account's stored owner at the block
  for:
  - what
  - whose
- id: ownercode
  code: '0x56bbe50e229b8591eccf49461889056869710289'
  is: empty
  says: the owner is an account without code at the block
  for:
  - whose
- id: ownernonce
  nonce: '0x56bbe50e229b8591eccf49461889056869710289'
  is: 0
  says: the owner has never sent a transaction
  for:
  - notes
- id: entrypoint
  call: '0xb2c1774a74a9b41ac9187aacf79a430509d1ac6a'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the account trusts the EntryPoint v0.8 for signed operations
  for:
  - what
- id: impl
  storage: '0xb2c1774a74a9b41ac9187aacf79a430509d1ac6a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000028426d752372d68d34340bd94390950dce3c9ec3'
  says: the proxy runs the SimpleAccount implementation
  for:
  - evidence-1
  - what
- id: init
  storage: '0xb2c1774a74a9b41ac9187aacf79a430509d1ac6a'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the account is initialized
  for:
  - notes
- id: epnonce
  call: '0xb2c1774a74a9b41ac9187aacf79a430509d1ac6a'
  fn: getNonce()(uint256)
  is: '0'
  says: no signed operation has run through the entry point
  for:
  - notes
- id: deposit
  call: '0xb2c1774a74a9b41ac9187aacf79a430509d1ac6a'
  fn: getDeposit()(uint256)
  is: '48991525912094'
  says: the account's deposit at the entry point
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb2c1774a74a9b41ac9187aacf79a430509d1ac6a'
  is: '0'
  says: the account holds no ETH at the block
  for:
  - notes
- id: exec-owner
  call: '0xb2c1774a74a9b41ac9187aacf79a430509d1ac6a'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x56bbe50e229b8591eccf49461889056869710289'
  is: 0x
  says: the owner can call execute directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0xb2c1774a74a9b41ac9187aacf79a430509d1ac6a'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: another address cannot call execute
  for:
  - evidence-2
- id: upg-owner
  call: '0xb2c1774a74a9b41ac9187aacf79a430509d1ac6a'
  data: '0x4f1ef28600000000000000000000000028426d752372d68d34340bd94390950dce3c9ec300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x56bbe50e229b8591eccf49461889056869710289'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - evidence-2
  - what
- id: upg-other
  call: '0xb2c1774a74a9b41ac9187aacf79a430509d1ac6a'
  data: '0x4f1ef28600000000000000000000000028426d752372d68d34340bd94390950dce3c9ec300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: another address cannot upgrade the account
  for:
  - evidence-2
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
- who: r-b2c1774a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A SimpleAccount v0.8 proxy (not the family''s parent): user operations run only when ECDSA recovers
    the owner, which has no code and nonce 0, with no ERC-1271 path; the owner can still call execute and upgradeToAndCall
    directly, and other callers are refused. Moved from signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL
    (PQ-19). It holds no ETH; no user operation has run (nonce 0); project left empty. The refuter agrees; no correction
    to the author''s draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the owner-only ECDSA recovery in _validateSignature, the owner direct execute and upgrade paths with other callers refused, the stored owner and the balance. PQ-19 at INFORMATIONAL fits: only the signed path is lost if the owner account takes real code."
  claims: "0d4ddd24ede3efb51524a14ba09fa934362cd7b34d565bf9f9298c5472448bbc"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "c013a04f523c529ba54423b70aa5bf1afa9d756c97740b241f6e820f5684833f"
related: []
---

## What happens

This smart account runs operations sent through the ERC-4337 entry point only with an ECDSA signature of its stored owner, who can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.8: its wallet runs first and vouches.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) accepts an operation only when the recovered address equals the stored owner; there is no ERC-1271 branch.
- [_requireForExecute](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) also lets the owner call execute directly, and only the owner or the account itself can upgrade.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot points to SimpleAccount 0x28426d75 (EntryPoint v0.8, 0x4337084d...). validateUserOp (BaseAccount, lines 80-89) is callable only by the entry point and calls _validateSignature (SimpleAccount line 77), which compares ECDSA.recover(userOpHash, signature) with the stored owner 0x56bbe50e..., an address without code and with nonce 0 at the block. The recovery forwards all gas. execute and executeBatch accept the entry point or the owner as msg.sender (line 69). The owner is written only by initialize (lines 58-65), and the account is already initialized; only an upgrade, authorised by the owner or the account itself (lines 105-108, 49), can change the logic or the owner. Under EIP-8151 an owner whose account takes real code no longer recovers, so user operations fail validation, while direct calls from the owner still pass.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for an owner with code: _validateSignature has none (line 77) and the implementation has no isValidSignature(bytes32,bytes) selector.
- Ruled out: a key only an upgrade can replace, as the row claimed: the owner keeps every act by direct call (execute, executeBatch, upgradeToAndCall), so this is a lost signed path, not a locked account.
- Ruled out: an uninitialized proxy: the initializable slot is 1 and owner() is set; initialize cannot set another owner.
- Ruled out: a break with nobody migrating: OpenZeppelin ECDSA forwards all gas to the precompile; the dossier lists no transaction or replay for this address.
- Ruled out: activity: the entry point nonce of the account is 0, so no user operation has run through it; the account holds no ETH and a deposit of 48,991,525,912,094 wei at the entry point.
- Ruled out: copies: the dossier lists none; other proxies of the same implementation are their own rows.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.8 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
