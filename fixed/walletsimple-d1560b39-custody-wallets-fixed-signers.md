---
id: walletsimple-d1560b39-custody-wallets-fixed-signers
format: 2
title: Old BitGo wallet locks its funds if all three owners move to real code
status: confirmed
severity: INFORMATIONAL
justification: A migrated owner still approves by calling directly; funds lock only once all three owners have real
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1560b3984b7481cd9a8f40435a53c860187174d'
  name: WalletSimple
  code: verified
  code_url: https://etherscan.io/address/0xd1560b3984b7481cd9a8f40435a53c860187174d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 393
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have any owner move the funds to a wallet with changeable owners before all three take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd1560b3984b7481cd9a8f40435a53c860187174d'
  file: WalletSimple.sol
  line: 337
  has: return ecrecover(operationHash, v, r, s);
  says: the second signer is recovered with plain ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: decl
  source: '0xd1560b3984b7481cd9a8f40435a53c860187174d'
  file: WalletSimple.sol
  line: 116
  has: address[] public signers; // The addresses that can co-sign transactions on the wallet
  says: the signer list is a plain state array
  for:
  - notes
- id: fixedsigners
  source: '0xd1560b3984b7481cd9a8f40435a53c860187174d'
  file: WalletSimple.sol
  line: 136
  has: signers = allowedSigners;
  says: the signer list is written only once, in the constructor
  for:
  - what
- id: callergate
  source: '0xd1560b3984b7481cd9a8f40435a53c860187174d'
  file: WalletSimple.sol
  line: 158
  has: if (!isSigner(msg.sender)) {
  says: only msg.sender's address is checked to gate the caller, with no ECDSA recovery of the caller
  for:
  - evidence-1
  - justification
  - what
- id: notself
  source: '0xd1560b3984b7481cd9a8f40435a53c860187174d'
  file: WalletSimple.sol
  line: 296
  has: if (otherSigner == msg.sender) {
  says: the recovered second signer must differ from the caller
  for:
  - justification
  - what
- id: no1271a
  selector: '0xd1560b3984b7481cd9a8f40435a53c860187174d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xd1560b3984b7481cd9a8f40435a53c860187174d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: signers
  call: '0xd1560b3984b7481cd9a8f40435a53c860187174d'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xd3b6f678b83a859b3676e3dd03061fbc20845541'
  says: the first stored signer at the block
  for:
  - action
- id: o1
  code: '0xd3b6f678b83a859b3676e3dd03061fbc20845541'
  is: empty
  says: the first signer has no code
  for:
  - action
  - evidence-2
- id: o2
  code: '0x6820511d43111a941d3e187b9e36ec64af763bde'
  is: empty
  says: the second signer has no code
  for:
  - action
  - evidence-2
- id: o3
  code: '0x79c3954e4d13ae477898752e967d6ce44bb693e5'
  is: empty
  says: the third signer has no code
  for:
  - action
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd1560b3984b7481cd9a8f40435a53c860187174d'
  is: '213976540000000000'
  says: the wallet holds 0.214 ETH
  for:
  - evidence-2
- id: seqid
  call: '0xd1560b3984b7481cd9a8f40435a53c860187174d'
  fn: getNextSequenceId()(uint256)
  is: 16836
  says: the next sequence id; 16,835 operations have completed (each writes a higher id or the call reverts)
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
- who: RefuterCustodyB, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: a migrated signer still approves by being the caller (onlySigner checks msg.sender),
    so per step 3 and the Safe-owner rule this is PQ-19, not PQ-17; what-2/justification/title: the wallet locks
    only when all three signers have real code; with two migrated, one calls and the third signs; action: the deadline
    is before the last no-code signer migrates, not ''before two owners''; what-2: ''last paid out in 2019'' is
    unchecked; the dossier''s last recovery is 2020-01-10 (block 9,250,855) (the card was edited after this answer)'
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
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the fixed signers lose; one signer sends sendMultiSig/sendMultiSigToken itself (onlySigner, WalletSimple.sol:200; a caller check, no recovery), and the second signer's wallet vouches for its signature in that transaction (recovery :337, must differ from the caller :296); ETH leaves by call.value with all gas to a signed destination (:207)."
related: []
---

## What happens

This wallet pays out when one owner calls directly and a second owner's ECDSA signature names a third. Owners are fixed at deployment. An owner whose account takes real code can still call directly, but its signature can no longer be recovered; a delegation still works.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xd1560b3984b7481cd9a8f40435a53c860187174d#code) lets any listed owner call directly and checks a second owner's signature with ECDSA.
- [The three signer accounts](https://etherscan.io/address/0x6820511d43111a941d3e187b9e36ec64af763bde) hold no code; the wallet's sequence counter shows 16,835 completed payouts and it holds $393 today.

## Reviewer notes

### Mechanism

sendMultiSig and sendMultiSigToken (onlySigner, lines 200 and 232) require only that msg.sender itself is one of the three fixed signers (onlySigner calls isSigner(msg.sender), line 158): this check is a plain address comparison and does not involve ECDSA, so a signer whose account now runs real code can still be msg.sender and call the function directly. verifyMultiSig then recovers a second signer from the supplied signature with ecrecover (recoverAddressFromSignature, line 337), requires that recovered address to be one of the three signers (isSigner, line 292) and to differ from msg.sender (line 296). Under EIP-8151, recovery of a signer's own signature stops working once that signer's account has real code (an EIP-7702 delegation still recovers). signers (line 116) is set once in the constructor (line 136) and never written again. So a payout needs: the caller to be any one of the three signers (works whatever its code), and at least one of the other two signers to still recover from a signature (no real code, or a delegation). All three signers must have taken real code before no valid pair remains and the wallet locks; a wallet with only one or two migrated signers still pays out through whichever signer remains recoverable.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-19 (the same act open by a direct call): an owner with real code can still be the caller, but every payout also needs a second owner's recovered ECDSA signature, so the wallet locks once all three owners have real code, which PQ-19 ('nothing is locked') excludes; PQ-17 by the patterns' step 3.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector appears in the ABI; isSigner and recoverAddressFromSignature are the only comparisons.
- Ruled out: a way to replace or add a signer, or an upgrade: the full function list (transfer, balanceOf, Forwarder, flushTokens, flush, the constructor, isSigner, createForwarder, activateSafeMode, getNextSequenceId) has no setter for signers, and the contract has no admin and is not upgradeable.
- Ruled out: breaks by itself: the recovery is a plain ecrecover call, no gas is fixed.
- Ruled out: signers already with code: all three signer accounts are empty (EOAs) at the block.
- Ruled out: unused address: the row's family has only this one address running this code; it holds 0.214 ETH and 5 tokens (about $393) at the block, and its sequence counter (16,836) shows 16,835 completed payouts in its history.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
