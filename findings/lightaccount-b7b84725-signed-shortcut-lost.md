---
id: lightaccount-b7b84725-signed-shortcut-lost
format: 2
title: LightAccount owner loses signed user operations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code that cannot sign as a contract; execute still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7b84725790b8a179bb310aa51548ed2e6872af7'
  name: LightAccount
  code: verified
  code_url: https://etherscan.io/address/0x2c53d0bd33a60db8881c7b049df6fd762a1f059c#code
  proxy_of: '0x2c53d0bd33a60db8881c7b049df6fd762a1f059c'
  copies: 4
  family: e6aa3f411cd2cd242d8912689ac15080
  upgradeable: 'yes'
  admin: '0x96942125fc0f8831399c622e7df0e1cf08d5e154'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2669
impact: liveness
action: Before the owner's account takes real code, make sure it can call execute directly or answer ERC-1271, or
  transfer ownership.
evidence_level: source
checks:
- id: impl
  storage: '0xb7b84725790b8a179bb310aa51548ed2e6872af7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002c53d0bd33a60db8881c7b049df6fd762a1f059c'
  says: the proxy runs the verified LightAccount implementation, at the EIP-1967 slot
  for:
  - notes
- id: ep
  call: '0xb7b84725790b8a179bb310aa51548ed2e6872af7'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the EntryPoint the wallet trusts
  for:
  - evidence-3
- id: owner
  call: '0xb7b84725790b8a179bb310aa51548ed2e6872af7'
  fn: owner()(address)
  is: '0x96942125fc0f8831399c622e7df0e1cf08d5e154'
  says: the wallet's owner
  for:
  - what
  - whose
- id: owner-code
  code: '0x96942125fc0f8831399c622e7df0e1cf08d5e154'
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x96942125fc0f8831399c622e7df0e1cf08d5e154'
  is: 0
  says: the owner has never sent a transaction itself
  for:
  - notes
- id: recover
  source: '0x2c53d0bd33a60db8881c7b049df6fd762a1f059c'
  file: src/LightAccount.sol
  lines:
  - 121
  - 132
  has: uint8 signatureType = uint8(userOp.signature[0]);
  says: a user operation reads a type byte that selects ECDSA (type EOA) or ERC-1271 (type CONTRACT) against the
    owner; other types revert
  for:
  - evidence-1
  - justification
  - what
