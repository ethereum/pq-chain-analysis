---
id: pairsendaccount-1dd0a97d-7702-own-key-only
format: 2
title: This account's batches stop if it takes its wallet logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping the EIP-7702 delegation avoids
  it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1dd0a97dd099d1129a589bd29297a1bab923c557'
  name: PairSendAccount
  code: verified
  code_url: https://etherscan.io/address/0x4b684f414ad0535041953f1f751220094e57d0f7#code
  copies: 32
  family: '0xbed28a91e35216b498f227577099aa857ff3e6891a09b31a767b93781c0659dc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep this account's EIP-7702 delegation, or move its assets out before it takes this logic as real code.
evidence_level: source
checks:
- id: deleg
  code: '0x1dd0a97dd099d1129a589bd29297a1bab923c557'
  is: delegation
  target: '0x4b684f414ad0535041953f1f751220094e57d0f7'
  says: the account's code is an EIP-7702 delegation to the verified PairSendAccount logic
  for:
  - action
  - evidence-3
  - justification
  - name
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1dd0a97dd099d1129a589bd29297a1bab923c557'
  is: '0'
  says: the account's ETH balance at the block
  for:
  - notes
- id: name
  source: '0x4b684f414ad0535041953f1f751220094e57d0f7'
  file: src/PairSendAccount.sol
  line: 17
  has: contract PairSendAccount {
  says: the verified logic is PairSendAccount
  for:
  - name
  - what
- id: onlydel
  source: '0x4b684f414ad0535041953f1f751220094e57d0f7'
  file: src/PairSendAccount.sol
  lines:
  - 72
  - 75
  has: if (address(this).code.length != DESIGNATOR_LENGTH) revert NotDelegated();
  says: execute runs only while the account's code is the 23-byte delegation indicator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: self
  source: '0x4b684f414ad0535041953f1f751220094e57d0f7'
  file: src/PairSendAccount.sol
  line: 83
  has: if (msg.sender != address(this)) {
  says: a call from the account itself skips the signature check
  for:
  - what
- id: exec
  source: '0x4b684f414ad0535041953f1f751220094e57d0f7'
  file: src/PairSendAccount.sol
  line: 85
  has: if (_recover(digest(calls, n, deadline), signature) != address(this)) revert BadSignature();
  says: any other caller needs a signature that recovers to the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x4b684f414ad0535041953f1f751220094e57d0f7'
  file: src/PairSendAccount.sol
  line: 227
  has: signer = ecrecover(hash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0x4b684f414ad0535041953f1f751220094e57d0f7'
  file: src/PairSendAccount.sol
  line: 134
  has: 'return _recover(hash, signature) == address(this) ? this.isValidSignature.selector : bytes4(0xffffffff);'
  says: the ERC-1271 reply accepts only a signature that recovers to the account itself
  for:
  - evidence-2
- id: relaypath
  source: '0x4b684f414ad0535041953f1f751220094e57d0f7'
  file: src/PairSendAccount.sol
  line: 181
  has: bytes memory payload = abi.encodeCall(this.execute, (op.calls, op.deadline, op.signature));
  says: relay only forwards each op to the account's own execute
  for:
  - notes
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
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1dd0a97d, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EIP-7702 account delegated to the verified PairSendAccount: a batch runs only when the account''s
    own key signs it or the account calls itself, and its ERC-1271 reply checks the same key. Re-rated from LOW
    to INFORMATIONAL (PQ-20), a migration notice; confirmed. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute runs a signed batch only if it recovers to the account itself (exec, recover); ERC-1271 reply the same (erc1271); onlyDelegated (onlydel); account delegates here (deleg)"
  claims: "448aa6b48056cd7d7f3be6d68d69a91059dccff395df065a51d419a0f9d9b07e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute is onlyDelegated (PairSendAccount.sol:72-75) and needs recover == address(this) (:85) unless self-called; relay only forwards to execute (:181); isValidSignature same key (:134)"
  claims: "13787a126ee13f748c4758aff3039eda1f2f5dd6097b15a5576601d5b44093bb"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 32 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "a1182863e562d71fbbb271129fa7ec7700f71e237bbe4f8746e3e386179e74f0"
related: []
---

## What happens

This account runs PairSendAccount through an EIP-7702 delegation, which keeps working. The logic runs a batch only when the account's own key signs it, or when the account calls itself. As real code it refuses every batch, its own key stops recovering, and EIP-3607 stops it sending.

## Evidence

- The [verified logic](https://etherscan.io/address/0x4b684f414ad0535041953f1f751220094e57d0f7#code) runs a signed batch only if the signature recovers to the account itself.
- Its [ERC-1271 reply](https://etherscan.io/address/0x4b684f414ad0535041953f1f751220094e57d0f7#code) accepts only the account's own key; batches run only while the account holds a delegation.
- The [account](https://etherscan.io/address/0x1dd0a97dd099d1129a589bd29297a1bab923c557) delegates to this logic.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to PairSendAccount 0x4b68...57d0f7 (verified, no owner, no admin). execute (lines 81-107) is guarded by onlyDelegated (lines 72-75), which reverts unless the account's code is exactly the 23-byte delegation indicator. Inside, a call from the account itself skips the signature (line 83); any other caller needs an EIP-712 signature over the calls, the per-account nonce and a deadline that recovers through _recover (lines 221-228, plain ecrecover with all gas) to address(this) (line 85). relay (lines 172-195), at the logic's own address, only forwards each op to the account's execute (line 181), so it adds no key. isValidSignature (lines 133-135) also accepts only a signature that recovers to the account. As a delegation, EIP-8151 still recovers the account's key, so nothing changes. If the account took this logic as real code, onlyDelegated would refuse every batch, its own key would no longer recover under EIP-8151 (execute and ERC-1271 alike), and EIP-3607 would stop it sending transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 33 addresses run this code.
- Ruled out: another key: the logic compares the recovered address only with address(this) (lines 85, 134); its only storage write is the nonce slot (line 90).
- Ruled out: a relayer or operator key: relay forwards each op to the account's own execute (line 181) and is callable by anyone; it authorises nothing itself.
- Ruled out: breaks-by-itself: _recover calls ecrecover with all remaining gas (line 227); no gas amount is fixed for the precompile, and the dossier lists no replay for this family.
- Ruled out: the onlyDelegated guard (lines 72-75) already refuses execute when this logic runs as real code, whatever EIP-8151 does; the notice stands because the account loses its signed path either way.
- Ruled out: unused-implementation: this row is a delegating account, not the logic 0x4b68...57d0f7; the other accounts running this code are their own rows.
- Ruled out: holdings: the scaffold reads 0 ETH and no priced tokens at the block; unpriced tokens were not read, so the card claims nothing about what the account holds.
- Copies (#3670): 32 accounts on this code are in use at the card's block (they hold ETH, or were called in the 90 days to block 26,660,000) and form its copies list; the earlier count, 33, was every account the scan found on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: copies 33 -> 32, the in-use accounts, with their list (#3670, parithosh:01a25a43-beea).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
