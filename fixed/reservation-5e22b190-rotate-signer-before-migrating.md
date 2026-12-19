---
id: reservation-5e22b190-rotate-signer-before-migrating
format: 2
title: Reservation refunds stop if its signer's account moves to real code unrotated
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e22b190ba005bdec74e00fa98a144ed544fb5b7'
  name: Reservation
  code: verified
  code_url: https://etherscan.io/address/0x702a3cc8a7b10438eb6d9235d4c18c74068b0b7a#code
  proxy_of: '0x702a3cc8a7b10438eb6d9235d4c18c74068b0b7a'
  copies: 2
  family: 095d419dfef8bf45b5ec20f7d2a1ddbf
  upgradeable: 'yes'
  admin: '0xd05965d355ff68c8d71a525bac46857d613be1db'
value:
  usd: 17
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setDesignatedSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: recover-order
  source: '0x702a3cc8a7b10438eb6d9235d4c18c74068b0b7a'
  file: contracts/utils/Signer.sol
  line: 89
  has: return ECDSAUpgradeable.recover(digest, _orderInfo.signature);
  says: the order approval is recovered with ECDSA
  for:
  - what
- id: recover-refund
  source: '0x702a3cc8a7b10438eb6d9235d4c18c74068b0b7a'
  file: contracts/utils/Signer.sol
  line: 98
  has: return ECDSAUpgradeable.recover(digest, _refundInfo.signature);
  says: the refund approval is recovered with ECDSA
  for:
  - what
- id: cmp-order
  source: '0x702a3cc8a7b10438eb6d9235d4c18c74068b0b7a'
  file: contracts/Reservation.sol
  line: 443
  has: require(getSignerOrder(info) == designatedSigner, "Unauthorised signer");
  says: the recovered order signer must equal the stored designatedSigner
  for:
  - evidence-1
  - justification
  - what
- id: cmp-refund
  source: '0x702a3cc8a7b10438eb6d9235d4c18c74068b0b7a'
  file: contracts/Reservation.sol
  line: 454
  has: require(getSignerRefund(info) == designatedSigner, "Unauthorised signer");
  says: the recovered refund signer must equal the stored designatedSigner
  for:
  - evidence-1
  - justification
  - what
- id: vl
  source: '0x702a3cc8a7b10438eb6d9235d4c18c74068b0b7a'
  file: contracts/Reservation.sol
  lines:
  - 99
  - 105
  has: verifyOrderInfoSignature(info);
  says: a vault-list reservation runs the signature check
  for:
  - what
- id: fcfs
  source: '0x702a3cc8a7b10438eb6d9235d4c18c74068b0b7a'
  file: contracts/Reservation.sol
  lines:
  - 117
  - 127
  has: resByAddr_FCFS[msg.sender] += amt_FCFS;
  says: a first-come reservation takes no signature
  for:
  - what
- id: refund-state
  source: '0x702a3cc8a7b10438eb6d9235d4c18c74068b0b7a'
  file: contracts/Reservation.sol
  lines:
  - 138
  - 140
  has: require(state == currentState.REFUND, "Refund not started yet");
  says: refunds need the REFUND state and then the signature check
  for:
  - what
