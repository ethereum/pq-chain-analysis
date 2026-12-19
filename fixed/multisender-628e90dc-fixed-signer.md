---
id: multisender-628e90dc-fixed-signer
format: 2
title: Multisender signed payouts stop once a fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed payouts need both fixed signers; a source wallet can still send its own tokens directly, so
  nothing locks.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x628e90dc1f4b21b84df4b51402b4fce270a12746'
  name: Multisender
  code: verified
  code_url: https://etherscan.io/address/0x628e90dc1f4b21b84df4b51402b4fce270a12746#code
  copies: 2
  family: dcb5a3b61a89a69b0a6e347ac89edb4c
  admin: '0xb7bc72a8fa1cfc41850b2cafc418971ae361b866'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 33
impact: liveness
action: Keep both signer accounts plain or on an EIP-7702 delegation, or deploy a new Multisender with new signers
  before either takes real code.
evidence_level: source
checks:
- id: imm
  source: '0x628e90dc1f4b21b84df4b51402b4fce270a12746'
  file: src/Multisender.sol
  lines:
  - 61
  - 62
  has: address private immutable _SIGN_0;
  says: both signer addresses are immutables set at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x628e90dc1f4b21b84df4b51402b4fce270a12746'
  file: src/Multisender.sol
  lines:
  - 236
  - 242
  has: if (recovered1 != _SIGN_1) revert NotWhitelisted(recovered1);
  says: each signed request needs ECDSA signatures from both fixed signers
  for:
  - evidence-1
  - justification
  - what
- id: s1-eoa
  code: '0x008a05d15d6906e79f11c472901e2ba88833bc6e'
  is: empty
  says: the second signer's account has no code
  for:
  - action
- id: send
  source: '0x628e90dc1f4b21b84df4b51402b4fce270a12746'
  file: src/Multisender.sol
  lines:
  - 530
  - 536
  has: _executeSend(msg.sender, id, token, recipient, amount, false);
  says: send moves the caller's own tokens without any signature
  for:
  - justification
  - what
- id: exec
  source: '0x628e90dc1f4b21b84df4b51402b4fce270a12746'
  file: src/Multisender.sol
  line: 563
  has: _HOLDER.execute(token, from, recipient, amount);
  says: signed and direct sends both pull from the source wallet through the Holder
  for:
  - justification
  - what
- id: pull
  source: '0x628e90dc1f4b21b84df4b51402b4fce270a12746'
  file: src/Holder.sol
  line: 55
  has: _safeTransferFrom(token, from, to, amount);
  says: the Holder pulls tokens from the source wallet with transferFrom
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x628e90dc1f4b21b84df4b51402b4fce270a12746'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: signers
  call: '0x628e90dc1f4b21b84df4b51402b4fce270a12746'
  fn: isSigner(address)(bool)
  args:
  - '0x008a05d15d6906e79f11c472901e2ba88833bc6e'
  is: 'true'
  says: 0x008a05d1 is a signer
  for:
  - action
- id: signer0
  call: '0x628e90dc1f4b21b84df4b51402b4fce270a12746'
  fn: isSigner(address)(bool)
  args:
  - '0x18777eb6c43b42f8a6588ab9acc4ec2c367a129e'
  is: 'true'
  says: 0x18777eb6 is a signer
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-628e90dc, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Multisender: payouts out of a source wallet need ECDSA signatures from two signers fixed at deployment,
    so signed payouts stop if either takes code; the source wallet can still send its own tokens with send(), so
    nothing locks. PQ-17, not PQ-19: the signers are a constant third party with no direct path (PR #94''s verifier;
    patterns.md step 3). Re-rated MEDIUM to INFORMATIONAL. Its refuter agreed on the facts; the reader changed the
    pattern after the verifier.'
related: []
---

## What happens

Executors move tokens out of a source wallet only with ECDSA signatures from two signers fixed at deployment. If either signer's account takes real code, signed payouts revert; an EIP-7702 delegation keeps working. The source wallet can still send its tokens itself with send.

## Evidence

- [_verifySignatures](https://etherscan.io/address/0x628e90dc1f4b21b84df4b51402b4fce270a12746#code) requires slot 0 to recover _SIGN_0 and slot 1 _SIGN_1, both immutable.

## Reviewer notes

### Mechanism

sendMultisig, sendIndividualBatchMultisig, sendBatchMultisig, the test twins and revoke call _verifySignatures (lines 233-243), which recovers two ECDSA signatures and compares them with the immutables _SIGN_0 and _SIGN_1 (no setter). The fund paths call Holder.execute, which pulls tokens from the source wallet with transferFrom. send and sendIndividualBatch run the same _execute paths with from = msg.sender and no signature. The contract holds no ETH; tokens stay in the source wallets until pulled.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: tryRecover only, compared with the immutables.
- Ruled out: a rotation: _SIGN_0 and _SIGN_1 are immutable and the code is not a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
