---
id: walletsimple-d2ddb846-wallets-fixed-signers
format: 2
title: Old BitGo-style wallet locks its ETH if all three signers move to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer calls the wallet directly instead of signing; locks only once all three migrate.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38'
  name: WalletSimple
  label: 'DeFiato: Wallet 2'
  code: verified
  code_url: https://etherscan.io/address/0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 529
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Have two signers move the wallet's funds to a wallet whose signers can change before all three signer accounts
  take real code.
evidence_level: source
checks:
- id: fixed-signers
  source: '0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38'
  file: WalletSimple.sol
  line: 134
  has: signers = allowedSigners;
  says: the signers are set once, in the constructor
  for:
  - action
  - justification
  - what
- id: onlysigner
  source: '0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38'
  file: WalletSimple.sol
  lines:
  - 155
  - 160
  has: if (!isSigner(msg.sender)) {
  says: sending requires the caller to be a signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38'
  file: WalletSimple.sol
  line: 335
  has: return ecrecover(operationHash, v, r, s);
  says: the second signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: notself
  source: '0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38'
  file: WalletSimple.sol
  lines:
  - 294
  - 297
  has: if (otherSigner == msg.sender) {
  says: the recovered signer must differ from the caller
  for:
  - evidence-1
  - justification
  - what
- id: s0
  call: '0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x6fc1b26473badf8876220ac68991a8bdbec445de'
  says: signer 1
  for:
  - action
  - what
  - whose
- id: s1
  call: '0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x978a1a2843f1f13b91a63a5e32ada00c9c928785'
  says: signer 2
  for:
  - action
  - what
  - whose
- id: s2
  call: '0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x4c6f5638dd85f5fee01313d2fb1ea970a370daa9'
  says: signer 3
  for:
  - action
  - what
  - whose
- id: s3
  call: '0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - action
  - what
- id: c0
  code: '0x6fc1b26473badf8876220ac68991a8bdbec445de'
  is: empty
  says: signer 1 has no code
  for:
  - what
- id: c1
  code: '0x978a1a2843f1f13b91a63a5e32ada00c9c928785'
  is: empty
  says: signer 2 has no code
  for:
  - what
- id: c2
  code: '0x4c6f5638dd85f5fee01313d2fb1ea970a370daa9'
  is: empty
  says: signer 3 has no code
  for:
  - what
- id: no1271a
  bytecode: '0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: no1271b
  bytecode: '0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38'
  is: '220997745609828044'
  says: the wallet holds 0.22 ETH
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-d2ddb846, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Verified BitGo WalletSimple (0.22 ETH): onlySigner checks the caller, a second signer''s ECDSA
    signature is recovered and must differ from it; signers set in the constructor only. Re-rated HIGH to INFORMATIONAL,
    PQ-17 (the author filed PQ-19; the reader applied the family''s PQ-17 ruling, as every payout still needs a
    recovered signature): locks only once all three signers have real code. Refuter agreed with the mechanism.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the fixed signers lose; one signer sends sendMultiSig/sendMultiSigToken itself (onlySigner, WalletSimple.sol:198; a caller check, no recovery), and the second signer's wallet vouches for its signature in that transaction (recovery :335, must differ from the caller :294); ETH leaves by call.value with all gas to a signed destination (:205)."
related: []
---

## What happens

This wallet holds 0.22 ETH and pays out when one of its three fixed signers calls it and a second signer approves with an ECDSA signature. A signer whose account takes real code can still be the caller; funds lock only once all three signers take real code. An EIP-7702 delegation keeps working.

## Evidence

- [sendMultiSig](https://etherscan.io/address/0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38#code) requires the caller to be a signer and recovers a different second signer with ecrecover.

## Reviewer notes

### Mechanism

sendMultiSig and sendMultiSigToken (lines 191-241) carry the onlySigner modifier (lines 155-160), so msg.sender must be one of the three signers stored once by the constructor (line 134; the constructor requires exactly three). verifyMultiSig (lines 266-300) recovers a second signer with ecrecover via recoverAddressFromSignature (line 335), requires it to be a signer and different from the caller (line 294). Under EIP-8151 a signer whose account takes real code is no longer recovered as the second signer, but it can still call sendMultiSig itself, since onlySigner reads the caller, with another signer's ECDSA signature as the second. Any two signers can still pay out while at least one signer has no real code; once all three take real code, no signature recovers and the ETH and tokens stay locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A send by direct call alone: every send still needs the second signer's ECDSA signature, and the caller cannot also be the recovered signer (line 294).
- Ruled out: An ERC-1271 path: neither ERC-1271 selector is in the runtime code.
- Ruled out: A replaceable signer set: signers are written only in the constructor (line 134); no function changes them.
- Ruled out: Signers already with real code: all three signers are empty accounts at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
