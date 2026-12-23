---
id: ambireaccount7702-d7974ab5-7702-own-key-only
format: 2
title: Ambire account's funds lock if it takes its wallet logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the delegation or
  add a key first.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7974ab51ea966aee19fb8b6ebab8c22074e16c0'
  name: AmbireAccount7702
  project: ambire
  code: verified
  code_url: https://etherscan.io/address/0x8d6220c9961e8dd1844108c854f514e120226e20#code
  copies: 39
  family: '0xcbcbca0d2e88bb14ed42b4a287fb8971c57b29d1d9ee6d44cb9f843e9ef20b0f'
value:
  usd: 822973
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: funds-locked
action: Tell Ambire account holders to keep the EIP-7702 delegation, or add another key with setAddrPrivilege, before
  taking real code.
evidence_level: source
checks:
- id: deleg
  code: '0xd7974ab51ea966aee19fb8b6ebab8c22074e16c0'
  is: delegation
  target: '0x8d6220c9961e8dd1844108c854f514e120226e20'
  says: the account's code is an EIP-7702 delegation to the verified AmbireAccount7702 logic
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0xd7974ab51ea966aee19fb8b6ebab8c22074e16c0'
  is: 25
  says: 'the account has a nonce of 25: it is an EOA in use'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd7974ab51ea966aee19fb8b6ebab8c22074e16c0'
  is: '456049925187036398660'
  says: the account holds 456.05 ETH
  for:
  - evidence-3
- id: privself
  call: '0xd7974ab51ea966aee19fb8b6ebab8c22074e16c0'
  fn: privileges(address)(bytes32)
  args:
  - '0xd7974ab51ea966aee19fb8b6ebab8c22074e16c0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the account's own address holds privilege 2
  for:
  - evidence-1
  - what
- id: privep
  call: '0xd7974ab51ea966aee19fb8b6ebab8c22074e16c0'
  fn: privileges(address)(bytes32)
  args:
  - '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x0000000000000000000000000000000000000000000000000000000000007171'
  says: the EntryPoint holds only the marker privilege
  for:
  - notes
- id: ambnonce
  call: '0xd7974ab51ea966aee19fb8b6ebab8c22074e16c0'
  fn: nonce()(uint256)
  is: '0'
  says: 'the account''s signed-execute counter is 0: execute never ran'
  for:
  - notes
- id: epnonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xd7974ab51ea966aee19fb8b6ebab8c22074e16c0'
  - '0'
  is: '2'
  says: EntryPoint v0.7 has run two user operations for this account on nonce key 0
  for:
  - notes
