---
id: contract-c1c15ee1-snark-verifier
format: 2
title: Escrow pays its last instalment against a proof a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: 'If it is funded again, a false proof releases the rest of the payment: the deployer''s own money. Spent today.'
category: classical-exposure
pattern: PQ-7
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: '0xc1c15ee1b49bb1290c73fc37475615929314ec7d'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/a49646db458f9616a508fe2d89a86ca5ffc447f9cfb9ee71791ac7dd7ea53eaa.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Do not fund this escrow again; deploy one whose proof check uses a hash-based verifier.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a193-7f9f-7654-bc90-2a628ccb135a, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The escrow pays only the stored payee against a Groth16 proof checked with the BN254 pairing precompile; the deployer alone can fund it again, reopening the proof payout; a new deployment fixes it."
  claims: "8706831cc491943daa40bb4554c22daaef42fd4fcc6930795dc4e412ff4f505b"
related: []
checks:
- id: pairing
  bytecode: '0xc1c15ee1b49bb1290c73fc37475615929314ec7d'
  has: 6020816103008160085afa
  says: the code calls the BN254 pairing precompile on four pairs of points
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: collected
  tx: '0x34b430187d9cc781837da0be9b73add2d5a327a5133d67f48cb42498e245bdd2'
  to: '0xc1c15ee1b49bb1290c73fc37475615929314ec7d'
  ok: true
  says: a payee collected the rest with a proof
  for:
  - what
  - evidence-2
  - notes
- id: real
  call: '0xc1c15ee1b49bb1290c73fc37475615929314ec7d'
  data: '0xb71953b52190a13eeeb24e0e6d1651931c20e24bea904b68e6a66f5803191c0055c1289828e10156de1a94df2c1e3bcec45ce5cff05f41efdeb73eb201dca33a4f7ef3d20afe47c7e905a7b25e04271c7a9bb00baaf7ece73bc16e62bab5ce6c3989733e26051be1edf3dcdad89a82fdcb7c8be408fa51b891c9fd30de4f7ba42bbbd2b10d8c7cbe961dd8668fc2dd5048398c4e25e577c2adec4fb115744fa1131a09972f7ba491be8229c6ee708d92c2e9cb6789a7565f944621ce1904e32da2626714302574ba114b74c75c3af04937f29613fb994b37334d7197546645d2ba834d262690fb3bf7d8315cfeb3962bb91120c04f90313b56aa471aad903a111cefef66000000000000000000000000000000003f8cbcb1476076a6649c090c3c54747800000000000000000000000000000000b8c68b915770ec79181b2f289f84b6c6000000000000000000000000000000000000000000000000000000000195cfa9'
  at: 26595255
  is: 0x
  from: '0xfab4562091531c7eec0a2ac847e8e4c363fc521a'
  says: the same call passes one block earlier
  for:
  - what
  - evidence-2
  - notes
- id: changed
  call: '0xc1c15ee1b49bb1290c73fc37475615929314ec7d'
  data: '0xb71953b52190a13eeeb24e0e6d1651931c20e24bea904b68e6a66f5803191c0055c1289828e10156de1a94df2c1e3bcec45ce5cff05f41efdeb73eb201dca33a4f7ef3d20afe47c7e905a7b25e04271c7a9bb00baaf7ece73bc16e62bab5ce6c3989733e26051be1edf3dcdad89a82fdcb7c8be408fa51b891c9fd30de4f7ba42bbbd2b10d8c7cbe961dd8668fc20d5048398c4e25e577c2adec4fb115744fa1131a09972f7ba491be8229c6ee708d92c2e9cb6789a7565f944621ce1904e32da2626714302574ba114b74c75c3af04937f29613fb994b37334d7197546645d2ba834d262690fb3bf7d8315cfeb3962bb91120c04f90313b56aa471aad903a111cefef66000000000000000000000000000000003f8cbcb1476076a6649c090c3c54747800000000000000000000000000000000b8c68b915770ec79181b2f289f84b6c6000000000000000000000000000000000000000000000000000000000195cfa9'
  at: 26595255
  reverts_with: '0x7fcdd1f4'
  from: '0xfab4562091531c7eec0a2ac847e8e4c363fc521a'
  says: with one digit of the proof changed it is refused
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - notes
- id: collect-other
  call: '0xc1c15ee1b49bb1290c73fc37475615929314ec7d'
  data: '0xb71953b52190a13eeeb24e0e6d1651931c20e24bea904b68e6a66f5803191c0055c1289828e10156de1a94df2c1e3bcec45ce5cff05f41efdeb73eb201dca33a4f7ef3d20afe47c7e905a7b25e04271c7a9bb00baaf7ece73bc16e62bab5ce6c3989733e26051be1edf3dcdad89a82fdcb7c8be408fa51b891c9fd30de4f7ba42bbbd2b10d8c7cbe961dd8668fc2dd5048398c4e25e577c2adec4fb115744fa1131a09972f7ba491be8229c6ee708d92c2e9cb6789a7565f944621ce1904e32da2626714302574ba114b74c75c3af04937f29613fb994b37334d7197546645d2ba834d262690fb3bf7d8315cfeb3962bb91120c04f90313b56aa471aad903a111cefef66000000000000000000000000000000003f8cbcb1476076a6649c090c3c54747800000000000000000000000000000000b8c68b915770ec79181b2f289f84b6c6000000000000000000000000000000000000000000000000000000000195cfa9'
  at: 26595255
  reverts_with: '0xded7c80c'
  from: '0x1111111111111111111111111111111111111111'
  says: a caller that is not the stored payee is refused
  for:
  - what
  - notes
