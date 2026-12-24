---
id: minimalaccount-41082c3f-7702-own-key-only
format: 2
title: Account locks its funds if it takes its MinimalAccount logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41082c3f9fd0a02c76272615a390e77738e53b7d'
  name: MinimalAccount
  code: verified
  code_url: https://etherscan.io/address/0xbac7e770af15d130cd72838ff386f14fbf3e9a3d#code
  copies: 4
  family: '0xcf3a0fc35d6af8888e8259649d5dfdaa4aa6c4668c842874bc3b768ac72d6ec9'
value:
  usd: 3
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Keep this account's EIP-7702 delegation, or move to logic with another key, before the account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0x41082c3f9fd0a02c76272615a390e77738e53b7d'
  is: delegation
  target: '0xbac7e770af15d130cd72838ff386f14fbf3e9a3d'
  bytes: 23
  says: the account's code is an EIP-7702 delegation to the verified MinimalAccount logic
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x41082c3f9fd0a02c76272615a390e77738e53b7d'
  is: 1
  says: 'the account has nonce 1: an EOA account'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x41082c3f9fd0a02c76272615a390e77738e53b7d'
  is: '1680609117812423'
  says: the account holds 0.001680609117812423 ETH
  for:
  - evidence-3
  - what
- id: name
  source: '0xbac7e770af15d130cd72838ff386f14fbf3e9a3d'
  file: src/7702/MinimalAccount.sol
  line: 54
  has: contract MinimalAccount is EIP712, Receiver, IERC721Receiver, IERC1155Receiver {
  says: the verified logic is MinimalAccount
  for:
  - name
  - what
- id: rec
  source: '0xbac7e770af15d130cd72838ff386f14fbf3e9a3d'
  file: src/7702/MinimalAccount.sol
  lines:
  - 198
  - 205
  has: address recovered = digest.recover(signature);
  says: a signed batch recovers its signer with ECDSA
  for:
  - evidence-1
  - what
- id: own
  source: '0xbac7e770af15d130cd72838ff386f14fbf3e9a3d'
  file: src/7702/MinimalAccount.sol
  lines:
  - 203
  - 205
  has: if (recovered != eoa) {
  says: a signer other than the account itself must pass the session-key checks
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: sessown
  source: '0xbac7e770af15d130cd72838ff386f14fbf3e9a3d'
  file: src/7702/MinimalAccount.sol
  lines:
  - 184
  - 190
  has: revert InvalidSignature(msg.sender, eoa);
  says: a session key is created only on a signature recovering to the account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: create
  source: '0xbac7e770af15d130cd72838ff386f14fbf3e9a3d'
  file: src/7702/MinimalAccount.sol
  lines:
  - 91
  - 99
  has: _verifySessionKeySig(sessionSpec, signature);
  says: createSessionWithSig adds a session key only after that own-key signature check
  for:
  - evidence-2
  - what
- id: self
  source: '0xbac7e770af15d130cd72838ff386f14fbf3e9a3d'
  file: src/7702/MinimalAccount.sol
  lines:
  - 75
  - 81
  has: if (msg.sender != address(this)) {
  says: the unsigned batch skips the session checks only for the account itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: expired
  source: '0xbac7e770af15d130cd72838ff386f14fbf3e9a3d'
  file: src/7702/MinimalAccount.sol
  lines:
  - 219
  - 221
  has: revert SessionExpired();
  says: a signer with no session reverts SessionExpired
  for:
  - notes
- id: ecrec
  source: '0xbac7e770af15d130cd72838ff386f14fbf3e9a3d'
  file: lib/solady/src/utils/ECDSA.sol
  line: 70
  has: staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20)
  says: the recovery calls the ecrecover precompile with all remaining gas
  for:
  - notes
- id: no1271
  selector: '0xbac7e770af15d130cd72838ff386f14fbf3e9a3d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature function
  for:
  - notes
- id: nosess
  storage: '0x41082c3f9fd0a02c76272615a390e77738e53b7d'
  slot: '0xfb37eb07b0ad1fa079d7d2d6f6888e94e2ca37e485fb19204392e14b0f04d05f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the account's session signer set is empty
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: badsig
  call: '0x41082c3f9fd0a02c76272615a390e77738e53b7d'
  data: '0xba61557d000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f90fb87b31bcf5c53de2772eaba96967b26e1c05974913965bbc4dbe4f1e59032cf55eb1ad64e4fc4fab06d892f3a300dff36aa3392a9a1f71dc7bfa740bc5151b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x1fd05a4a'
  says: a signed batch whose signature recovers to another address reverts SessionExpired
  for:
  - evidence-1
- id: selfno
  call: '0x41082c3f9fd0a02c76272615a390e77738e53b7d'
  data: '0x3f707e6b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x1fd05a4a'
  says: the unsigned batch reverts SessionExpired for another caller
  for:
  - evidence-2
- id: selfok
  call: '0x41082c3f9fd0a02c76272615a390e77738e53b7d'
  data: '0x3f707e6b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x41082c3f9fd0a02c76272615a390e77738e53b7d'
  is: 0x
  says: the unsigned batch succeeds when the account calls itself
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-41082c3f, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-170, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 account 0x41082c3f delegates to verified MinimalAccount; its batches accept the account''s
    own key (no session signers at the block), no ERC-1271; as real code its signatures recover nothing and EIP-3607
    stops sending, locking 0.00168 ETH. PQ-20 INFORMATIONAL funds-locked; the vouch is never written. Refuter agreed.'
- who: "reader-170"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show the account's MinimalAccount delegation accepts only its own key (no sessions, no ERC-1271) and locks 0.00168 ETH as real code; PQ-20 fits."
  claims: "376cc8b2ea316703824e03f1288aa92d79a6250980f8662f4ab9315cd72347ec"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (1 to 4) and family changed: every account on the delegate at the card's block by XATU's code changes, each read on the node; the note naming the old count follows it."
  claims: "2ee5f1cdc19b4d4e88e164a92d8f27aa7b44d44dabac2a192e4e0f16061de0bb"
related: []
---

## What happens

This account delegates to MinimalAccount by EIP-7702, which keeps working. Its batches run on the account's own signature, a session key or a self-call; sessions need its own signature and none exist. As real code its signatures recover nothing and it cannot send transactions: its 0.00168 ETH locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0xbac7e770af15d130cd72838ff386f14fbf3e9a3d#code) runs a signed batch without a session key only when ECDSA recovers the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0xbac7e770af15d130cd72838ff386f14fbf3e9a3d#code) runs for the account itself or a session key, and session keys are added only on the account's own signature.
- The [account](https://etherscan.io/address/0x41082c3f9fd0a02c76272615a390e77738e53b7d) holds 0.00168 ETH; its code is an EIP-7702 delegation to that logic.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1) whose code is the EIP-7702 delegation indicator to MinimalAccount 0xbac7e770af15d130cd72838ff386f14fbf3e9a3d (verified; no owner or upgrade function in its source). executeWithSig (lines 83-89, 193-206) recovers the EIP-712 digest with Solady ECDSA.recover, which forwards all gas to ecrecover and reverts on an empty return; a signer other than address(this) must hold an unexpired session (lines 208-222), else SessionExpired. execute (lines 75-81) runs for address(this) or a session key. createSessionWithSig (lines 91-99) adds a session key only when the signature recovers to address(this) (lines 180-191). isValidSignature is absent (selector 0x1626ba7e not in the code). The account's session signer set is empty at the block (root slot 0xfb37eb07b0ad1fa079d7d2d6f6888e94e2ca37e485fb19204392e14b0f04d05f is zero), so the own key is the only key. As a delegation the account keeps signing under EIP-8151; as real code ecrecover returns nothing for it and EIP-3607 stops it sending, so its 0.00168 ETH has no exit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: MinimalAccount has no isValidSignature function (selector 0x1626ba7e absent from its runtime code); executeWithSig and createSessionWithSig recover with ECDSA only.
- Ruled out: direct-path: execute(Call[]) skips the session checks only for address(this); a call from another address reverts SessionExpired, and no other function executes calls.
- Ruled out: key-state: the account's session signer set is empty at the block (its root slot is zero); no session key exists.
- Ruled out: rotate: no owner or setter exists; a session key is added only by createSessionWithSig on the account's own signature.
- Ruled out: breaks-by-itself: Solady ECDSA.recover forwards all gas to the precompile (staticcall(gas(), 1, ...)), so no fixed gas amount fails under EIP-8151; the delegation still recovers.
- Ruled out: amended-text vouch: MinimalAccount has no TSTORE or transient-storage write and its code lacks the vouch prefix 0x0a49df07...; its own code never vouches for a signature.
- Ruled out: unused: the address is an EOA with an active EIP-7702 delegation (nonce 1) holding 0.00168 ETH, not an implementation behind proxies.
- Ruled out: copies: another card, minimalaccount-aa4737ba-7702-own-key-only, covers accounts on a different MinimalAccount build (0x3e515544f8d8293b0a353e10ff3b7ca03b52f35b); this account delegates to 0xbac7e770..., a different implementation with its own source.
- Ruled out: old note: the census note called the delegate unverified; Sourcify verifies 0xbac7e770... as MinimalAccount.
- Ruled out: value: value.usd is $3 at the block, from 0.00168 ETH and no priced tokens; the card speaks only of the ETH it holds.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 1 -> 4 (#3670).