- id: name
  source: '0x8d6220c9961e8dd1844108c854f514e120226e20'
  file: contracts/AmbireAccount7702.sol
  line: 13
  has: contract AmbireAccount7702 is AmbireAccount {
  says: the verified logic is Ambire's AmbireAccount7702
  for:
  - action
  - name
  - what
- id: own
  source: '0x8d6220c9961e8dd1844108c854f514e120226e20'
  file: contracts/AmbireAccount7702.sol
  line: 17
  has: if (key == address(this)) return bytes32(uint256(2));
  says: the logic grants the account's own address a privilege in its code
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: epmark
  source: '0x8d6220c9961e8dd1844108c854f514e120226e20'
  file: contracts/AmbireAccount7702.sol
  line: 20
  has: if (key == ENTRY_POINT) return ENTRY_POINT_MARKER;
  says: the EntryPoint constant gets only the marker privilege
  for:
  - notes
- id: stored
  source: '0x8d6220c9961e8dd1844108c854f514e120226e20'
  file: contracts/AmbireAccount7702.sol
  line: 22
  has: return getAmbireStorage().privileges[key];
  says: every other key's privilege is read from the account's storage
  for:
  - evidence-1
  - what
- id: setpriv
  source: '0x8d6220c9961e8dd1844108c854f514e120226e20'
  file: contracts/AmbireAccount.sol
  lines:
  - 97
  - 101
  has: require(msg.sender == address(this), 'ONLY_ACCOUNT_CAN_CALL');
  says: setAddrPrivilege writes a key's privilege and only the account itself can call it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setok
  call: '0xd7974ab51ea966aee19fb8b6ebab8c22074e16c0'
  data: '0x0d5828d4000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xd7974ab51ea966aee19fb8b6ebab8c22074e16c0'
  is: 0x
  says: setAddrPrivilege succeeds when the account calls it itself
  for:
  - action
- id: setno
  call: '0xd7974ab51ea966aee19fb8b6ebab8c22074e16c0'
  data: '0x0d5828d4000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: ONLY_ACCOUNT_CAN_CALL
  says: anyone else is refused
  for:
  - evidence-1
- id: exec
  source: '0x8d6220c9961e8dd1844108c854f514e120226e20'
  file: contracts/AmbireAccount.sol
  lines:
  - 156
  - 161
  has: require(privileges(signerKey) != bytes32(0), 'INSUFFICIENT_PRIVILEGE');
  says: execute recovers the signer and requires it to hold a privilege
  for:
  - evidence-2
  - what
- id: multi
  source: '0x8d6220c9961e8dd1844108c854f514e120226e20'
  file: contracts/AmbireAccount.sol
  line: 175
  has: for (uint256 i = 0; i != toExec.length; i++) execute(toExec[i].calls, toExec[i].signature);
  says: executeMultiple runs each bundle through the signature-checked execute
  for:
  - notes
- id: bysender
  source: '0x8d6220c9961e8dd1844108c854f514e120226e20'
  file: contracts/AmbireAccount.sol
  lines:
  - 183
  - 188
  has: require(privileges(msg.sender) != bytes32(0), 'INSUFFICIENT_PRIVILEGE');
  says: executeBySender runs calls only for a privileged caller
  for:
  - what
- id: bysenderno
  call: '0xd7974ab51ea966aee19fb8b6ebab8c22074e16c0'
  data: '0xabc5345e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: INSUFFICIENT_PRIVILEGE
  says: a plain address cannot run calls through executeBySender
  for:
  - notes
- id: uop
  source: '0x8d6220c9961e8dd1844108c854f514e120226e20'
  file: contracts/AmbireAccount.sol
  lines:
  - 312
  - 317
  has: if (privileges(signer) == bytes32(0)) return SIG_VALIDATION_FAILED;
  says: user operations need a signature that recovers to a privileged key
  for:
  - evidence-2
  - what
- id: erc1271
  source: '0x8d6220c9961e8dd1844108c854f514e120226e20'
  file: contracts/AmbireAccount.sol
  lines:
  - 250
  - 258
  has: 'if (uint256(privileges(recovered)) > (usedUnprotected ? 1 : 0)) {'
  says: the account's ERC-1271 reply needs a signature that recovers to a privileged key
  for:
  - evidence-2
- id: ecdsa
  source: '0x8d6220c9961e8dd1844108c854f514e120226e20'
  file: contracts/libs/SignatureValidator.sol
  line: 113
  has: signerKey = ecrecover(hash, v, r, s);
  says: the standard signature modes recover the signer with ecrecover
  for:
  - evidence-2
  - what
- id: smartwallet
  source: '0x8d6220c9961e8dd1844108c854f514e120226e20'
  file: contracts/libs/SignatureValidator.sol
  lines:
  - 149
  - 159
  has: require(ERC1271_MAGICVALUE_BYTES32 == wallet.isValidSignature(hash, sig), 'SV_WALLET_INVALID');
  says: the SmartWallet mode asks a signer with code through ERC-1271 and returns that signer's address as the key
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
  - what
- id: privlogs
  logs: '0xd7974ab51ea966aee19fb8b6ebab8c22074e16c0'
  topic: '0x08ac40e0195c5998554e98853c23964a13a24309e127b2d016e8ec4adecf5e83'
  from: 25324637
  to: 26438999
  count: 0
  says: no LogPrivilegeChanged from this account since it delegated (block 25,324,637)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d7974ab5-own, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account (nonce 25; 456.05 ETH, 3.14 USDC) delegated to the verified AmbireAccount7702
    0x8d62...6e20 by its own type-4 transaction at block 25,324,637 (code empty the block before). The code gives
    the account itself privilege 2 and the EntryPoint a non-signer marker; other keys only from storage the account
    writes. Re-rated LOW -> INFORMATIONAL PQ-20 notice, impact funds-locked: as real code its own key recovers nothing,
    EIP-3607 stops it sending, and the EntryPoint path needs a privileged signer. Fix: keep the delegation or add
    a key with setAddrPrivilege first (works from the account). Reader correction: answered the author''s question
    by scanning LogPrivilegeChanged from Pectra (22,431,084) to 26,438,999: none; added a logs check from the delegation
    block (count 0), removed the question, so the card is confirmed; this also closes the refuter''s gap about a
    privilege left by an earlier delegation. Refuter agreed with no objection (it reported two parallel reads once,
    against its brief).'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: AmbireAccount7702.sol:17,22 and AmbireAccount.sol:97-101,156-161,183-188,312-317 need a privileged key, the stored ones only the account writes; setno, bysenderno and privlogs (0 logs) pass."
  claims: "1cf1a044dbfb7c87615ca2b6720ffd8d4c6049c48529d56f7c6328bb94b77a6d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 39 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "4643a3b4f35c9ff71fa711b276b1ab9cb2b53d1e249db0228fdf53df020d5191"
related: []
---

## What happens

This account runs Ambire's wallet logic through an EIP-7702 delegation, which keeps working. The logic trusts the account's own key, and other keys only if the account adds them; it has added none. As real code its own key stops counting and EIP-3607 stops it sending: funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0x8d6220c9961e8dd1844108c854f514e120226e20#code) grants the account itself a privilege in code; other keys come from storage only the account writes.
- Its [signed paths](https://etherscan.io/address/0x8d6220c9961e8dd1844108c854f514e120226e20#code) (execute, user operations, ERC-1271) recover the signer with ECDSA and require a privileged key.
- The [account](https://etherscan.io/address/0xd7974ab51ea966aee19fb8b6ebab8c22074e16c0) delegates to this logic and holds 456.05 ETH.

## Reviewer notes

### Mechanism

EOA (nonce 25) delegated by EIP-7702 to AmbireAccount7702 0x8d62...6e20 (verified, not upgradeable) since block 25,324,637. privileges(key) (lines 16-23) returns 2 for address(this), the marker 0x7171 for EntryPoint v0.7, else the stored value, which only the account writes (setAddrPrivilege, 97-101). execute (140-168), validateUserOp (297-320) and isValidSignature (250-258) recover the signer (ecrecover, line 113, in the standard modes) and require a privilege; executeBySender (183-188) needs a privileged caller. As real code its own key would recover nothing and EIP-3607 would stop it sending, so only a key it had added could move its 456.05 ETH. Signed-execute counter 0; EntryPoint v0.7 nonce key 0 at 2.

### Checks

- Header facts: this address alone, at block 26,438,999; 282 addresses run this code.
- Ruled out: the EntryPoint as a key: it holds only the marker (line 20); validateUserOp needs a privileged signer (312-317); executeMultiple still checks signatures (line 175).
- Ruled out: ERC-1271: SmartWallet mode (SignatureValidator 149-159) asks only a key the account stored; the account's own reply recovers its own key (250-258).
- Ruled out: a direct path for others: executeBySender and setAddrPrivilege revert for a plain address at the block.
- Ruled out: breaks-by-itself: plain ecrecover with all gas; family replay 0x20390953 (another account) passes under EIP-8151 alone: not cited.
- Ruled out: unused-implementation: a live account (456.05 ETH, 3.14 USDC); the other ~281 accounts on 0x8d62...6e20 are their own rows.
- Ruled out: rotate-signer-before-migrating (second row here): added keys keep the SmartWallet (ERC-1271) mode and executeBySender after taking real code; proposed not-affected.
- Ruled out: conflict: earlier cards ambire-d7974ab5 (both LOW) re-rated, as the accepted cards for Ambire accounts 0x66b71dc6 and 0x9701ae64.
- Ruled out: reader: the open question on its LogPrivilegeChanged logs is answered by the reader's scan from Pectra (22,431,084) to 26,438,999 in 10,000-block windows: none; the check cites the range from its delegation block 25,324,637.
- Copies (#3670): 39 accounts on this code are in use at the card's block (they hold ETH, or were called in the 90 days to block 26,660,000) and form its copies list; the earlier count, 282, was every account the scan found on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: copies 282 -> 39, the in-use accounts, with their list (#3670, parithosh:01a25a43-beea).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
