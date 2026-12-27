---
id: uxcheckin-9a27cf71-rotate-signer-before-migrating
format: 2
title: Check-in reward signer, unset today, must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Check-ins stop once the signer moves to real code; a super operator can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a27cf7146a3973506db98053cf5398332c20bf4'
  name: UXCheckIn
  code: verified
  code_url: https://etherscan.io/address/0x9a27cf7146a3973506db98053cf5398332c20bf4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9a27cf7146a3973506db98053cf5398332c20bf4'
  file: contracts/UXCheckIn.sol
  line: 107
  has: return (signer == hash.toEthSignedMessageHash().recover(signature));
  says: the ECDSA-recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x9a27cf7146a3973506db98053cf5398332c20bf4'
  file: contracts/UXCheckIn.sol
  lines:
  - 53
  - 59
  has: TransferHelper.safeTransfer(UXUYTOKEN, msg.sender, amount);
  says: checkIn requires the signature and then pays the reward token to the caller
  for:
  - what
- id: setsigner
  source: '0x9a27cf7146a3973506db98053cf5398332c20bf4'
  file: contracts/UXCheckIn.sol
  lines:
  - 114
  - 116
  has: function setSigner(address _addr) external isSuperOperator {
  says: a super operator can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: settoken
  source: '0x9a27cf7146a3973506db98053cf5398332c20bf4'
  file: contracts/UXCheckIn.sol
  lines:
  - 63
  - 66
  has: function setRewardTokens(address _uxuytoken) external isSuperOperator {
  says: a super operator can replace the reward token
  for:
  - what
- id: deployer
  source: '0x9a27cf7146a3973506db98053cf5398332c20bf4'
  file: contracts/UXCheckIn.sol
  line: 44
  has: superOperators[msg.sender] = true;
  says: the deployer is made a super operator
  for:
  - justification
  - what
- id: slot1
  storage: '0x9a27cf7146a3973506db98053cf5398332c20bf4'
  slot: 1
  is: 1
  says: slot 1 holds status true and a zero signer
  for:
  - what
- id: tokencode
  code: '0xe2035f04040a135c4da2f96aca742143c57c79f9'
  is: empty
  says: the reward token address has no code at the block
  for:
  - what
- id: operator
  call: '0x9a27cf7146a3973506db98053cf5398332c20bf4'
  fn: superOperators(address)(bool)
  args:
  - '0x162c7edd32e7cbc04c33a6b9d8989b7ed72c865f'
  is: true
  says: the deployer is still a super operator at the block
  for:
  - justification
  - what
- id: operator-live
  nonce: '0x162c7edd32e7cbc04c33a6b9d8989b7ed72c865f'
  min: 79
  says: that account has sent transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9a27cf71, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: UXCheckIn. Check-in rewards need a signature by one stored key, which a super operator can replace.
    PQ-17, INFORMATIONAL. The author left one question open: who the super operators are. Answered by the reader:
    superOperators() of the deployer 0x162c7edd is true at the block and that account has sent 79 transactions,
    so the path can be reopened. The refuter agreed with the card before that edit.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: check-ins need a signature by the stored signer; unset at the block; the deployer is still a super operator and can set signer and token: dormant notice."
  claims: "c969d4b4d29a5e48261e750fb6793ca33a1a173a1c50d63e02f24102dc9027bc"
related: []
---

## What happens

UXCheckIn pays reward tokens for a check-in signed by one stored signer key. Today the signer is unset and the reward token address holds no code, so check-ins fail; a super operator can set both. A signer whose account takes real code stops being accepted; an EIP-7702 delegation keeps working.

## Evidence

- [verifySignature](https://etherscan.io/address/0x9a27cf7146a3973506db98053cf5398332c20bf4#code) compares the stored signer with the ECDSA-recovered address; setSigner, for super operators, replaces it.

## Reviewer notes

### Mechanism

checkIn (UXCheckIn.sol, lines 48-61) requires status, a new date and transId, and verifySignature (lines 105-108), which compares the private stored signer with the address OpenZeppelin ECDSA recovers from an eth_sign hash of transId, amount, sender and code; it then pays amount of the reward token. setSigner (lines 114-116) and setRewardTokens (lines 63-66) are restricted to super operators; the constructor (line 44) makes the deployer one, and authorizeOperator/revokeOperator change the set. At block 26,438,999 storage slot 1 packs status (true) and signer (zero), and the reward token address 0xE2035f04040A135c4dA2f96AcA742143c57c79F9 has no code, so checkIn fails today (OpenZeppelin recover never returns zero, and balanceOf on an address without code reverts). The contract is dormant; a super operator can restart it by setting both.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: verifySignature has none (line 107).
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA with all gas.
- Ruled out: closed for good: the deployer is still a super operator at the block and can set the signer and the reward token again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
