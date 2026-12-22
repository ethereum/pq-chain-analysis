---
id: contract-df14fc4c-rotate-signer-before-migrating
format: 2
title: Reward payout claims stop if the payout signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the payout signer's account takes real code; governance opens the payout windows.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xdf14fc4ca9e7bf76ae2debe85d0bb41897ab87d1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xdf14fc4ca9e7bf76ae2debe85d0bb41897ab87d1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 4947
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have governance open new payout windows under a fresh signer before the current signer key takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: "0xdf14fc4ca9e7bf76ae2debe85d0bb41897ab87d1"
  has: 868401526040830152606082015282805260015afa
  says: the code lays out a digest, v, r and s and STATICCALLs precompile 1, ecrecover
  for: [what, evidence-1]
- id: name
  bytecode: "0xdf14fc4ca9e7bf76ae2debe85d0bb41897ab87d1"
  has: 506f636b6574447261676f6e735265776172645061796f7574
  says: its EIP-712 domain is named PocketDragonsRewardPayout
  for: [what]
- id: claim-tx
  tx: "0x16011027024feaa53ea89c20365fcc093edafe6b274253a0feb127652a3477d0"
  to: "0xdf14fc4ca9e7bf76ae2debe85d0bb41897ab87d1"
  ok: true
  says: a real claim (0x76a9c791) paid its caller
  for: [what, evidence-1]
- id: claim-other
  call: "0xdf14fc4ca9e7bf76ae2debe85d0bb41897ab87d1"
  data: "0x76a9c79124ae49dc474c18c2fdfeac23ac6c5e95c362a45ae309caed0e500e4b37e44f38cdbbfb60c952bd7104fea66ec1aa45a9e54c90e82cc52fb1b0648f511abb575d000000000000000000000000709cb02707536728e331b70a23c971c4c057c04f000000000000000000000000709cb02707536728e331b70a23c971c4c057c04f000000000000000000000000000000000000000000000000000c6f3b40b6c0000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000007fffffffd535c2e3efec4e36b62aefb24bd0086e84577b6953e76cf844e0cfb1f7cf69990000000000000000000000000000000000000000000000000000000001958fd500000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041d5644320e87cc7d9ce33528ca10af6aa98e4e441e82fb347005205e5d0623c627f61195e4ebbfd8b411d452986ec1807b59ba1d1853a360996756e6bda67ae4b1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x82b42900"
  says: a claim sent by anyone but its recipient is refused (Unauthorized)
  for: [what]
- id: no-1271
  bytecode: "0xdf14fc4ca9e7bf76ae2debe85d0bb41897ab87d1"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what]
- id: open-other
  call: "0xdf14fc4ca9e7bf76ae2debe85d0bb41897ab87d1"
  data: "0x9ffcfab300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x82b42900"
  says: opening a payout window (0x9ffcfab3) is refused to anyone but governance
  for: [evidence-2, action]
- id: governance
  call: "0xdf14fc4ca9e7bf76ae2debe85d0bb41897ab87d1"
  fn: governance()(address)
  is: "0x32f0419ec1d455b904a8c0aea88ee7c613f8cf0d"
  says: governance is 0x32f0...cf0d
  for: [evidence-2, action]
- id: gov-threshold
  call: "0x32f0419ec1d455b904a8c0aea88ee7c613f8cf0d"
  fn: getThreshold()(uint256)
  is: "2"
  says: a Safe with a threshold of 2
  for: [evidence-2]
