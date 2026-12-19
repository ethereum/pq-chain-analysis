---
id: walletsimple-a0cccb2b-wallets-fixed-signers
format: 2
title: Old BitGo-style wallet locks if all three signers move to real code
status: confirmed
severity: INFORMATIONAL
justification: A signer whose account takes real code still sends as the caller; funds lock only once all three
  signers have real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa0cccb2b4e2b8e6377502add514c6f3be4f21776'
  name: WalletSimple
  code: verified
  code_url: https://etherscan.io/address/0xa0cccb2b4e2b8e6377502add514c6f3be4f21776#code
  copies: 2
  family: 3a6666e31d3629befd6e847981899569
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: funds-locked
action: Have a signer move the wallet's funds to a wallet with changeable signers before all three signer accounts
  take real code.
evidence_level: source
checks:
- id: fixed-signers
  source: '0xa0cccb2b4e2b8e6377502add514c6f3be4f21776'
  file: WalletSimple.sol
  line: 136
  has: signers = allowedSigners;
  says: the signers are set once in the constructor
  for:
  - action
  - justification
  - what
- id: onlysigner
  source: '0xa0cccb2b4e2b8e6377502add514c6f3be4f21776'
  file: WalletSimple.sol
  lines:
  - 157
  - 160
  has: if (!isSigner(msg.sender)) {
  says: sending requires the caller to be a signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xa0cccb2b4e2b8e6377502add514c6f3be4f21776'
  file: WalletSimple.sol
  line: 337
  has: return ecrecover(operationHash, v, r, s);
  says: the second signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: notself
  source: '0xa0cccb2b4e2b8e6377502add514c6f3be4f21776'
  file: WalletSimple.sol
  line: 296
  has: if (otherSigner == msg.sender) {
  says: the recovered signer must differ from the caller
  for:
  - evidence-1
  - justification
  - what
- id: s0
  call: '0xa0cccb2b4e2b8e6377502add514c6f3be4f21776'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x833ed24c21cc3165956cc7fad9f31ec1bb2a049f'
  says: signer 1
  for:
  - action
  - what
  - whose
- id: s1
  call: '0xa0cccb2b4e2b8e6377502add514c6f3be4f21776'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x0c3335265c25e85ca30da24d2d07f24c713a6fce'
  says: signer 2
  for:
  - action
  - what
  - whose
- id: s2
  call: '0xa0cccb2b4e2b8e6377502add514c6f3be4f21776'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x53a152f6b91ef9e310c993c05a20ab9d0d9559f9'
  says: signer 3
  for:
  - action
  - what
  - whose
- id: s3
  call: '0xa0cccb2b4e2b8e6377502add514c6f3be4f21776'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - notes
- id: c0
  code: '0x833ed24c21cc3165956cc7fad9f31ec1bb2a049f'
  is: empty
  says: signer 1 has no code
  for:
  - what
- id: c1
  code: '0x0c3335265c25e85ca30da24d2d07f24c713a6fce'
  is: empty
  says: signer 2 has no code
  for:
  - what
- id: c2
  code: '0x53a152f6b91ef9e310c993c05a20ab9d0d9559f9'
  is: empty
  says: signer 3 has no code
  for:
  - what
- id: no-1271
  bytecode: '0xa0cccb2b4e2b8e6377502add514c6f3be4f21776'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa0cccb2b4e2b8e6377502add514c6f3be4f21776'
  is: '1000'
  says: the wallet holds 1,000 wei
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-a0cccb2b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Verified BitGo-style wallet (1,000 wei; 7 calls in 90 days): every send needs one signer to call
    and a second signer''s recovered signature; exactly three stored signers, none with code. Re-rated HIGH to INFORMATIONAL,
    PQ-17: locks only once all three have real code. Refuter agreed with no objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose and a signer sends: sendMultiSig and sendMultiSigToken accept only a signer as caller (WalletSimple.sol:157-162,200,232), and a signer whose account has real code can still be that caller with no signature; the co-signer's wallet vouches for its signature from its own code, called first in the same transaction by the calling signer, before the ecrecover check (WalletSimple.sol:292-296,337); outgoing ETH uses call.value with all gas (WalletSimple.sol:207), and signers are fixed in the constructor (WalletSimple.sol:136)."
related: []
---

## What happens

This wallet, still in use but holding almost no ETH, pays out when one of three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still be the caller; funds lock only once all three signer accounts take real code. An EIP-7702 delegation keeps working.

## Evidence

- [sendMultiSig](https://etherscan.io/address/0xa0cccb2b4e2b8e6377502add514c6f3be4f21776#code) requires the caller to be a signer and recovers a second signer with ecrecover.

## Reviewer notes

### Mechanism

sendMultiSig and sendMultiSigToken carry onlySigner (lines 157-160), so msg.sender must be one of the three signers stored once by the constructor (line 136). verifyMultiSig recovers the second signer with ecrecover (line 337) and requires it to be a signer other than the caller (line 296). Under EIP-8151 a signer whose account has real code can no longer be the recovered second signer, but can still be the caller with an unmigrated signer's signature. Only when all three signers (signers(0..2) at the block: 0x833ed24c, 0x0c333526, 0x53a152f6, all without code) have real code does no valid pair remain.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Same act by a direct call alone: every transfer still needs a second signer's ECDSA signature, and the recovered signer cannot be the caller (line 296).
- Ruled out: An ERC-1271 path: the runtime code has no isValidSignature selector.
- Ruled out: A replaceable signer set: signers are written only in the constructor (line 136); signers(3) reverts, so there are exactly three.
- Ruled out: The other address running this code: this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
