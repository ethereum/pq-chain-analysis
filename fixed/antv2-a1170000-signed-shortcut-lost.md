---
id: antv2-a1170000-signed-shortcut-lost
format: 2
title: ANT holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves to real code; that holder keeps direct approve and transfer.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa117000000f279d81a1d3cc75430faa017fa5a2e'
  name: ANTv2
  label: 'Aragon: ANT Token'
  code: verified
  code_url: https://etherscan.io/address/0xa117000000f279d81a1d3cc75430faa017fa5a2e#code
  copies: 2
  family: 6356a161eaa24e9b6109a59a2f6b6319
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 596
impact: liveness
action: Tell holders that permit and signed transfers stop once their account takes real code; direct approve and
  transfer keep working.
evidence_level: source
checks:
- id: recover
  source: '0xa117000000f279d81a1d3cc75430faa017fa5a2e'
  file: ANTv2.sol
  line: 95
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: signed actions are recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xa117000000f279d81a1d3cc75430faa017fa5a2e'
  file: ANTv2.sol
  line: 97
  has: require(recoveredAddress != address(0) && recoveredAddress == signer, "ANTV2:INVALID_SIGNATURE");
  says: the recovered address must equal the named signer, with no other way to accept a signature
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0xa117000000f279d81a1d3cc75430faa017fa5a2e'
  file: ANTv2.sol
  lines:
  - 185
  - 188
  has: _validateSignedData(owner, encodeData, v, r, s);
  says: permit checks the owner's ECDSA signature, then sets the owner's allowance
  for:
  - action
  - evidence-1
  - what
- id: twa
  source: '0xa117000000f279d81a1d3cc75430faa017fa5a2e'
  file: ANTv2.sol
  lines:
  - 209
  - 214
  has: _validateSignedData(from, encodeData, v, r, s);
  says: transferWithAuthorization checks the holder's ECDSA signature, then moves the holder's tokens
  for:
  - action
  - evidence-1
  - what
- id: approve
  source: '0xa117000000f279d81a1d3cc75430faa017fa5a2e'
  file: ANTv2.sol
  lines:
  - 162
  - 165
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xa117000000f279d81a1d3cc75430faa017fa5a2e'
  file: ANTv2.sol
  lines:
  - 167
  - 170
  has: _transfer(msg.sender, to, value);
  says: transfer moves the caller's tokens with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: balances
  source: '0xa117000000f279d81a1d3cc75430faa017fa5a2e'
  file: ANTv2.sol
  line: 66
  has: mapping (address => uint256) public balanceOf;
  says: the tokens at stake are the holders' balances
  for:
  - whose
- id: no-proxy
  storage: '0xa117000000f279d81a1d3cc75430faa017fa5a2e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-3
- id: no-upgrade
  selector: '0xa117000000f279d81a1d3cc75430faa017fa5a2e'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - evidence-3
- id: no-1271
  bytecode: '0xa117000000f279d81a1d3cc75430faa017fa5a2e'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: tx
  tx: '0x2aba105288b0426be0b12b268ab36f8c8d8399ff3403a0bb77f43e9bfc21bc84'
  to: '0x111111125421ca6dc452d289314280a0f8842a65'
  ok: true
  says: a swap through the 1inch router that succeeded
  for:
  - evidence-2
- id: approval-log
  logs: '0xa117000000f279d81a1d3cc75430faa017fa5a2e'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  topics:
  - '0x000000000000000000000000d1c6360c6dd4f10fea98c0eb1e52b12e36bea6b5'
  - '0x000000000000000000000000111111125421ca6dc452d289314280a0f8842a65'
  from: 26369558
  to: 26369558
  min: 1
  says: in that block ANT recorded an approval from the holder to the 1inch router
  for:
  - evidence-2
- id: proxy-slot0
  storage: '0xa15a48b3f9dc110ccf0faa6cb9d6b6be0befce33'
  slot: '0x0'
  is: '0xa117000000f279d81a1d3cc75430faa017fa5a2e'
  says: the one proxy that points here stores this address in slot 0
  for:
  - notes
- id: permit-nonce-before
  call: '0xa117000000f279d81a1d3cc75430faa017fa5a2e'
  fn: nonces(address)(uint256)
  args:
  - '0xd1c6360c6dd4f10fea98c0eb1e52b12e36bea6b5'
  is: 0
  at: 26369557
  says: the holder's permit nonce was 0 before the swap block
  for:
  - evidence-2
