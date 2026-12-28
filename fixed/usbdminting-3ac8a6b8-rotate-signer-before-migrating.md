---
id: usbdminting-3ac8a6b8-rotate-signer-before-migrating
format: 2
title: USBD mint orders from delegated signers stop if those signers take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a delegated signer moves its account to real code; the benefactor can replace that
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7'
  name: USBDMinting
  code: verified
  code_url: https://etherscan.io/address/0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb87c15326874df06979ad168411cc8f3dc4701a9'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Tell benefactors to add a delegated signer with no code (initiate, then accept) before a current one moves
  to real code.
evidence_level: source
checks:
- id: mintcall
  source: '0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7'
  file: src/minting/USBDMinting.sol
  line: 237
  has: verifyMintOrder(order, signature);
  says: mint verifies the signed mint order
  for:
  - what
- id: redeemcall
  source: '0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7'
  file: src/minting/USBDMinting.sol
  line: 307
  has: verifyRedeemOrder(order, signature);
  says: redeem verifies the signed redeem order
  for:
  - what
- id: path
  source: '0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7'
  file: src/minting/USBDMinting.sol
  line: 1297
  has: if (benefactor.code.length == 0 || _delegatesPerBenefactor[benefactor].length() > 0) {
  says: the ECDSA branch is taken for a benefactor without code or with any delegate
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7'
  file: src/minting/USBDMinting.sol
  line: 1299
  has: ECDSA.tryRecover(orderHash, signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7'
  file: src/minting/USBDMinting.sol
  lines:
  - 1306
  - 1311
  has: statusPerDelegatePerBenefactor[signer][benefactor]
  says: the recovered signer must be the benefactor or an accepted delegate
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7'
  file: src/minting/USBDMinting.sol
  line: 1318
  has: SignatureChecker.isValidERC1271SignatureNow(benefactor, orderHash, signature)
  says: ERC-1271 is used only after the ECDSA branch is skipped
  for:
  - evidence-1
- id: remove
  source: '0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7'
  file: src/minting/USBDMinting.sol
  lines:
  - 1019
  - 1031
  has: _delegatesPerBenefactor[msg.sender].remove(delegate);
  says: a benefactor removes its own delegate
  for:
  - action
  - evidence-2
  - justification
- id: initiate
  source: '0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7'
  file: src/minting/USBDMinting.sol
  lines:
  - 996
  - 1009
  has: statusPerDelegatePerBenefactor[delegate][msg.sender] = DelegatedSignerStatus.PENDING;
  says: a benefactor proposes a new delegate
  for:
  - action
  - evidence-2
- id: accept
  source: '0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7'
  file: src/minting/USBDMinting.sol
  lines:
  - 1041
  - 1052
  has: statusPerDelegatePerBenefactor[msg.sender][benefactor] = DelegatedSignerStatus.ACCEPTED;
  says: the proposed delegate accepts
  for:
  - action
  - evidence-2
- id: pull
  source: '0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7'
  file: src/minting/USBDMinting.sol
  line: 368
  has: IERC20(order.asset).safeTransferFrom(order.benefactor, lastCustodian, remaining);
  says: a mint moves the benefactor's own collateral
  for:
  - whose
- id: active
  storage: '0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000101'
  says: 'globalConfig: minting and redeeming are both active'
  for:
  - evidence-3
- id: n1
  storage: '0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7'
  slot: '0x30bad8dcf6e5720a3013ce0cf53647af9fb87041ac879e6159aac4e7b75ecd08'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: benefactor 0xb87c1532 has two delegates (length of its delegate set, mapping slot 17)
  for:
  - evidence-3
- id: d1
  call: '0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7'
  fn: statusPerDelegatePerBenefactor(address,address)(uint8)
  args:
  - '0x44c87cf328b4433163b7504298a2f916c0158ecb'
  - '0xb87c15326874df06979ad168411cc8f3dc4701a9'
  is: 2
  says: 0x44c87cf3 is an accepted delegate of benefactor 0xb87c1532
  for:
  - evidence-3
- id: d1code
  code: '0x44c87cf328b4433163b7504298a2f916c0158ecb'
  is: empty
  says: that delegate's account holds no code
  for:
  - evidence-3
- id: d2
  call: '0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7'
  fn: statusPerDelegatePerBenefactor(address,address)(uint8)
  args:
  - '0x01ce7a5fecfb463052c3110d69383de063b50088'
  - '0xf92c1f3702d60943552352de9d98189cba899796'
  is: 2
  says: 0x01ce7a5f is an accepted delegate of benefactor 0xf92c1f37
  for:
  - evidence-3
- id: d2code
  code: '0x01ce7a5fecfb463052c3110d69383de063b50088'
  is: empty
  says: that delegate's account holds no code
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-3ac8a6b8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: removing a delegate does not keep orders working; the card should tell benefactors to
    add a delegate without code (initiateDelegatedSigner, acceptDelegatedSigner) or, for a contract benefactor,
    remove all delegates so ERC-1271 applies, which they can also do after the migration (the card was edited after
    this answer)'
- who: reader-76, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; USBDMinting checks a benefactor''s accepted delegated signers by
    ECDSA only (benefactors without delegates go to ERC-1271). Reader corrected the action per the refuter''s one
    objection: add a code-less delegate (initiate, accept); removing one does not keep orders working.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature: ECDSA only for benefactors with delegates, 1271 only without; initiate/accept/remove exist; state stated: minting and redeeming on, delegates code-less"
  claims: "c697f6b7c0b8127c2319063523783e1a8b7acb06a08d0c9a136f8809fbfc1715"
related: []
---

## What happens

USBD's minting contract mints and redeems on orders a benefactor signs; for a benefactor with delegated signers it accepts only an ECDSA signature of the benefactor or an accepted delegate. A delegate whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7#code) recovers the signer with ECDSA when the benefactor has delegates; ERC-1271 is asked only of a contract without any.
- [removeDelegatedSigner](https://etherscan.io/address/0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7#code) lets a benefactor drop a delegate; initiateDelegatedSigner and acceptDelegatedSigner add a new one.
- [Minting and redeeming are on](https://etherscan.io/address/0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7#readContract), and benefactors have accepted delegates whose accounts hold no code.

## Reviewer notes

### Mechanism

mint (line 237) and redeem (line 307), callable only by MINTER_ROLE and REDEEMER_ROLE, verify an EIP-712 order signed for order.benefactor. _verifySignature (lines 1291-1321) takes the ECDSA branch when the benefactor has no code or has any delegate (line 1297): it recovers the signer (line 1299) and accepts it only if it equals the benefactor or has status ACCEPTED for that benefactor (lines 1306-1311). Only a benefactor with code and no delegates is asked through ERC-1271 (line 1318). Delegates are added by the benefactor with initiateDelegatedSigner and accepted by the delegate with acceptDelegatedSigner; the benefactor removes one with removeDelegatedSigner (lines 996-1052). At the block, benefactor 0xb87c1532 (also the default admin) has two accepted delegates, 0xf92c1f37 one and 0x9f94ffd6 three, read from the delegate sets in storage slot 17; the delegates read hold no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a delegate with code: delegates are only compared after ECDSA recovery (lines 1306-1311).
- Ruled out: A benefactor that moves to real code with no delegates is not affected: it switches to the ERC-1271 branch (lines 1297, 1318). One with delegates loses its own ECDSA signature but its delegates still sign, and it can remove them to fall back to ERC-1271.
- Ruled out: A rated issue: an order is checked in the same call that uses it, nobody has acted on it before, and the recovery goes through OpenZeppelin ECDSA with all gas; no replay is listed.
- Ruled out: The latest traced mints (benefactor 0xec5347b8, a contract without delegates) take the ERC-1271 branch, which matches no recovery in those transactions.
- Ruled out: No copies or proxies of this code are listed; the address itself is in use (22 calls in 90 days).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: initiateDelegatedSigner is self-scoped, each caller only writes its own delegate entry for itself as benefactor; no authorization bypass. Holds.