- id: allocated
  call: "0xdf14fc4ca9e7bf76ae2debe85d0bb41897ab87d1"
  fn: allocated()(uint256)
  is: "3503268601308444511"
  says: 3.50 ETH are allocated to open windows
  for: [evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: window-open
  call: "0xdf14fc4ca9e7bf76ae2debe85d0bb41897ab87d1"
  data: "0x276e76dbcdbbfb60c952bd7104fea66ec1aa45a9e54c90e82cc52fb1b0648f511abb575d"
  is: "0x00000000000000000000000051af913aee2e133c93033cd15daaa362884314fed535c2e3efec4e36b62aefb24bd0086e84577b6953e76cf844e0cfb1f7cf6999000000000000000000000000000000000000000000000000000000006b1abe70000000000000000000000000000000000000000000000000309e1c3b55c4f75f000000000000000000000000000000000000000000000000016345785d8a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e100000000000000000000000000000000000000000000000001bc16d674ec800000000000000000000000000000000000000000000000000000000000000079d9a0000000000000000000000000000000000000000000000000055167ffaef8aff"
  says: "the window governance opened is stored, with the signer 0x51af913a"
  for: [notes]
- id: reopen-refused
  call: "0xdf14fc4ca9e7bf76ae2debe85d0bb41897ab87d1"
  data: "0x9ffcfab3cdbbfb60c952bd7104fea66ec1aa45a9e54c90e82cc52fb1b0648f511abb575d000000000000000000000000000000000000000000000000000000000000beefd535c2e3efec4e36b62aefb24bd0086e84577b6953e76cf844e0cfb1f7cf6999000000000000000000000000000000000000000000000000000000006b1abe700000000000000000000000000000000000000000000000003782dace9d900000000000000000000000000000000000000000000000000000016345785d8a00000000000000000000000000000000000000000000000000000000000000000e100000000000000000000000000000000000000000000000001bc16d674ec80000"
  from: "0x32f0419ec1d455b904a8c0aea88ee7c613f8cf0d"
  reverts_with: "0xc52a9bd3"
  says: "governance cannot reopen that window with another signer"
  for: [notes, justification]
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
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A real claim recovered the window's signer 0x51af913a, which windows(id) stores; governance cannot reopen the window with another signer (0xc52a9bd3), only open new ones."
  claims: "be512bbc224bdd949363c429017f9b1a8473c4b0eb73caaff417ad0d445f0c13"
related: []
---

## What happens

This unverified reward contract pays ETH to a recipient who calls with a signature from a payout signer, recovered with
ECDSA; governance, a Safe, opens the payout windows. If the signer key's account takes real code, claims stop until
governance opens windows under another signer.

## Evidence

- [A real claim](https://etherscan.io/tx/0x16011027024feaa53ea89c20365fcc093edafe6b274253a0feb127652a3477d0) paid its
  caller; the code calls the ecrecover precompile and has no ERC-1271 check.
- [The contract](https://etherscan.io/address/0xdf14fc4ca9e7bf76ae2debe85d0bb41897ab87d1#readContract) names governance, a 2-of-3 Safe that alone opens
  windows, and has 3.50 ETH allocated.

## Reviewer notes

### Mechanism

The code is unverified. claim (0x76a9c791) requires the caller to be the recipient, recovers an EIP-712 signature with
the ecrecover precompile and compares it with the signer that governance stored when it opened the window (0x9ffcfab3,
governance only, in the decompiled code). In the real claim cited, the precompile returned `0x51af913a`, a key with no
code and nonce 0. Under EIP-8151 a signer whose account has real code is not recovered, so its window's claims stop.

### Checks

- Header facts at block 26,590,000; row 629 of the post-snapshot rows (#465, task #604), family `0xbbb00054`.
- 16 claims since block 26,438,000, 13 of them through the relayer `0xdb9b1e94`; governance opened the windows in one
  Safe transaction at block 26,578,760.
- Governance's own call to 0x9ffcfab3, reopening the open window with the signer 0xbeef, reverts 0xc52a9bd3: an open window keeps its signer, and governance can only open new windows.
- Not checked: which state 0x47ee14ea names; a replayed claim from its recipient returns it whatever its nonce, authorization word or nullifier, before any signature matters, and the finding does not rest on it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #604).
- 2026-12-09: second reading for #709 (parithosh:01a257b2-5f1e): governance cannot change an open window's signer (the reopen reverts); questions answered.
