---
id: erc677bridgetoken-970b9bb2-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this token's presigned transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves its account to real code loses presigned transfers; a plain transfer still moves
  its tokens.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x970b9bb2c0444f5e81e9d0efb84c8ccdcdcaf84d'
  name: ERC677BridgeToken
  label: 'Fuse: FUSE Token'
  code: verified
  code_url: https://etherscan.io/address/0x970b9bb2c0444f5e81e9d0efb84c8ccdcdcaf84d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x000000000000000000000000000000000000dead'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4619
impact: liveness
action: Tell holders that presigned transfers fail once their account takes real code, and to send a plain transfer
  instead.
evidence_level: source
checks:
- id: recover-pre
  source: '0x970b9bb2c0444f5e81e9d0efb84c8ccdcdcaf84d'
  file: ERC677BridgeToken.sol
  line: 1129
  has: address from = Message.recover(hashedParams, _signature);
  says: transferPreSigned takes the sender from the recovered signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-call
  source: '0x970b9bb2c0444f5e81e9d0efb84c8ccdcdcaf84d'
  file: ERC677BridgeToken.sol
  line: 1156
  has: address from = Message.recover(hashedParams, _signature);
  says: transferAndCallPreSigned takes the sender from the recovered signature
  for:
  - what
- id: ecrecover
  source: '0x970b9bb2c0444f5e81e9d0efb84c8ccdcdcaf84d'
  file: ERC677BridgeToken.sol
  line: 947
  has: return ecrecover(hash, v, r, s);
  says: Message.recover is a plain ecrecover with no other path
  for:
  - evidence-1
  - justification
  - what
- id: fee-move
  source: '0x970b9bb2c0444f5e81e9d0efb84c8ccdcdcaf84d'
  file: ERC677BridgeToken.sol
  lines:
  - 1117
  - 1118
  has: _transfer(_from, _sender, _fee);
  says: the signer's tokens go to the recipient and the fee to the submitter
  for:
  - evidence-1
- id: transfer-direct
  source: '0x970b9bb2c0444f5e81e9d0efb84c8ccdcdcaf84d'
  file: ERC677BridgeToken.sol
  lines:
  - 1062
  - 1064
  has: require(superTransfer(_to, _value));
  says: transfer moves the caller's own tokens by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-and-call
  source: '0x970b9bb2c0444f5e81e9d0efb84c8ccdcdcaf84d'
  file: ERC677BridgeToken.sol
  lines:
  - 1034
  - 1037
  has: require(superTransfer(_to, _value));
  says: transferAndCall is the direct twin of transferAndCallPreSigned
  for:
  - what
- id: super-verify
  source: '0x970b9bb2c0444f5e81e9d0efb84c8ccdcdcaf84d'
  file: ERC677BridgeToken.sol
  line: 1052
  has: require(verifyTransfer(msg.sender, _to, _value));
  says: the direct transfer asks verifyTransfer
  for:
  - evidence-2
- id: fee-verify
  source: '0x970b9bb2c0444f5e81e9d0efb84c8ccdcdcaf84d'
  file: ERC677BridgeToken.sol
  lines:
  - 1115
  - 1116
  has: require(verifyTransfer(_from, _to, _value));
  says: the signed transfer asks verifyTransfer for the value and the fee
  for:
  - evidence-2