- id: permit-nonce-after
  call: '0xa117000000f279d81a1d3cc75430faa017fa5a2e'
  fn: nonces(address)(uint256)
  args:
  - '0xd1c6360c6dd4f10fea98c0eb1e52b12e36bea6b5'
  is: 1
  at: 26369558
  says: a permit of the holder ran in the swap block (only permit increments nonces)
  for:
  - evidence-2
- id: permit-guard
  source: '0xa117000000f279d81a1d3cc75430faa017fa5a2e'
  file: ANTv2.sol
  line: 183
  has: require(deadline >= block.timestamp
  says: permit's only guard besides the signature is the signer's deadline
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a1170000, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the sentence is true, but its checks (a successful tx to the 1inch router and an
    Approval log in that block) would also pass for a direct approve; back it with ANT nonces(0xd1c6…) going 0 to
    1 at block 26,369,558, which only permit does (the card was edited after this answer)'
- who: reader-59, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: ANT v2 permit and transferWithAuthorization accept only ECDSA; approve and
    transfer stay open; not upgradeable. LOW to INFORMATIONAL. Refuter''s objection resolved: evidence-2 is now
    backed by the holder''s permit nonce rising from 0 to 1 in the swap block, which only permit does.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and transferWithAuthorization recover by ECDSA (87-98), no 1271; live: guarded only by deadline and nonce, nonce rose in block 26369558"
  claims: "62ecab072133a67d620cd32eafd08ae33d2ef03ee804dd6737ac89d9aa7e72b6"
related: []
---

## What happens

ANT lets a holder approve a spender with a permit or move tokens with a signed transfer, checked with ECDSA against the holder's address. A holder whose account takes real code loses both; direct approve and transfer still work, and an EIP-7702 delegation still signs.

## Evidence

- [permit and transferWithAuthorization](https://etherscan.io/address/0xa117000000f279d81a1d3cc75430faa017fa5a2e#code) accept an ECDSA signature only from the holder; approve and transfer act for the caller.
- In [a real swap](https://etherscan.io/tx/0x2aba105288b0426be0b12b268ab36f8c8d8399ff3403a0bb77f43e9bfc21bc84) a holder's ANT permit approved the 1inch router.
- The [contract](https://etherscan.io/address/0xa117000000f279d81a1d3cc75430faa017fa5a2e#code) is no proxy and has no upgrade function.

## Reviewer notes

### Mechanism

_validateSignedData (lines 87-98) builds the EIP-712 digest, calls ecrecover and requires the recovered address to be non-zero and equal to the named signer. permit (lines 182-189) calls it with owner, then sets the allowance; transferWithAuthorization (lines 191-215) calls it with from, then moves from's balance. Under EIP-8151 ecrecover returns nothing for an account with real code, so both revert for that holder. approve (162-165) and transfer (167-170) act for msg.sender with no signature, so a holder that sends its own transaction (EIP-8141 frame transactions for accounts with code) keeps both acts. There is no ERC-1271 path and no cancelAuthorization. The contract is a single verified contract (no inheritance beyond the IERC20 interface), so the approve and permit shown are the ones that run. No proxy, no upgrade function; the minter can only mint and change the minter.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the runtime code has no isValidSignature selector (0x1626ba7e), and _validateSignedData compares only the recovered address (line 97).
- Ruled out: a rated issue: the replay of tx 0x2aba1052...bc84 (1inch permit swap) passes under EIP-8151 with an EOA signer, and the recovery forwards all gas (no fixed gas amount in the source).
- Ruled out: signature-rechecked: an ERC-3009 authorization is checked once, when it is submitted, and the holder can spend its balance first, so a holder who migrates takes back nothing another party already acted on.
- Ruled out: unused-implementation: this address is the token itself, called in 596 transactions in the 90 days to the block; proxy 0xa15a48b3f9dc110ccf0faa6cb9d6b6be0befce33 holds this address in its slot 0 (read at the block) and delegates to it with its own storage; it is a separate address and not this card.
- Ruled out: project: the source names only the token (Aragon Network Token), not the team, so project is left empty.
- Ruled out: a dormant or closed path: permit (line 183) and transferWithAuthorization (lines 204-206) are guarded only by the signer's own deadline, validity window and nonce, with no pause, cap or phase; the holder's permit nonce rose from 0 to 1 in block 26,369,558, so the signed path is live at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
