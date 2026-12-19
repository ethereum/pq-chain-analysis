---
id: walletsimple-78b3b8ae-wallets-fixed-signers
format: 2
title: 2-of-3 wallet clone locks its USDT if all its owners move to real code
status: candidate
severity: INFORMATIONAL
justification: A migrated owner still approves by calling directly; funds lock only once every owner has real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x78b3b8ae77b1cee86d62ed964d74dc4a69c172a5'
  name: WalletSimple
  code: verified
  code_url: https://etherscan.io/address/0xdcd6f2f38823977c2a1e949daadd09947dfc024a#code
  proxy_of: '0xdcd6f2f38823977c2a1e949daadd09947dfc024a'
  copies: 144
  family: ee1654f959e318efa069f759b4ada3a5
  upgradeable: 'no'
value:
  usd: 24965
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have any owner move the USDT to a wallet with changeable owners before every owner account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xdcd6f2f38823977c2a1e949daadd09947dfc024a'
  file: browser/WalletSimple.sol
  line: 422
  has: return ecrecover(operationHash, v, r, s);
  says: the second approver is recovered with plain ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: initonce
  source: '0xdcd6f2f38823977c2a1e949daadd09947dfc024a'
  file: browser/WalletSimple.sol
  lines:
  - 71
  - 79
  has: signers[allowedSigners[i]] = true;
  says: init sets three non-zero signers, the only write to the signer mapping
  for:
  - action
  - what
- id: initdone
  call: '0x78b3b8ae77b1cee86d62ed964d74dc4a69c172a5'
  fn: initialized()(bool)
  is: true
  says: init has run, so it cannot run again
  for:
  - action
  - what
- id: callergate
  source: '0xdcd6f2f38823977c2a1e949daadd09947dfc024a'
  file: browser/WalletSimple.sol
  line: 130
  has: require(isSigner(msg.sender), "Non-signer in onlySigner method");
  says: the caller must be a signer, checked by address only
  for:
  - evidence-1
  - justification
  - what
- id: sendeth
  source: '0xdcd6f2f38823977c2a1e949daadd09947dfc024a'
  file: browser/WalletSimple.sol
  line: 180
  has: ) external onlySigner {
  says: sendMultiSig needs a signer as caller
  for:
  - what
- id: sendtoken
  source: '0xdcd6f2f38823977c2a1e949daadd09947dfc024a'
  file: browser/WalletSimple.sol
  line: 305
  has: ) external onlySigner {
  says: sendMultiSigToken needs a signer as caller
  for:
  - justification
  - what
- id: notself
  source: '0xdcd6f2f38823977c2a1e949daadd09947dfc024a'
  file: browser/WalletSimple.sol
  lines:
  - 372
  - 374
  has: require(otherSigner != msg.sender, "Signers cannot be equal");
  says: the recovered approver must be a signer and differ from the caller
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0xdcd6f2f38823977c2a1e949daadd09947dfc024a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 path
  for:
  - what
- id: no1271b
  selector: '0xdcd6f2f38823977c2a1e949daadd09947dfc024a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 path
  for:
  - what
- id: known
  call: '0x78b3b8ae77b1cee86d62ed964d74dc4a69c172a5'
  fn: isSigner(address)(bool)
  args:
  - '0x74a6a30200b700edd686b5b314eb0ab21136d896'
  is: true
  says: 0x74a6a302 is a signer of this wallet
  for:
  - action
  - evidence-2
- id: oknown
  code: '0x74a6a30200b700edd686b5b314eb0ab21136d896'
  is: empty
  says: that signer has no code
  for:
  - action
  - evidence-2
- id: safemode
  call: '0x78b3b8ae77b1cee86d62ed964d74dc4a69c172a5'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x78b3b8ae77b1cee86d62ed964d74dc4a69c172a5'
  is: '24990000000'
  says: the wallet holds 24,990 USDT
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-78b3b8ae, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BitGo-style wallet: a signer approves by calling, a second signer by ECDSA signature; signers
    fixed. Sweep: filed first as PQ-19, now PQ-17, INFORMATIONAL: every payout still needs a recovered signature
    and the wallet locks once all signers have real code, which PQ-19 (''nothing is locked'') excludes (the PR #36
    verifier''s reading, applied by the reader to the whole family). Mechanism and lock point unchanged; the refuter
    had agreed with them.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; a signer sends the transaction itself (it is checked as msg.sender, not recovered) and first calls the co-signing signer's wallet, which vouches for its signature."
related: []
---

## What happens

This wallet pays out when one owner calls it directly and a second owner's ECDSA signature approves. Its owners are set once, at creation. An owner whose account takes real code can still call, but its signature is no longer recovered; an EIP-7702 delegation keeps working.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xdcd6f2f38823977c2a1e949daadd09947dfc024a#code) lets a listed owner call directly and checks a second owner's signature with ECDSA.
- [A known owner](https://etherscan.io/address/0x74a6a30200b700edd686b5b314eb0ab21136d896) holds no code; the wallet holds 24,990 USDT.

## Reviewer notes

### Mechanism

This address is a minimal clone of 0xdcd6f2f3 (WalletSimple, verified). sendMultiSig, sendMultiSigBatch and sendMultiSigToken (lines 180, 232, 305) are onlySigner: require(isSigner(msg.sender)) (line 130), a plain address lookup in the signers mapping, so an owner whose account has real code still qualifies as the caller. verifyMultiSig recovers the second approver with ecrecover (line 422), requires it to be a signer (line 372) and to differ from the caller (line 374). init (lines 71-79) sets three non-zero signers once; onlyUninitialized (line 138) and initialized() = true at the block block a second call; nothing else writes the mapping, and the clone has no upgrade path. Under EIP-8151 a signer whose account has real code is no longer recovered (an EIP-7702 delegation still is), so it can only act as the caller. A payout stays possible while one owner without real code signs and a different owner calls; funds lock only when every owner has real code. At the block: safeMode is off, the next sequence id is 7, the wallet holds 24,990 USDT and no ETH, and 0x74a6a302 is a signer without code. The other signers are not readable from storage (see questions).

### Checks

- Header facts: this address alone, at block 26,438,999; 144 addresses run this code.
- Ruled out: PQ-19 (the same act open by a direct call): an owner with real code can still be the caller (line 130), but every payout also needs a second owner's recovered ECDSA signature, so the wallet locks once all three owners have real code, which PQ-19 ('nothing is locked') excludes; PQ-17 by the patterns' step 3.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the implementation's runtime code.
- Ruled out: a way to replace or add a signer, or an upgrade: the mapping is written only in init (line 76), which runs once; the clone points at a fixed implementation and has no admin.
- Ruled out: breaks by itself: ecrecover is called with all remaining gas; no fixed gas amount.
- Ruled out: path closed: safeMode is off and the known owner is a live account without code; the wallet is dormant (no call in 90 days) but owners can still move the funds.
- Ruled out: other copies (143 more addresses run this code): this card covers this address only.

### Questions

- Which three addresses did init set as signers of 0x78b3b8ae77b1cee86d62ed964d74dc4a69c172a5 (input of its init call, or msgSender/otherSigner of its Transacted events), and does any of them hold real code (not a delegation) at block 26,438,999? Only 0x74a6a30200b700edd686b5b314eb0ab21136d896 is shown (isSigner true, no code, nonce 0, so it never was the caller).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