- id: tm-branch
  source: '0x970b9bb2c0444f5e81e9d0efb84c8ccdcdcaf84d'
  file: ERC677BridgeToken.sol
  lines:
  - 1027
  - 1030
  has: if (transferManager != address(0)) {
  says: verifyTransfer asks a transfer manager only when one is set, else allows
  for:
  - evidence-2
- id: tm-setter
  source: '0x970b9bb2c0444f5e81e9d0efb84c8ccdcdcaf84d'
  file: ERC677BridgeToken.sol
  line: 1014
  has: function setTransferManager(address _transferManager) onlyOwner public {
  says: only the owner sets the transfer manager
  for:
  - notes
- id: no-renounce
  source: '0x970b9bb2c0444f5e81e9d0efb84c8ccdcdcaf84d'
  file: ERC677BridgeToken.sol
  lines:
  - 1092
  - 1093
  has: revert();
  says: renounceOwnership reverts
  for:
  - notes
- id: tm-set
  call: '0x970b9bb2c0444f5e81e9d0efb84c8ccdcdcaf84d'
  fn: transferManager()(address)
  args: []
  is: '0x3c196b0ebeeb222ae79c4b5aa06406ddb9a8beb3'
  says: a transfer manager is set at the block
  for:
  - evidence-2
- id: tm-sel
  selector: '0x3c196b0ebeeb222ae79c4b5aa06406ddb9a8beb3'
  fn: verifyTransfer(address,address,uint256)
  says: the manager's code dispatches verifyTransfer
  for:
  - evidence-2
- id: tm-true
  bytecode: '0x3c196b0ebeeb222ae79c4b5aa06406ddb9a8beb3'
  has: 5b6001939250505056
  says: 'the manager''s only function body pushes 1 and returns it: it approves every transfer'
  for:
  - evidence-2
- id: owner-dead
  call: '0x970b9bb2c0444f5e81e9d0efb84c8ccdcdcaf84d'
  fn: owner()(address)
  args: []
  is: '0x000000000000000000000000000000000000dead'
  says: the owner is the dead address, so nobody can replace the transfer manager
  for:
  - notes
- id: sel-pre
  selector: '0x970b9bb2c0444f5e81e9d0efb84c8ccdcdcaf84d'
  fn: transferPreSigned(bytes,address,uint256,uint256,uint256)
  says: the runtime code dispatches transferPreSigned
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x970b9bb2c0444f5e81e9d0efb84c8ccdcdcaf84d'
  has: 1626ba7e
  absent: true
  says: the runtime code never asks ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x970b9bb2c0444f5e81e9d0efb84c8ccdcdcaf84d'
  has: 20c13b0b
  absent: true
  says: the runtime code never asks the legacy isValidSignature(bytes,bytes)
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-970b9bb2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Holders whose accounts take real code lose
    presigned transfers; transfer and transferAndCall stay; live (the transfer manager always returns true and the
    owner is dead). The refuter agreed; the card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transferPreSigned/transferAndCallPreSigned recover the sender by plain ecrecover (lines 1129, 1156, 947) with no 1271; transfer/transferAndCall do the same directly; manager returns true, owner dead"
  claims: "519d7ddb69825ef35c109fa5c273be90f4b1ab3b8f18a27f1b2de5f6fc62ecdc"
related: []
---

## What happens

This token lets a holder sign a transfer that anyone can submit for a fee; it recovers the holder with ECDSA and never asks a holder's code. A holder whose account takes real code loses this; an EIP-7702 delegation keeps it. A plain transfer still works.

## Evidence

- [transferPreSigned](https://etherscan.io/address/0x970b9bb2c0444f5e81e9d0efb84c8ccdcdcaf84d#code) recovers the sender with ecrecover and moves its balance and fee; the code has no ERC-1271 check.
- [transfer](https://etherscan.io/address/0x970b9bb2c0444f5e81e9d0efb84c8ccdcdcaf84d#code) does the same by a direct call. Both ask a transfer manager that allows any transfer: the signed path is live.

## Reviewer notes

### Mechanism

transferPreSigned and transferAndCallPreSigned (lines 1127-1169) hash the token, recipient, value, fee and timestamp, recover the sender with Message.recover (plain ecrecover, lines 921-949), refuse a zero result and a hash already used, then transferWithFee (lines 1113-1120) moves value to the recipient and the fee to the submitter. Guards on the way: validRecipient, the used-hash map, the sender's balance, and verifyTransfer (lines 1026-1032), which asks the transfer manager when one is set; the one set at the block (0x3c196b0e...) has only verifyTransfer, which returns true. transfer and transferAndCall (lines 1034-1073) do the same act from the holder's own call through the same verifyTransfer. setTransferManager is owner-only (line 1014); the owner is 0x...dead at the block and renounceOwnership reverts (line 1093), so nobody can replace that manager.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the runtime code has neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a closed signed path: the transfer manager set at the block returns true for every transfer, and its owner-only setter has a dead owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
