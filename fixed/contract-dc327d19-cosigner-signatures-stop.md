---
id: contract-dc327d19-cosigner-signatures-stop
format: 2
title: Multisig account's cosigner signatures stop if signers take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; its ECDSA signatures then stop counting.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xdc327d1961ab48dd7fb70f36e11cb0b5c971e4d6"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0cd5bcb6bd80384bcccaa7e1c7a80067c5fac93bb06987a8ac4445d9afea262a.sol
  proxy_of: "0xe253b523e799a7e49e1ecd865f6fd792a280b7d2"
  copies: 12
  family: "0x0cd5bcb6bd80384bcccaa7e1c7a80067c5fac93bb06987a8ac4445d9afea262a"
  upgradeable: "no"
  admin:
value:
  usd: 5
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Move funds with the signer-only calls, which need no signature; co-signed operations stop once a co-signer's
  account takes code.
evidence_level: onchain
checks:
- id: signers
  call: "0xdc327d1961ab48dd7fb70f36e11cb0b5c971e4d6"
  fn: getSigners()(address[])
  is: ["0x35f92446ae50ba1dcdeeefab7fdb6e53876a82cf", "0x602327971ac25ab98eaf5fd830978b23fe827c30", "0xb81630de5a454668356981457dda04cd24e3da8d"]
  says: the account has three signers
  for: [what, evidence-2]
- id: threshold
  call: "0xdc327d1961ab48dd7fb70f36e11cb0b5c971e4d6"
  fn: signerThreshold()(uint256)
  is: "2"
  says: two of them must agree
  for: [what, evidence-2]
- id: signer-codes
  code: "0x602327971ac25ab98eaf5fd830978b23fe827c30"
  is: empty
  says: the signers are plain keys (this one, and the next check)
  for: [justification]
- id: signer-codes-2
  code: "0xb81630de5a454668356981457dda04cd24e3da8d"
  is: empty
  says: the third signer is a plain key too
  for: [justification]
- id: only-signer
  call: "0xdc327d1961ab48dd7fb70f36e11cb0b5c971e4d6"
  data: "0x4a6a76be00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x813daa50"
  says: its operations are refused to anyone but a signer (OnlySigner)
  for: [what, evidence-1]
- id: signer-passes
  call: "0xdc327d1961ab48dd7fb70f36e11cb0b5c971e4d6"
  data: "0x4a6a76be00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x35f92446ae50ba1dcdeeefab7fdb6e53876a82cf"
  reverts_with: "0x947d5a84"
  says: a signer passes that gate and reaches the checks of the signed input (InvalidLength on empty input)
  for: [what, evidence-1]
- id: ecrecover
  bytecode: "0xe253b523e799a7e49e1ecd865f6fd792a280b7d2"
  has: 60015afa
  says: the code calls the ecrecover precompile
  for: [what, evidence-1]
- id: no-1271
  bytecode: "0xe253b523e799a7e49e1ecd865f6fd792a280b7d2"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what, evidence-1]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: threshold-numerator
  call: "0xdc327d1961ab48dd7fb70f36e11cb0b5c971e4d6"
  data: "0x80a7308a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: the threshold numerator reads 2
  for: [notes]
- id: threshold-denominator
  call: "0xdc327d1961ab48dd7fb70f36e11cb0b5c971e4d6"
  data: "0x0664f7f0"
  is: "0x0000000000000000000000000000000000000000000000000000000000000003"
  says: the threshold denominator reads 3
  for: [notes]
- id: initialize-spent
  call: "0xdc327d1961ab48dd7fb70f36e11cb0b5c971e4d6"
  data: "0x2dac3b210000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0xf92ee8a9"
  says: initialize refuses to run again (InvalidInitialization), so the signers and the threshold are fixed at construction
  for: [action, notes]
