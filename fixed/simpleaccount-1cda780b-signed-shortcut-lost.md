---
id: simpleaccount-1cda780b-signed-shortcut-lost
format: 2
title: Owner whose account takes real code loses this wallet's signed operations
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1cda780b61d843c9029785f077ff0181387bc4af'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code
  proxy_of: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4b2e5b1a8936514bb3c371f7d05beac44438e941'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Before moving the owner's account to real code, switch to direct calls from the owner, or upgrade this account.
evidence_level: source
checks:
- id: impl
  storage: '0x1cda780b61d843c9029785f077ff0181387bc4af'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  says: the proxy runs SimpleAccount at 0x2842...9ec3
  for:
  - notes
- id: ecdsa
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  line: 77
  has: if (owner != ECDSA.recover(userOpHash, userOp.signature))
  says: a user operation is valid only if its ECDSA signature recovers to the owner
  for:
  - evidence-1
  - justification
  - what
- id: reqexec
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  line: 69
  has: require(msg.sender == address(entryPoint()) || msg.sender == owner
  says: execute accepts the EntryPoint or the owner as caller
  for:
  - evidence-2
  - what
- id: authup
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  lines:
  - 105
  - 108
  has: _onlyOwner();
  says: an upgrade needs the owner or the account itself as caller
  for:
  - action
- id: owner
  call: '0x1cda780b61d843c9029785f077ff0181387bc4af'
  fn: owner()(address)
  is: '0x4b2e5b1a8936514bb3c371f7d05beac44438e941'
  says: the account's owner
  for:
  - evidence-2
  - what
  - whose
- id: ownercode
  code: '0x4b2e5b1a8936514bb3c371f7d05beac44438e941'
  is: empty
  says: the owner has no code and no delegation
  for:
  - evidence-2
  - whose
- id: ownernonce
  nonce: '0x4b2e5b1a8936514bb3c371f7d05beac44438e941'
  is: 0
  says: the owner has sent no transaction itself
  for:
  - notes
- id: opnonce
  call: '0x1cda780b61d843c9029785f077ff0181387bc4af'
  fn: getNonce()(uint256)
  is: 1
  says: the EntryPoint has run one operation of this account
  for:
  - evidence-3
- id: no1271
  selector: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 function
  for:
  - evidence-1
  - what
- id: no1271old
  selector: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 function
  for:
  - evidence-1
  - what
- id: execowner
  call: '0x1cda780b61d843c9029785f077ff0181387bc4af'
  from: '0x4b2e5b1a8936514bb3c371f7d05beac44438e941'
  data: '0xb61d27f60000000000000000000000004b2e5b1a8936514bb3c371f7d05beac44438e941000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the owner calling execute directly succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execother
  call: '0x1cda780b61d843c9029785f077ff0181387bc4af'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xb61d27f60000000000000000000000004b2e5b1a8936514bb3c371f7d05beac44438e941000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: not Owner or EntryPoint
  says: any other caller is refused
  for:
  - evidence-2
- id: upgowner
  call: '0x1cda780b61d843c9029785f077ff0181387bc4af'
  from: '0x4b2e5b1a8936514bb3c371f7d05beac44438e941'
  data: '0x4f1ef28600000000000000000000000028426d752372d68d34340bd94390950dce3c9ec300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgother
  call: '0x1cda780b61d843c9029785f077ff0181387bc4af'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  data: '0x4f1ef28600000000000000000000000028426d752372d68d34340bd94390950dce3c9ec300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: only owner
  says: the EntryPoint cannot upgrade it directly
  for:
  - evidence-2
- id: init
  call: '0x1cda780b61d843c9029785f077ff0181387bc4af'
  fn: initialize(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x4b2e5b1a8936514bb3c371f7d05beac44438e941'
  reverts_with: '0xf92ee8a9'
  says: initialize, the only writer of the owner, is already used
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1cda780b61d843c9029785f077ff0181387bc4af'
  is: 0
  says: the account holds no ETH
  for:
  - evidence-3
- id: deposit
  call: '0x1cda780b61d843c9029785f077ff0181387bc4af'
  fn: getDeposit()(uint256)
  is: 0
  says: the account has no EntryPoint deposit
  for:
  - evidence-3
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0x1cda780b61d843c9029785f077ff0181387bc4af'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: "the account trusts EntryPoint v0.8"
  for: [what]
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
- who: r-1cda780b, the row's refuter
  date: 2026-12-10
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
    directly. Moved from signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL (PQ-19). It holds no ETH and
    no EntryPoint deposit; its EntryPoint nonce for key 0 is 1. The refuter agrees; no correction to the author''s
    draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the owner-only ECDSA recovery in _validateSignature, the owner direct execute and upgrade paths, the stored owner, the EntryPoint nonce and the balance. PQ-19 at INFORMATIONAL fits: only the signed path is lost if the owner account takes real code."
  claims: "02127ae5d397662aaffbf9977e023dfd6c1d3f2605cd97e62939bf6c8239a795"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "fdb84172dda308bb28af76609d95fc630946d114a09f155a5dd28fbf73ca9faa"
related: []
---

## What happens

This ERC-4337 account runs user operations only when an ECDSA signature recovers to its stored owner; the owner can also call it directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.8: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The [account code](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) accepts user operations only by ECDSA against the owner and has no ERC-1271 path.
- The [owner](https://etherscan.io/address/0x4b2e5b1a8936514bb3c371f7d05beac44438e941), a key without code, can call execute and upgradeToAndCall directly; besides it, only the EntryPoint may execute.
- The [account](https://etherscan.io/address/0x1cda780b61d843c9029785f077ff0181387bc4af) holds no ETH and no EntryPoint deposit at the block, and has run one signed operation.

## Reviewer notes

### Mechanism

EIP-1967 proxy (ParkERC1967Proxy, OpenZeppelin ERC1967Proxy) delegating to the verified SimpleAccount for EntryPoint v0.8 (0x4337084d...f108). validateUserOp, callable only from the EntryPoint, calls _validateSignature, which compares ECDSA.recover(userOpHash, signature) with the stored owner (SimpleAccount.sol line 77) and returns SIG_VALIDATION_FAILED on a mismatch. execute and executeBatch accept the EntryPoint or the owner as caller (line 69); upgradeToAndCall and withdrawDepositTo accept the owner or the account itself (line 49, lines 105-108). The owner check is a plain caller comparison, so an owner whose account takes real code still acts by direct call. The owner is written only by initialize, already used (reverts InvalidInitialization). No isValidSignature exists, so a signer with code is never asked through ERC-1271. Under EIP-8151 an owner with real code recovers nothing, every user operation fails validation; bundled and sponsored flows stop, direct control stays.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A rotation setter: SimpleAccount has none; the owner changes only through initialize, which reverts InvalidInitialization, or by an upgrade the owner calls. The row's old root issue (upgrade-only signer) is replaced by the signed-shortcut case because the owner's direct calls stay open.
- Ruled out: Locked funds: eth_call of execute and upgradeToAndCall from the owner succeed at the block, so nothing is locked if the owner migrates; the account holds no ETH and no EntryPoint deposit.
- Ruled out: Not in use: the proxy is initialized with an owner and its EntryPoint nonce is 1, so one signed operation has run.
- Ruled out: Key state: the owner has no code and no delegation, and has sent no transaction itself (nonce 0); it signs user operations.
- Ruled out: Breaks by itself: the recovery runs through OpenZeppelin ECDSA with all remaining gas; no replay of this account exists in the dossier. A tight signed verification gas limit would be a wallet software question, not shown here.
- Ruled out: Copies: the dossier lists no other addresses running this proxy's code.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.8 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