- id: owner
  call: '0xc1c15ee1b49bb1290c73fc37475615929314ec7d'
  data: '0x9b4b922d'
  is: '0x0000000000000000000000003d5ca9afb232493fc1e97daf4328857062b0133e'
  says: the contract names the deployer 0x3d5ca9afb232493fc1e97daf4328857062b0133e as its owner
  for:
  - what
  - whose
  - justification
  - action
  - notes
- id: empty
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc1c15ee1b49bb1290c73fc37475615929314ec7d'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: refund
  call: '0xc1c15ee1b49bb1290c73fc37475615929314ec7d'
  data: '0x0ab94425000000000000000000000000000000000000000000000000000437d781452125'
  reverts_with: '0x201c04ab'
  from: '0x3d5ca9afb232493fc1e97daf4328857062b0133e'
  says: funding it again as the deployer passes the caller, state and minimum checks and stops only at the ETH that must come with the
    call
  for:
  - what
  - evidence-3
  - justification
  - whose
  - action
  - notes
- id: refund-other
  call: '0xc1c15ee1b49bb1290c73fc37475615929314ec7d'
  data: '0x0ab94425000000000000000000000000000000000000000000000000000437d781452125'
  reverts_with: '0x618bbdd5'
  from: '0x1111111111111111111111111111111111111111'
  says: nobody else can fund it
  for:
  - whose
  - notes
- id: reopen
  call: '0xc1c15ee1b49bb1290c73fc37475615929314ec7d'
  data: '0xef465ea200000000000000000000000000000000000000000000000000003c30b592ce4600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041c11edf37a3a60fa3477c3c9851dd6e185c721861c70a829c08fc7ccad60bb622540ab3f27414d84c9bcd2df6758ec30fcafe3e97f9b4d9bd17773a7631c03d281c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x2e1018c0'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xc1c15ee1b49bb1290c73fc37475615929314ec7d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000000000000000000000000000000728456edb9f0d'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x00000000000000000000000000000000000000000000000000025c70eadf0c00'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000000000000000000000000000000728456edb9f0d'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000001000000000001'
  says: with the deployer's funding in place, the payee's call reaches the signature check
  for:
  - what
  - justification
  - notes
---

## What happens

This unverified escrow pays ETH to one approved payee, the last part against a zero-knowledge proof about a recent block. The proof system rests on the BN254 curve; whoever breaks its setup can make a false proof. The escrow is spent, but its deployer can fund it again.

## Evidence

- The [decompiled escrow](code/a49646db458f9616a508fe2d89a86ca5ffc447f9cfb9ee71791ac7dd7ea53eaa.sol) checks a Groth16 proof with the BN254 pairing precompile before it pays.
- [A payee](https://etherscan.io/tx/0x34b430187d9cc781837da0be9b73add2d5a327a5133d67f48cb42498e245bdd2) collected the rest of the payment here with such a proof. With one digit of the proof changed, the same call is refused.
- The [contract](https://etherscan.io/address/0xc1c15ee1b49bb1290c73fc37475615929314ec7d) holds no ETH. Funding it again as its deployer passes the contract's own checks at the block.

## Reviewer notes

### Mechanism

The ETH form of 0x0c79f913e05fa33bd090e342fac8032ef90722fc's design, with its own signer, constants and shuffled selectors. The deployer 0x3d5ca9afb232493fc1e97daf4328857062b0133e funds it with 0x0ab94425: an amount of at least 1,187,298,633,130,277 wei plus a fixed 0.000665 ETH, sent with the call. The function wants only that the escrow is not funded now, sets the funded byte of slot 6 and clears the byte that marks it as settled. 0xb71953b5 (11 words) answers only the stored payee and verifies a compressed Groth16 proof over BN254 before it pays the rest. The verification key is fixed in the code. To be stored, the caller also needs the approval of the fixed key 0x187ae7803c1b76477c1d4db3459ab37c9f321e1d, which is another card. A new deployment fixes it: MEDIUM, as for the parent.

### Checks

- eth_getCode at block 26,680,000: 14,193 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0xc1c15ee1b49bb1290c73fc37475615929314ec7d: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- Funding was run as a call from the deployer with the amount and the fixed 0.000665 ETH, its balance raised: it passes. One wei below the minimum is refused.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: the lead on #4657: a spent escrow that can be funded again mirrors both cards of 0x0c79f913. First read as closed, because only token funding had been tried.