- id: send-caller-gate
  call: "0xdc327d1961ab48dd7fb70f36e11cb0b5c971e4d6"
  data: "0x3501d6b60000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x813daa50"
  says: the send paths are refused to anyone but a signer too (OnlySigner)
  for: [what, evidence-1]
- id: send-no-signature
  call: "0xdc327d1961ab48dd7fb70f36e11cb0b5c971e4d6"
  data: "0x3501d6b60000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x35f92446ae50ba1dcdeeefab7fdb6e53876a82cf"
  reverts_with: "0x947d5a84"
  says: a lone signer passes the send path's caller gate and reaches its argument checks, with no signature asked (InvalidLength on empty lists)
  for: [what, action, notes]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Sends are caller-gated without a signature; co-signed operations recover ecrecover signatures, no ERC-1271; signers and threshold are fixed (initialize spent, constants 2 and 3), so nothing locks."
  claims: "6a34b34fdbe867b8f7ae20ba9eb0c48675045cfb52411337dd45db91a9da5282"
related: []
---

## What happens

The account's sends need only a caller in the signer map and keep working when signers' accounts take code. Its three
co-signed operations recover a co-signer's ECDSA signature with ecrecover, no ERC-1271, and stop once both other
signers have taken code. Signers and threshold are fixed.

## Evidence

- [The account](https://etherscan.io/address/0xdc327d1961ab48dd7fb70f36e11cb0b5c971e4d6#code) refuses operations from anyone but a signer; its unverified code
  calls ecrecover and has no ERC-1271 check.
- [The account](https://etherscan.io/address/0xdc327d1961ab48dd7fb70f36e11cb0b5c971e4d6#readContract) names three signers, two of whom must agree.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of unverified code `0xe253b523` (EIP-712 domain "MultisigAccount"); a heimdall
decompile sits at `code/0cd5bcb6bd80384bcccaa7e1c7a80067c5fac93bb06987a8ac4445d9afea262a.sol`. Of its 33 selectors,
nine are signer-only, among them batch native send (0x3501d6b6), token send (0x6cf38670) and arbitrary execution
(0xa8bf8348), which check only the caller against the signer map — no signature — so they keep working when a signer's
account has code (the map is keyed by address, which code does not change). Three operations take a submitting signer
(checked by caller), a named co-signer that must also be a signer (reverts 0x9c8d2cd2), a per-kind nonce (InvalidNonce),
a deadline (ExpiredDeadline) and a list of (v, r, s) signatures, each recovered with ecrecover and required to be a
signer; there is no ERC-1271 selector. The submitting signer is not signature-verified, so one co-signature completes
the 2-of-3 threshold. The signer map is written only in `initialize` (the decompiled functions only read it) and no
selector is a setter; the threshold is derived from compile-time constants (numerator 2, denominator 3), so signers and
threshold are fixed at construction.

### Checks

- Header facts at block 26,590,000; 12 accounts created in blocks 26,438,000 to 26,588,999 run this code (the
  post-snapshot rows of #465; two implementations with identical code). This one holds the most, $5.
- The first signer has nonce 243, the other two nonce 0; none has code.
- The function names are not public; the gates were read by calls (OnlySigner, InvalidLength).
- The threshold reads 2 with numerator 2 and denominator 3, by raw calls at block 26,590,000; the decompile shows the
  signer map written only in `initialize` and no setter among the 33 selectors, and `initialize` refuses to run again.
- All five calls this account has received (Blockscout, every transaction of the first signer) used signer-only
  selectors; the co-signed path has never been used.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #531, family 21 of the post-snapshot rows).
- 2026-12-09: confirmed (task #673); both questions settled: the submitting signer counts toward the threshold (it is
  map-gated by caller, so one co-signature completes 2-of-3), and signers and threshold are fixed at construction (the
  map is written only in `initialize`, the threshold comes from compile-time constants, `initialize` refuses to run
  again, no selector is a setter). The send paths ask no signature, so funds never lock.
