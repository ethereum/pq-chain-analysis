---
id: parsiqtoken-fe2786d7-signed-shortcut-lost
format: 2
title: PRQ holders whose accounts take real code lose signed, relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe2786d7d1ccab8b015f6ef7392f67d778f8d8d7'
  name: ParsiqToken
  label: 'PARSIQ: Old PRQ Token'
  code: verified
  code_url: https://etherscan.io/address/0xfe2786d7d1ccab8b015f6ef7392f67d778f8d8d7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd73fd6e1307be8098d1a8942ba4fd5eb5ac0fff5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 40
impact: liveness
action: Tell holders that signed transfers and releases stop once their account takes real code; direct transfer
  and release keep working.
evidence_level: source
checks:
- id: recover-t
  source: '0xfe2786d7d1ccab8b015f6ef7392f67d778f8d8d7'
  file: ParsiqToken.sol
  line: 974
  has: address from = hashedParams.toEthSignedMessageHash().recover(_signature);
  says: transferPreSigned takes the token holder from an ECDSA recovery of the signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: move-t
  source: '0xfe2786d7d1ccab8b015f6ef7392f67d778f8d8d7'
  file: ParsiqToken.sol
  lines:
  - 986
  - 994
  has: _transfer(from, _to, _value);
  says: transferPreSigned moves the amount from the recovered signer to the recipient
  for:
  - evidence-1
  - what
- id: recover-r
  source: '0xfe2786d7d1ccab8b015f6ef7392f67d778f8d8d7'
  file: ParsiqToken.sol
  line: 1029
  has: address from = hashedParams.toEthSignedMessageHash().recover(_signature);
  says: releasePreSigned takes the beneficiary from an ECDSA recovery of the signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: release-r
  source: '0xfe2786d7d1ccab8b015f6ef7392f67d778f8d8d7'
  file: ParsiqToken.sol
  line: 1036
  has: uint256 released = _release(from);
  says: releasePreSigned releases the recovered signer's timelocked tokens
  for:
  - evidence-1
  - what