- id: open-refund
  source: '0x702a3cc8a7b10438eb6d9235d4c18c74068b0b7a'
  file: contracts/Reservation.sol
  lines:
  - 245
  - 246
  has: function openRefundClaim() external onlyOwner {
  says: the owner can open refunds
  for:
  - what
- id: change-state
  source: '0x702a3cc8a7b10438eb6d9235d4c18c74068b0b7a'
  file: contracts/Reservation.sol
  lines:
  - 474
  - 482
  has: function changeState(uint256 _state) external {
  says: changeState sets the state with no access check
  for:
  - what
- id: zero
  source: '0x702a3cc8a7b10438eb6d9235d4c18c74068b0b7a'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 152
  - 154
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero result of ecrecover is an invalid signature, on which recover reverts
  for:
  - what
- id: setter
  source: '0x702a3cc8a7b10438eb6d9235d4c18c74068b0b7a'
  file: contracts/Reservation.sol
  lines:
  - 293
  - 294
  has: function setDesignatedSigner(address _designatedSigner) external onlyOwner {
  says: the owner can replace the designated signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x5e22b190ba005bdec74e00fa98a144ed544fb5b7'
  fn: owner()(address)
  is: '0xca191a12662c3B875c2cac2Dc7E2EF09dFa20Cf4'
  says: the owner who can set the signer
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xca191a12662c3b875c2cac2dc7e2ef09dfa20cf4'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0xca191a12662c3b875c2cac2dc7e2ef09dfa20cf4'
  is: 50
  says: the owner has sent transactions
  for:
  - action
  - justification
- id: signer
  call: '0x5e22b190ba005bdec74e00fa98a144ed544fb5b7'
  fn: designatedSigner()(address)
  is: '0xA4CC419dB3F709B2E2f3f9Eb06B6cEC14DeDdDC6'
  says: the stored signer at the block
  for:
  - notes
- id: signer-code
  code: '0xa4cc419db3f709b2e2f3f9eb06b6cec14dedddc6'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: state
  call: '0x5e22b190ba005bdec74e00fa98a144ed544fb5b7'
  fn: state()(uint8)
  is: 1
  says: the reservation is LIVE at the block, not in REFUND
  for:
  - what
- id: tx
  tx: '0xfe28fe40fbd7674bdbc326ee31383b0fb8e3293be5f581cf81e0d66ded591395'
  to: '0x5e22b190ba005bdec74e00fa98a144ed544fb5b7'
  ok: true
  says: a signed vault-list order succeeded at block 17,151,757
  for:
  - evidence-2
- id: withdrawn
  call: '0x5e22b190ba005bdec74e00fa98a144ed544fb5b7'
  fn: totalWithdrawal()(uint256)
  is: 13500000000000000
  says: the owner's withdraw cap of 15 x 0.0009 ETH is already used
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5e22b190ba005bdec74e00fa98a144ed544fb5b7'
  is: 9500000000000000
  says: the contract holds 0.0095 ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-5e22b190, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Walts Vault reservation proxy: reservations and refunds need the designated signer''s ECDSA approval;
    the live owner can replace it. PQ-17 migration notice, INFORMATIONAL from LOW; whose open, candidate. Refuter
    agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: reservations and refunds compare the recovery with designatedSigner; setDesignatedSigner owner-only; state LIVE; owner EOA nonce 50"
  claims: "8f300a81ac5a3e7092834340dae4da7f8aa0095090ba0751d095ee0d335a038b"
related: []
---

## What happens

Vault-list reservations and refunds need an ECDSA approval from one stored signer key. If its account takes real code, they fail until the owner sets a new signer; an EIP-7702 delegation still works. Refunds are not open; the owner, or anyone via an unguarded test function, can open them.

## Evidence

- The [verified source](https://etherscan.io/address/0x702a3cc8a7b10438eb6d9235d4c18c74068b0b7a#code) requires the recovered address to equal designatedSigner, which the owner can replace.
- [A vault-list reservation](https://etherscan.io/tx/0xfe28fe40fbd7674bdbc326ee31383b0fb8e3293be5f581cf81e0d66ded591395) that passed the signature check in 2023.

## Reviewer notes

### Mechanism

The address is a transparent proxy to Reservation 0x702a...0b7a. placeOrder with amt_VL > 0 (lines 99-105) and claimRefund (lines 135-147) run verifyOrderInfoSignature / verifyRefundInfoSignature (lines 442-458), which require getSignerOrder/getSignerRefund to equal the stored designatedSigner. Those call ECDSAUpgradeable.recover on an EIP-712 digest (Signer.sol lines 89, 98); recover reverts when ecrecover returns zero (ECDSA lines 152-154), which EIP-8151 returns for a signer with real code. designatedSigner is 0xa4cc...ddc6, an account without code and nonce 0 (presumed live), the address the 2023 recoveries returned. setDesignatedSigner (lines 293-295) is onlyOwner; the owner 0xca19...0cf4 has no code and nonce 50. state is 1 (LIVE) at the block, so vault-list orders are possible now; claimRefund needs state 3 (REFUND), which the owner sets with openRefundClaim (lines 245-247) and which changeState (lines 474-486) also sets with no access check. withdraw (lines 200-207) is capped at MAX_AMT_FOR_RES * PRICE_PER_RES = 15 * 0.0009 ETH, already reached by totalWithdrawal, so the 0.0095 ETH held leaves only through signed refunds or an upgrade by the ProxyAdmin 0xd059...e1db, whose owner is 0x270e...04c4.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the checks only compare the ECDSA result with designatedSigner (lines 443, 454).
- Ruled out: a direct call by the signer that does the same act: the signer is a separate approval key; the order and refund bind userAddress to msg.sender (lines 446, 457), so this is a replaceable stored key, not a signed shortcut.
- Ruled out: a rated issue: ECDSA recover forwards all gas, and no signature held by another party is checked later in a way the signer could void; the owner can rotate the signer.
- Ruled out: unused implementation: this address is the initialized proxy with its own owner and signer; the implementation 0x702a3cc8a7b10438eb6d9235d4c18c74068b0b7a has owner zero and is not used on its own.
- Ruled out: project: the source's EIP-712 domain is "Walts_Vault" (Signer.sol line 6), but no source line or team page names the team, so no project is stated.

### Questions

- Whose is the 0.0095 ETH held: users' unrefunded reservation payments, or the owner's own test orders (the cited reservation was sent by the owner)? Calls before the block are needed to tell.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
