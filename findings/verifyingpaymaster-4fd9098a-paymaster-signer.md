---
id: verifyingpaymaster-4fd9098a-paymaster-signer
format: 2
title: Verifying paymaster's gas deposit open to forged ECDSA sponsorships
status: confirmed
severity: MEDIUM
justification: Rotating the ECDSA signer does not help; MEDIUM because the fix is a contract upgrade.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26588000
contract:
  address: '0x4fd9098af9ddcb41da48a1d78f91f1398965addc'
  name: VerifyingPaymaster
  code: verified
  code_url: https://etherscan.io/address/0xa91dc6684e12cea529a7dadc002c153abd064714#code
  proxy_of: '0xa91dc6684e12cea529a7dadc002c153abd064714'
  copies: 1
  upgradeable: 'yes'
  admin: '0xddf32240b4ca3184de7ec8f0d5aba27dec8b7a5c'
value:
  usd: 3092
  whose: operator
  basis: escrow
activity: {}
impact: funds-loss
action: Upgrade the paymaster to verify sponsorship via ERC-1271 or a post-quantum scheme, and move the EntryPoint
  deposit to it
evidence_level: source
checks:
- id: recover
  source: '0xa91dc6684e12cea529a7dadc002c153abd064714'
  file: src/VerifyingPaymaster.sol
  line: 205
  has: if (verifyingSigner != hash.toEthSignedMessageHash().recover(paymasterAndData[52:])) {
  says: the paymaster signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x4fd9098af9ddcb41da48a1d78f91f1398965addc'
  fn: verifyingSigner()(address)
  is: '0x13dc4c4458941ef33e02c9b5a34c4d55b6f5dbc2'
  says: the sponsorship signer is 0x13dc...dbc2
  for:
  - what
- id: signercode
  code: '0x13dc4c4458941ef33e02c9b5a34c4d55b6f5dbc2'
  is: empty
  says: the signer is a plain account, so forging its key alone authorises sponsorship
  for:
  - what
- id: deposit
  call: '0x4fd9098af9ddcb41da48a1d78f91f1398965addc'
  fn: getDeposit()(uint256)
  is: '2153062613046297161'
  says: the EntryPoint deposit that pays sponsored gas is 2.15 ETH
  for:
  - evidence-2
  - whose
- id: setter
  source: '0xa91dc6684e12cea529a7dadc002c153abd064714'
  file: src/VerifyingPaymaster.sol
  line: 121
  has: function updateVerifyingSigner(address newVerifyingSigner) public onlyOwner {
  says: the owner can only swap the signer for another ECDSA key, not change the scheme
  for:
  - action
  - justification
- id: "ep-deposit"
  call: "0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4fd9098af9ddcb41da48a1d78f91f1398965addc"]
  is: 2153062613046297161
  says: "the operator's deposit for this paymaster at EntryPoint v0.6 is 2.1531 ETH"
  for: [notes, whose]
sources:
- who: 'CPerezz:01a257f1'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validatePaymasterUserOp compares an ECDSA recovery to verifyingSigner (line 205), a codeless key; updateVerifyingSigner swaps keys only; the proxy can be upgraded"
  claims: "2534154db109565dbe705b3c52bdd044971afe8fdc5405bf1e87c253137939fd"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only the value changed: the EntryPoint v0.6 records 2.1531 ETH for this paymaster at the block, which a forged sponsorship spends as gas; the rest of the card is as before."
  claims: "014833107ff6539037840e943fd39c4a4477b56e396fe72a3205c4eaf438f900"
related:
- verifyingpaymaster-4fd9098a-rotate-signer-before-migrating
---

## What happens

This ERC-4337 paymaster sponsors a user operation's gas when ECDSA recovers its stored signer from the paymaster signature. A quantum attacker who forges the signer key self-sponsors its own operations and drains the paymaster's EntryPoint gas deposit, or griefs the operator by exhausting it.

## Evidence

- [VerifyingPaymaster](https://etherscan.io/address/0xa91dc6684e12cea529a7dadc002c153abd064714#code) recovers the paymaster signature with ECDSA and rejects it unless it equals the stored signer.
- [getDeposit()](https://etherscan.io/address/0x4fd9098af9ddcb41da48a1d78f91f1398965addc#readProxyContract) returns 2.15 ETH held in the EntryPoint; that deposit pays sponsored gas and is what forged sponsorships drain.

## Reviewer notes

### Mechanism

A proxy to VerifyingPaymaster. _validatePaymasterUserOp recovers the paymaster signature with ECDSA (line 205) and fails validation unless it equals verifyingSigner (0x13dc...dbc2, a plain account). On a match the EntryPoint pays the operation's gas from the paymaster's deposit. A CRQC holder derives the signer's private key from a public signature and signs sponsorship for its own user operations, spending the deposit. updateVerifyingSigner (line 121, onlyOwner) only swaps in another ECDSA key, so the fix is a contract upgrade to a different verification scheme; the deposit is the operator's own withdrawable gas money, so MEDIUM.

### Checks

- Header facts: this address alone, at block 26,588,000. Deposit, signer and its code re-read on the node.
- Ruled out: users' funds. The deposit is the operator's withdrawable gas money, not user balances.
- Value: the 2.1531 ETH deposit at EntryPoint v0.6, counted as escrow: it sits in the EntryPoint, and forged sponsorships spend it as gas.

### History

- 2026-12-09: filed from checks re-run on the node at block 26,588,000.
- 2026-12-09: confirmed for #671 by a participant other than the finder (parithosh:01a257ba-645f).
- 2026-12-25: value 0 (held) to 3,092 (escrow): the EntryPoint deposit counted, for #5321. MEDIUM kept.
