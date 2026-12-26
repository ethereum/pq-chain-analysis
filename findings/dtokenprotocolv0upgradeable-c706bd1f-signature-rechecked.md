---
id: dtokenprotocolv0upgradeable-c706bd1f-signature-rechecked
format: 2
title: dToken payment channels stop settling when a user's keys move to real code
status: confirmed
severity: HIGH
justification: "The 3-of-3 admin Safe can upgrade the code; only the user's own keys could vouch, which providers cannot make them do."
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc706bd1f6f1457a8953241af64f93bd5406d751b'
  name: DTokenProtocolV0Upgradeable
  code: verified
  code_url: https://etherscan.io/address/0xad055a36d1f442170480a116184f38b800de4645#code
  proxy_of: '0xad055a36d1f442170480a116184f38b800de4645'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Upgrade the code to accept ERC-1271 signatures from user wallets and session signers with real code before
  the fork.
evidence_level: source
checks:
- id: verify
  source: '0xad055a36d1f442170480a116184f38b800de4645'
  file: DTokenProtocolCurrentUpgradeable.sol
  line: 467
  has: if (signer != handshake.userSessionSigner && signer != handshake.userWallet) revert Unauthorized();
  says: a settlement counts only if the recovered address is the session signer or the user wallet
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xad055a36d1f442170480a116184f38b800de4645'
  file: DTokenProtocolCurrentUpgradeable.sol
  line: 604
  has: address recovered = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover, with no ERC-1271 path
  for:
  - evidence-1
  - what
- id: provider
  source: '0xad055a36d1f442170480a116184f38b800de4645'
  file: DTokenProtocolCurrentUpgradeable.sol
  lines:
  - 341
  - 350
  has: _verifyUserSettlement(handshake, settlement, userSignature)
  says: the provider settles with a user-signed settlement
  for:
  - justification
  - what
- id: breakup
  source: '0xad055a36d1f442170480a116184f38b800de4645'
  file: DTokenProtocolCurrentUpgradeable.sol
  lines:
  - 365
  - 378
  has: _verifyUserSettlement(handshake, settlement, userSignature)
  says: the user's own exit also needs a user-signed settlement
  for:
  - what
- id: release
  source: '0xad055a36d1f442170480a116184f38b800de4645'
  file: DTokenProtocolCurrentUpgradeable.sol
  lines:
  - 509
  - 510
  has: _releaseEscrow(handshake.userWallet, userRefund);
  says: settling pays the provider and refunds the user from the escrow
  for:
  - what
  - whose
- id: escrow-from
  source: '0xad055a36d1f442170480a116184f38b800de4645'
  file: DTokenProtocolCurrentUpgradeable.sol
  line: 321
  has: handshake.userWallet = msg.sender;
  says: the user who opens and funds the channel is its wallet
  for:
  - whose
- id: upgrade
  source: '0xad055a36d1f442170480a116184f38b800de4645'
  file: DTokenProtocolCurrentUpgradeable.sol
  line: 188
  has: function upgradeTo(address newImplementation) external onlyProxy onlyUpgradeAdmin {
  says: the upgrade admin can replace the code
  for:
  - action
  - justification
- id: admin
  call: '0xc706bd1f6f1457a8953241af64f93bd5406d751b'
  fn: upgradeAdmin()(address)
  is: '0x6973ce0b405637a704c0b367dbd3a302a26e2952'
  says: the upgrade admin is set
  for:
  - action
  - justification
- id: safe
  call: '0x6973ce0b405637a704c0b367dbd3a302a26e2952'
  fn: getThreshold()(uint256)
  is: '3'
  says: the admin is a Safe needing 3 owner signatures
  for:
  - action
  - justification
- id: balance
  call: '0x28219c4417d6095c66a04940d84cba13075b768b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc706bd1f6f1457a8953241af64f93bd5406d751b'
  is: '1000000000000000000000000000000'
  says: the escrow holds DTOKEN
  for:
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-c706bd1f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'moved: dToken payment-channel escrow (proxy of 0xad055a36): providers settle on spends the user signed
    per channel, checked with ecrecover only, no ERC-1271; a user whose wallet and session signer both take real
    code leaves the escrow stuck until the 3-of-3 admin Safe upgrades. Moved from signer-upgrade-only to signature-rechecked,
    LOW PQ-15 (a live admin upgrade fixes it). Holds 1e30 unpriced DTOKEN units. The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every _settle path goes through _verifyUserSettlement (ecrecover only, line 604, signer or wallet, line 467) or a breakup that needs it (365-378); the upgrade admin is a 3-of-3 Safe"
  claims: "b575e0192d97a59c809fe73aab434b83973f61951227451f07d50da9a2a5c6fd"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Providers settle on user-signed spends (341-350) via plain ecrecover (604, no gas cap); only the user's code could vouch; upgradeTo by admin Safe, threshold 3, settles the LOW fix"
  claims: "fd40d7b16153d411fb97f33aa3b653c59c13ee2e46aa320568cb10d3720fdd0d"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "e3efc8cd0e5ecd9b7166e3ea7c35f02112b72fb6c25a9fdc6325027280e5a957"
related: []
---

## What happens

This dToken escrow holds a user's tokens for a provider, which closes the channel with the user's last signed spend. If the user's wallet and session signer both take real code, those signed spends stop verifying and the escrow stays stuck until an upgrade; an EIP-7702 delegation keeps working.

## Evidence

- [_verifyUserSettlement](https://etherscan.io/address/0xad055a36d1f442170480a116184f38b800de4645#code) accepts a settlement only if ECDSA recovers the user's session signer or wallet.

## Reviewer notes

### Mechanism

providerSettleWithUserSettlement (lines 341-350) and challengeUserBreakupWithUserSettlement (380-396) pay the provider from the escrow on a user-signed cumulative spend; _verifyUserSettlement (460-469) recovers it with ecrecover (_recover, 589-606) and requires the session signer or the user wallet. The user's own exit, requestUserBreakupWithUserSettlement (365-378), also needs such a signature, after which the provider may challenge for 10 minutes. With both keys holding real code, no settlement verifies, and _settle (500-512), the only release, cannot be reached. upgradeTo/upgradeToAndCall (188-194) are callable by upgradeAdmin, a Safe 1.4.1 with threshold 3 of 3 owners.

Rated HIGH (R4, the owner, 2026-12-25): the escrow stays stuck without the update.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _recover (589-606) only calls ecrecover and has none.
- Ruled out: taken back without migrating: the user's breakup needs the same signature and the provider can challenge it for 10 minutes (line 22, 387).
- Ruled out: a stored signer that only an upgrade replaces (the row's old issue): the keys are set per channel by the user when opening it (line 321), so this is a voucher the provider holds, rated as such.
- Ruled out: which channels are open and what each user signed: needs logs; escrowedSupply and the token balance both read 1e30 DTOKEN units.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-25: re-rated LOW to HIGH (R4, the owner, 2026-12-25): the escrow stays stuck without the update.