- id: transfer-fn
  source: '0xfe2786d7d1ccab8b015f6ef7392f67d778f8d8d7'
  file: ParsiqToken.sol
  lines:
  - 841
  - 852
  has: bool success = super.transfer(to, value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: release-fn
  source: '0xfe2786d7d1ccab8b015f6ef7392f67d778f8d8d7'
  file: ParsiqToken.sol
  lines:
  - 917
  - 919
  has: _release(msg.sender);
  says: release frees the caller's own timelocked tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unlock-time
  call: '0xfe2786d7d1ccab8b015f6ef7392f67d778f8d8d7'
  fn: transfersUnlockTime()(uint256)
  is: 1574170200
  says: transfers unlock at timestamp 1,574,170,200
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's timestamp is 1,794,969,479, past the unlock time
  for:
  - what
- id: enabled
  call: '0xfe2786d7d1ccab8b015f6ef7392f67d778f8d8d7'
  fn: etherlessTransferEnabled()(bool)
  is: true
  says: signed transfers and releases are switched on at the block
  for:
  - evidence-3
  - what
- id: guard
  source: '0xfe2786d7d1ccab8b015f6ef7392f67d778f8d8d7'
  file: ParsiqToken.sol
  lines:
  - 748
  - 751
  has: require(etherlessTransferEnabled == true
  says: both signed functions require etherlessTransferEnabled
  for:
  - evidence-3
  - what
- id: disable
  source: '0xfe2786d7d1ccab8b015f6ef7392f67d778f8d8d7'
  file: ParsiqToken.sol
  lines:
  - 808
  - 810
  has: function disableEtherlessTransfer() public onlyOwner
  says: only the owner can switch the signed path off
  for:
  - evidence-3
  - what
- id: owner
  call: '0xfe2786d7d1ccab8b015f6ef7392f67d778f8d8d7'
  fn: owner()(address)
  is: '0xd73fd6e1307be8098d1a8942ba4fd5eb5ac0fff5'
  says: the owner is 0xd73fd6e1307be8098d1a8942ba4fd5eb5ac0fff5
  for:
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0xd73fd6e1307be8098d1a8942ba4fd5eb5ac0fff5'
  is: 66
  says: the owner account has sent 66 transactions
  for:
  - what
- id: owner-code
  code: '0xd73fd6e1307be8098d1a8942ba4fd5eb5ac0fff5'
  is: empty
  says: the owner account has no code
  for:
  - what
- id: no-use
  logs: '0xfe2786d7d1ccab8b015f6ef7392f67d778f8d8d7'
  topic: '0xec5a73fd1f178be20c1bca1b406cbf4b5c20d833b66e582fc122fb4baa0fc2a4'
  from: 26437000
  to: 26438999
  count: 0
  says: no TransferPreSigned event in blocks 26,437,000 to 26,438,999
  for:
  - what
- id: no-1271
  selector: '0xfe2786d7d1ccab8b015f6ef7392f67d778f8d8d7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  selector: '0xfe2786d7d1ccab8b015f6ef7392f67d778f8d8d7'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fe2786d7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Parsiq Token signed transfer and release are ECDSA-only, direct transfer
    and release open; the refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "bdbf578b94e79dd2be547463cc1383eef7cb2b22b3cb4593c60371ebe3b547f3"
related: []
---

## What happens

PRQ moves a holder's tokens, or frees its timelocked ones, on the holder's ECDSA signature; direct transfer and release calls do the same. The signed path is on but dormant; its owner can turn it off. Holders whose accounts take real code lose it; an EIP-7702 delegation keeps working.

## Evidence

- [transferPreSigned and releasePreSigned](https://etherscan.io/address/0xfe2786d7d1ccab8b015f6ef7392f67d778f8d8d7#code) recover the signer with ECDSA and move or release that signer's tokens.
- [transfer and release](https://etherscan.io/address/0xfe2786d7d1ccab8b015f6ef7392f67d778f8d8d7#code) act for the caller and take no signature.
- [etherlessTransferEnabled](https://etherscan.io/address/0xfe2786d7d1ccab8b015f6ef7392f67d778f8d8d7#readContract) is true; only the owner can call disableEtherlessTransfer.

## Reviewer notes

### Mechanism

transferPreSigned (lines 958-998) hashes the selector, the token, the recipient, the amount, the fee and a nonce, recovers the signer with ECDSA.recover over the eth-signed hash (line 974), and moves the amount and the fee from that signer (lines 986-994). releasePreSigned (lines 1023-1043) recovers the signer the same way (line 1029) and releases that signer's timelocked tokens through _release, paying the relayer a fee. Both carry onlyWhenEtherlessTransferEnabled (lines 748-751), which reads etherlessTransferEnabled; disableEtherlessTransfer (lines 808-810) is onlyOwner. Beside them, transfer (lines 841-852) and release (lines 917-919) act for msg.sender with no signature; transfers are unlocked since transfersUnlockTime (1,574,170,200) is below the block's timestamp (1,794,969,479). The library's recover calls ecrecover (line 174) and never asks the signer's account: neither ERC-1271 selector is in the code. Under EIP-8151 an account with real code recovers to nothing, so its signed transfers and releases fail; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for signers with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and both signed functions only call ECDSA.recover.
- Ruled out: a rated issue: no gas amount is fixed for the recovery (Solidity's ecrecover forwards all gas), and no other party relies on a signature that the contract re-checks later; each signature is checked in the same call that uses it.
- Ruled out: recent use of the signed transfer: TransferPreSigned (topic 0xec5a73fd1f178be20c1bca1b406cbf4b5c20d833b66e582fc122fb4baa0fc2a4) has no log from this address in blocks 25,788,999 to 26,438,999, read in 2,000-block windows; releasePreSigned emits no event of its own, so its last use is not read.
- Ruled out: a closed path: etherlessTransferEnabled is true at the block, and the owner 0xd73fd6e1307be8098d1a8942ba4fd5eb5ac0fff5, an account without code and with nonce 66, can turn it on or off.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
