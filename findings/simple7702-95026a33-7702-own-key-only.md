---
id: simple7702-95026a33-7702-own-key-only
format: 2
title: Facility facilitator's ERC-1271 signatures stop if it takes Simple7702 as code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95026a338084241e739250f4f9d2f5745de81bdd'
  name: Simple7702
  code: verified
  code_url: https://etherscan.io/address/0x3f7702844d95078439a9fb517bd626b91f7dda7f#code
  copies: 2
  family: '0x333b36ef3d120887a1f76387819f19cf15bef4734b862f3af8a7e3b7f4ae7f6c'
value:
  usd: 208
  whose: operator
  basis: held
activity: {}
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0x95026a338084241e739250f4f9d2f5745de81bdd'
  is: delegation
  target: '0x3f7702844d95078439a9fb517bd626b91f7dda7f'
  says: the account's code is an EIP-7702 delegation to the verified Simple7702 logic
  for:
  - action
  - evidence-3
  - justification
  - name
  - what
- id: nonce
  nonce: '0x95026a338084241e739250f4f9d2f5745de81bdd'
  is: 8934
  says: 'the account''s nonce is 8,934: an EOA in use'
  for:
  - evidence-3
- id: nonce-old
  nonce: '0x95026a338084241e739250f4f9d2f5745de81bdd'
  is: 8746
  at: 26338999
  says: the account's nonce was 8,746 at block 26,338,999, 100,000 blocks earlier
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x95026a338084241e739250f4f9d2f5745de81bdd'
  is: '115386839677963148'
  says: the account holds 0.1154 ETH
  for:
  - evidence-3