- id: recover-eoa
  source: '0x2c53d0bd33a60db8881c7b049df6fd762a1f059c'
  file: src/LightAccount.sol
  lines:
  - 141
  - 142
  has: address recovered = digest.recover(signature);
  says: the EOA branch recovers by ECDSA and compares with owner()
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0x2c53d0bd33a60db8881c7b049df6fd762a1f059c'
  file: src/LightAccount.sol
  line: 150
  has: return SignatureChecker.isValidERC1271SignatureNow(owner(), digest, signature);
  says: the CONTRACT branch asks the owner through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: exec-src
  source: '0x2c53d0bd33a60db8881c7b049df6fd762a1f059c'
  file: src/common/BaseLightAccount.sol
  line: 178
  has: if (msg.sender != address(entryPoint()) && msg.sender != address(this) && !_isFromOwner()) {
  says: execute and the other protected functions admit the EntryPoint, the account itself, or a direct call from
    the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: isfromowner
  source: '0x2c53d0bd33a60db8881c7b049df6fd762a1f059c'
  file: src/LightAccount.sol
  line: 191
  has: return msg.sender == owner();
  says: a direct call needs only the owner's address as caller
  for:
  - action
  - evidence-2
  - what
- id: upg-src
  source: '0x2c53d0bd33a60db8881c7b049df6fd762a1f059c'
  file: src/common/BaseLightAccount.sol
  line: 214
  has: function _authorizeUpgrade(address newImplementation) internal view override onlyAuthorized {
  says: an upgrade has the same gate as execute
  for:
  - evidence-2
- id: transfer
  source: '0x2c53d0bd33a60db8881c7b049df6fd762a1f059c'
  file: src/LightAccount.sol
  line: 82
  has: function transferOwnership(address newOwner) external virtual onlyAuthorized {
  says: ownership can be transferred through the same gate
  for:
  - action
- id: exec-owner
  call: '0xb7b84725790b8a179bb310aa51548ed2e6872af7'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x96942125fc0f8831399c622e7df0e1cf08d5e154'
  is: 0x
  says: the owner can call execute directly with no signature
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: '0xb7b84725790b8a179bb310aa51548ed2e6872af7'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another address cannot call execute
  for:
  - evidence-2
- id: init
  call: '0xb7b84725790b8a179bb310aa51548ed2e6872af7'
  fn: initialize(address)
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: initialize cannot set another owner
  for:
  - notes
- id: use-tx
  tx: '0x7c68009323272713aa7e9a8bd5a64733131f4e26d1a0cf5b0a8b1bf6a5554b6b'
  to: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  ok: true
  says: a handleOps transaction with one user operation of this wallet, signed with type EOA, succeeded
  for:
  - evidence-3
- id: replay-today
  replay: '0xf191a0de16b67fb774b33c751e42cda1cc6c0f3c5413dd92f53cac303337ed8d'
  run: today
  ok: true
  says: a real handleOps with one operation of this wallet runs today
  for:
  - what
- id: replay-8151
  replay: '0xf191a0de16b67fb774b33c751e42cda1cc6c0f3c5413dd92f53cac303337ed8d'
  run: eip8151
  ok: true
  says: the same transaction runs under EIP-8151 with nobody migrating
  for:
  - notes
- id: replay-code
  replay: '0xf191a0de16b67fb774b33c751e42cda1cc6c0f3c5413dd92f53cac303337ed8d'
  run: eip8151_signer_code
  ok: false
  says: it reverts under EIP-8151 with real code at the owner
  for:
  - what
- id: replay-delegated
  replay: '0xf191a0de16b67fb774b33c751e42cda1cc6c0f3c5413dd92f53cac303337ed8d'
  run: eip8151_signer_delegated
  ok: true
  says: it still runs when the owner holds an EIP-7702 delegation
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-b7b84725, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: LightAccount wallet (verified): user operations need the owner''s ECDSA signature (or ERC-1271 when
    the type byte asks for it), while the owner, an account with no code (nonce 0), calls execute, transferOwnership
    and upgradeToAndCall directly (lines 178 and 191, and owner eth_calls). Moved from PQ-17 rotate-signer-before-migrating
    to PQ-19 signed-shortcut-lost, INFORMATIONAL, as the filed LightAccount card 0x8cb02411: only the owner moving
    its account to real code loses signed user operations, and its direct calls stay. The replay of tx 0xf191 passes
    under EIP-8151 and with a delegation, failing only with real code at the owner. Holds 0 ETH, no EntryPoint deposit.
    Refuter agrees; its note that isValidSignature also rests on the owner''s key changes no claim.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verified LightAccount: signed user ops need owner ECDSA, owner direct calls checked by eth_call; replays from the study record"
  claims: "ce2c3da3eee3c35e0cbd412d6a8dcc5849d0cf30fb2c5074b3350ed3b7ce679e"
related: []
---

## What happens

This LightAccount wallet runs user operations its owner, a plain address, signs with ECDSA, or as a contract through ERC-1271. If the owner's account takes real code that does not answer ERC-1271, those operations fail; the owner can still call execute directly. An EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x2c53d0bd33a60db8881c7b049df6fd762a1f059c#code) reads a type byte and needs ECDSA or ERC-1271 against the stored owner.
- [execute](https://etherscan.io/address/0x2c53d0bd33a60db8881c7b049df6fd762a1f059c#code) also accepts a direct call from the owner, with no signature; the owner can upgrade the wallet the same way.
- The EntryPoint ran a [user operation](https://etherscan.io/tx/0x7c68009323272713aa7e9a8bd5a64733131f4e26d1a0cf5b0a8b1bf6a5554b6b) for this wallet that its owner signed with ECDSA.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of LightAccount 0x2c53d0bd33a60db8881c7b049df6fd762a1f059c (EntryPoint 0x4337084d9e255ff0702461cf8895ce9e3b5ff108), initialized with owner 0x96942125fc0f8831399c622e7df0e1cf08d5e154, a plain address with nonce 0. _validateSignature (LightAccount.sol lines 115-133) reads signature[0]: type EOA recovers the digest by ECDSA and compares it with owner() (line 141-142); type CONTRACT asks owner() through ERC-1271 (line 150); any other type reverts. isValidSignature uses the same two branches (lines 157-176). execute, executeBatch, performCreate, withdrawDepositTo, transferOwnership (line 82) and the UUPS upgrade (_authorizeUpgrade, BaseLightAccount.sol line 214) are gated by _onlyAuthorized (line 178), which admits the EntryPoint, the account itself, or msg.sender == owner() (LightAccount.sol line 191), with no signature. So an owner whose account takes real code loses the ECDSA user-operation path (and ECDSA isValidSignature), keeps the ERC-1271 type if its code implements it, and keeps every act by a direct call. A replay of a real single-operation handleOps for this wallet succeeds today and under EIP-8151, and reverts with code at the owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a key the wallet refuses until it is replaced (the row's old root issue): the owner keeps every act, upgrade and ownership transfer included, by a direct call, so this is a lost signed shortcut.
- Ruled out: a break with nobody migrating: the replay under EIP-8151 alone succeeds, and the recovery is reached through the ECDSA library with all gas forwarded.
- Ruled out: an unset or replaceable owner: owner() is non-zero and initialize reverts as already initialized.
- Ruled out: an unused wallet: the EntryPoint ran a user operation for it in the cited transaction, and the dossier counts 2,669 transactions calling it in the 90 days to the block.
- Ruled out: other copies of this code (4 addresses in the family): not read here; this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
