---
id: htlcerc20-f12a26a6-signed-shortcut-lost
format: 2
title: Claim accounts that take real code lose signed swap redemption
status: confirmed
severity: INFORMATIONAL
justification: Only a claim account that moves to real code loses signed redemption; it can still redeem by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf12a26a6cefc1f5a0772faf09f94c5e5662a3948'
  name: HTLCErc20
  code: verified
  code_url: https://etherscan.io/address/0xf12a26a6cefc1f5a0772faf09f94c5e5662a3948#code
  copies: 1
  upgradeable: 'no'
  admin: '0x64ed26195a557b87fca6461263944cf23ffd5782'
value:
  usd: 260
  whose: users
  basis: held
activity:
  txs_90d: 340
impact: liveness
action: Tell claimers whose accounts will take real code to redeem by calling redeem directly; their signed redemptions
  will fail.
evidence_level: source
checks:
- id: recover
  source: '0xf12a26a6cefc1f5a0772faf09f94c5e5662a3948'
  file: src/HTLCErc20.sol
  line: 269
  has: claimAddress = ECDSA.recover(digest, v, r, s);
  says: redeemBySig takes the claim address from an ECDSA recovery of the signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: keybysig
  source: '0xf12a26a6cefc1f5a0772faf09f94c5e5662a3948'
  file: src/HTLCErc20.sol
  lines:
  - 272
  - 274
  has: SwapKey key = _key(preimageHash, amount, token, sender, claimAddress, timelock);
  says: the recovered address must be the swap's claim address, or no active swap matches and the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: paycaller
  source: '0xf12a26a6cefc1f5a0772faf09f94c5e5662a3948'
  file: src/HTLCErc20.sol
  lines:
  - 282
  - 283
  has: Tokens go to msg.sender (the authorized caller), not claimAddress
  says: signed redemption pays the caller that submits it, the one the signature names
  for:
  - evidence-1
- id: ozzero
  source: '0xf12a26a6cefc1f5a0772faf09f94c5e5662a3948'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: an empty recovery is treated as an invalid signature, which recover turns into a revert
  for:
  - action
  - what
- id: direct
  source: '0xf12a26a6cefc1f5a0772faf09f94c5e5662a3948'
  file: src/HTLCErc20.sol
  lines:
  - 211
  - 214
  has: SwapKey key = _key(preimageHash, amount, token, sender, msg.sender, timelock);
  says: redeem uses the caller as the claim address, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paydirect
  source: '0xf12a26a6cefc1f5a0772faf09f94c5e5662a3948'
  file: src/HTLCErc20.sol
  lines:
  - 216
  - 222
  has: IERC20(token).safeTransfer(msg.sender, amount);
  says: redeem marks the swap redeemed and pays the claim address that called it
  for:
  - evidence-2
- id: locked
  call: '0xf12a26a6cefc1f5a0772faf09f94c5e5662a3948'
  fn: lockedAmounts(address)(uint256)
  args:
  - '0x18084fba666a33d37592fa2633fd49a74dd93a88'
  is: '4055058836254827'
  says: active swaps are owed 4,055,058,836,254,827 tBTC units
  for:
  - whose
- id: balance
  call: '0x18084fba666a33d37592fa2633fd49a74dd93a88'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf12a26a6cefc1f5a0772faf09f94c5e5662a3948'
  is: '4055058836254827'
  says: the contract holds exactly what active swaps are owed, so its tBTC belongs to swap parties
  for:
  - whose
- id: callerhash
  source: '0xf12a26a6cefc1f5a0772faf09f94c5e5662a3948'
  file: src/HTLCErc20.sol
  lines:
  - 262
  - 266
  has: msg.sender, destination, sweepToken, minAmountOut, callsHash
  says: the signed message includes the caller, so only the caller the claim address signed for can redeem with
    it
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
- who: r-f12a26a6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the signature cannot be submitted by anyone; it binds the caller (msg.sender in the signed
    Redeem struct), so it should say the claim address''s signature lets the caller it names redeem for it. (the
    card was edited after this answer)'
- who: reader-38, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HTLCErc20 (tBTC swaps): redeem pays the claim address that calls it with the preimage, no signature;
    redeemBySig recovers the claim address from an EIP-712 signature over the swap terms and the caller, and pays
    that caller. A claim account that takes real code loses only the signed path; refunds after the timelock need
    no signature. PQ-19, INFORMATIONAL (was LOW). Not PQ-15: the signature is checked in the same call that pays.
    Everything held (tBTC) equals lockedAmounts, so it is owed to active swaps. Refuter objection resolved by me:
    what-1 said anyone can submit the signature; the signed message includes msg.sender (lines 262-266), so it lets
    only the named caller redeem. Corrected what-1 and evidence-1, added that check. Refuter''s answer kept as refute-before-edit.json.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeemBySig recovers claimAddress with ECDSA.recover (HTLCErc20.sol:269, 272) and redeem lets the claim address take the same swap directly (lines 211-222); all checks pass"
  claims: "636d0216b395b12aa44d54e73234db1328fdba3f5cc3921f47633acfaf75fdc8"
related: []
---

## What happens

Swaps here lock tokens that the claim address takes by calling redeem itself, or by an ECDSA signature that lets the caller it names redeem for it. Once a claim account takes real code, its signature no longer recovers and signed redemption fails; a direct redeem still works.

## Evidence

- [redeemBySig](https://etherscan.io/address/0xf12a26a6cefc1f5a0772faf09f94c5e5662a3948#code) recovers the claim address from an ECDSA signature that names the caller, and pays that caller.
- [redeem](https://etherscan.io/address/0xf12a26a6cefc1f5a0772faf09f94c5e5662a3948#code) lets the claim address take the same swap by a direct call, with no signature.

## Reviewer notes

### Mechanism

redeemBySig (lines 244-284) builds an EIP-712 digest over the preimage, the swap terms, msg.sender, destination, sweepToken, minAmountOut and callsHash, and recovers claimAddress with OpenZeppelin ECDSA.recover, which reverts when ecrecover returns zero (ECDSA.sol lines 148-150, 172-173). The recovered address is placed in the swap key with the other terms (line 272); the swap must be Active, and the tokens go to msg.sender. Under EIP-8151 a claim account with real code recovers nothing, so the call reverts; an EIP-7702 delegation still recovers. redeem (lines 202-223) uses msg.sender as the claim address in the same key and pays msg.sender, so the claim account can take the same swap directly. Refund after the timelock (lines 293-323, 446) needs no signature; refundBySig only reverts (line 355). At the block the contract holds 4,055,058,836,254,827 tBTC units, equal to lockedAmounts for tBTC, so everything it holds is owed to active swaps.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a signature relied on earlier and checked later: the signature is checked in the same call that pays out (lines 258-283); in the replayed transaction a router calls redeemBySig and swaps the proceeds in one transaction, so nobody acts on it before the check.
- Ruled out: a failure with nobody migrating: the dossier's replay of tx 0x2b17c035…49b5 passes under EIP-8151 alone; ECDSA.recover forwards all gas to the precompile.
- Ruled out: an ERC-1271 path for a claim account with code: the verified source has no isValidSignature call.
- Ruled out: a secret checked as a key: the preimage is checked with sha256 (lines 209, 258), not with ecrecover.
- Ruled out: owner powers over swap funds: recoverExcessToken moves only the balance above lockedAmounts (lines 367-379), and that excess is zero at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