- id: contract
  source: '0x3f7702844d95078439a9fb517bd626b91f7dda7f'
  file: src/Simple7702.sol
  line: 12
  has: contract Simple7702 is ERC7821 {
  says: the verified logic is Simple7702, a Solady ERC7821 executor
  for:
  - name
  - what
- id: nostore
  source: '0x3f7702844d95078439a9fb517bd626b91f7dda7f'
  file: src/Simple7702.sol
  lines:
  - 9
  - 11
  has: No storage, no owner.
  says: the logic is controlled solely by the account's own key, with no storage and no owner
  for:
  - action
  - evidence-2
  - what
- id: no-owner
  selector: '0x3f7702844d95078439a9fb517bd626b91f7dda7f'
  fn: owner()
  absent: true
  says: the logic has no owner() function
  for:
  - evidence-2
  - what
- id: ownkey
  source: '0x3f7702844d95078439a9fb517bd626b91f7dda7f'
  file: src/Simple7702.sol
  lines:
  - 25
  - 26
  has: if (hash.tryRecoverCalldata(signature) == address(this)) {
  says: isValidSignature says yes only when the signature recovers to the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-1271
  selector: '0x3f7702844d95078439a9fb517bd626b91f7dda7f'
  fn: isValidSignature(bytes32,bytes)
  says: the deployed logic answers ERC-1271 isValidSignature
  for:
  - evidence-1
- id: recover
  source: '0x3f7702844d95078439a9fb517bd626b91f7dda7f'
  file: lib/solady/src/utils/ECDSA.sol
  line: 223
  has: pop(staticcall(gas(), 1, 0x00, 0x80, 0x40, 0x20))
  says: the recovery calls the precompile with no fixed gas amount
  for:
  - evidence-1
- id: selfonly
  source: '0x3f7702844d95078439a9fb517bd626b91f7dda7f'
  file: lib/solady/src/accounts/ERC7821.sol
  lines:
  - 185
  - 186
  has: require(msg.sender == address(this));
  says: execute without opData runs only when the account calls itself
  for:
  - evidence-2
- id: opdata-revert
  source: '0x3f7702844d95078439a9fb517bd626b91f7dda7f'
  file: lib/solady/src/accounts/ERC7821.sol
  line: 190
  has: revert(); // In your override, replace this with logic to operate on `opData`.
  says: execute with opData always reverts in this logic
  for:
  - evidence-2
- id: plain
  call: '0x95026a338084241e739250f4f9d2f5745de81bdd'
  data: '0xe9ae5c5301000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: an empty batch sent by another address reverts
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - notes
- id: r-nonce-later
  nonce: '0x95026a338084241e739250f4f9d2f5745de81bdd'
  is: 9301
  at: 26538999
  says: 'a busy bot key: 367 more transactions in the 100,000 blocks after the block'
  for:
  - whose
- id: r-facil-role
  call: '0x4e013ca8ff612a58f53c822904cdd0ec538a4a4f'
  fn: rolesOf(address)(uint256)
  args:
  - '0x95026a338084241e739250f4f9d2f5745de81bdd'
  is: '1'
  says: on the Facility proxy the account holds role bit 1 (FACILITATOR_ROLE) only, not GUARDIAN_ROLE (2)
  for:
  - what
  - whose
- id: r-facil-const
  source: '0xaf895c514d2448150b67f3c0b828250bd947ce7e'
  file: lib/grunt/src/facility/base/FacilityRoles.sol
  line: 16
  has: uint256 internal constant FACILITATOR_ROLE = _ROLE_0;
  says: role bit 1 (_ROLE_0) is the Facility's FACILITATOR_ROLE
  for:
  - whose
- id: r-facil-fn
  source: '0xaf895c514d2448150b67f3c0b828250bd947ce7e'
  file: lib/grunt/src/facility/base/FacilityIntents.sol
  line: 126
  has: function setDepositCap(uint256 id, uint256 newDepositCap) external override onlyRoles(FACILITATOR_ROLE) {
  says: setDepositCap (0x24faa3a1) is a facilitator-only Facility function
  for:
  - whose
- id: r-facil-tx
  tx: '0xa8187aa57af8069d005d0ebca29f18345a6c0d98c290afdd47ef23d9b61a288a'
  to: '0x4e013ca8ff612a58f53c822904cdd0ec538a4a4f'
  ok: true
  says: 'the account''s own transaction (nonce 8,925, block 26,437,051) calls setDepositCap on the Facility: it
    operates as the Facility''s ...'
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-95026a33, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: users is wrong; set value.whose to operator (header ''operator''s funds''). The account
    is the facilitator key of the Facility proxy 0x4e013ca8ff612a58f53c822904cdd0ec538a4a4f: rolesOf(0x95026a33…1bdd)
    = 1 = FACILITATOR_ROLE (FacilityRoles.sol line 16), and its transaction 0xa8187aa57af8069d005d0ebca29f18345a6c0d98c290afdd47ef23d9b61a288a
    calls the onlyRoles(FACILITATOR_ROLE) setDepositCap there; it is a busy bot key (nonce 8,934 at the block, 9,301
    at 26,538,999). Its 0.1154 ETH is the oper (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (EIP-7702 account on Simple7702, the family''s only member in use; Simple7702''s
    own row removed): isValidSignature recovers only the account itself, so as real code its ERC-1271 answers stop;
    the delegation keeps working. INFORMATIONAL PQ-20, liveness. whose operator: the account is Facility 0x4e01...4a4f''s
    facilitator key (refuter''s fix with its checks; title and what-1 say so), applied by the reader; resubmitted
    ACCEPTED.'
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (18 ok, 2 written records); the only change is impact: value.usd is $208 (a header fact from the dossier, not re-read), so the lead's #3785 ruling makes it funds-locked. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "c92572ffcea8bcfc72f671e7fc518085eeea88e0c91badf16f85368c0f31ce0b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (1 to 2) and family changed: every account on the delegate at the card's block by XATU's code changes, each read on the node; the note naming the old count follows it."
  claims: "a07d9045930fd58a0e7beaea992cfd5bf288b2971616973a87cc8410a19cc02b"
related: []
---

## What happens

This account, Facility 0x4e01...4a4f's facilitator key, runs Simple7702 through an EIP-7702 delegation, which keeps working. Its ERC-1271 answer is yes only when a signature recovers to the account itself; no other key. As real code it recovers nothing, so its off-chain signatures stop counting.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x3f7702844d95078439a9fb517bd626b91f7dda7f#code) returns the ERC-1271 magic value only when the signature recovers to the account's own address.
- The [logic](https://etherscan.io/address/0x3f7702844d95078439a9fb517bd626b91f7dda7f#code) has no owner or storage; execute runs a batch only when the account calls itself.
- The [account](https://etherscan.io/address/0x95026a338084241e739250f4f9d2f5745de81bdd) delegates to it, holds 0.1154 ETH, and its nonce rose from 8,746 to 8,934 in the 100,000 blocks to the block.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to Simple7702 0x3f770284...da7f (verified, 1,315 bytes, no proxy, no storage). Simple7702 is Solady's ERC7821 executor plus one function: isValidSignature(hash, signature) returns 0x1626ba7e only when ECDSA.tryRecoverCalldata(hash, signature) equals address(this) (Simple7702.sol lines 24-29), else 0xffffffff. execute (ERC7821 lines 73-102) runs a batch only with empty opData and msg.sender == address(this) (lines 185-188); any opData reverts (line 190). So the account's own key is the only signer the logic knows: it answers ERC-1271 requests (permits, Permit2, orders the account signs off chain) by recovering its own address. Under EIP-8151 a delegated account still recovers. If the account took this logic as real code, ecrecover would return nothing for it and every ERC-1271 answer would be no. The recovery forwards gas() to the precompile (ECDSA.sol line 223).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: funds-locked as the impact: execute accepts only calls from the account itself (ERC7821 lines 185-188), and an account with real code cannot send a transaction (EIP-3607), so as real code it could not move funds with or without EIP-8151; EIP-8151 adds only the loss of its ERC-1271 answers, hence liveness.
- Ruled out: a fixed gas amount on the recovery: tryRecoverCalldata calls the precompile with gas() (ECDSA.sol line 223); no replay is listed for this account.
- Ruled out: an ERC-1271 route or a stored key: isValidSignature compares only with address(this) (line 25); the logic has no owner() and states no storage, no owner (line 11).
- Ruled out: unused-implementation: this address is a live EOA (nonce 8,934, rising by 188 in 100,000 blocks; 0.1154 ETH), not the logic; the Simple7702 logic's own row was removed as not used on its own.
- Ruled out: which of the account's transactions use its ERC-1271 answer: not read (needs traces); the card claims only what the code does.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to funds-locked (was liveness): holds $208 by value.usd; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 1 -> 2, every account on the delegate at block 26,438,999 (#3670).
