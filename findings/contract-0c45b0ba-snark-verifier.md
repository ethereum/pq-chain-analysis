---
id: contract-0c45b0ba-snark-verifier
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
  address: '0x0c45b0bac27f61f44c779f42da499040d8398aa1'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/883eb44a620add225f08dc3d1cb3eb1bbedcbd0e85f5151352445cc0df2a05ff.sol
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
  claims: "e80dc729227c7bd140a1e4c9e5d5593df878094508799da0d408b751e705a272"
related: []
checks:
- id: pairing
  bytecode: '0x0c45b0bac27f61f44c779f42da499040d8398aa1'
  has: 6020816103008160085afa
  says: the code calls the BN254 pairing precompile on four pairs of points
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: collected
  tx: '0x29ee6c03458884d2dace6230aefff7fa5ac8c7fe06f862bcba4f966b4cab1939'
  to: '0x0c45b0bac27f61f44c779f42da499040d8398aa1'
  ok: true
  says: a payee collected the rest with a proof
  for:
  - what
  - evidence-2
  - notes
- id: real
  call: '0x0c45b0bac27f61f44c779f42da499040d8398aa1'
  data: '0xbcfea821238a8bc63469ee0825166224a1c04b9cb5b7edf6ca64f0d5d4c10914dcdc9975210f7ccd70b1936b662c321f0b5c97de8afb20b30371d6e283a3dc8c47ee86da12ee6d5cb24eefb80966f2f2b255ea6f1f877a0712e663dd2a641377596a20f20b254ad02794bab4d80d4194496f2fc99ccfb27a3da585d3dda863c7c2be708b0e181f8372f34e28906eb5d198ac141fbad346e3ae7570825d655698ea56781f0ea30070adbbf337e263c9eb99b02d288c781fc5a34442d1f579c6211f5ddf501a3868e2ccbf1d47571819c6acc7b7cd35ec90181f80c7710a20fe93037ceb0518635d8c0e1e50439639575c2ba64be52fc17376aabe807985e5144dd8f3318000000000000000000000000000000000f4040f62473900d8706f9b7d719e382f00000000000000000000000000000000ba256e373eaa1f8bb30fd0409c0a3dfc0000000000000000000000000000000000000000000000000000000001960e5c'
  at: 26611307
  is: 0x
  from: '0x78c16c4717ef853c7ac885362f3c1dbf8c06e2a7'
  says: the same call passes one block earlier
  for:
  - what
  - evidence-2
  - notes
- id: changed
  call: '0x0c45b0bac27f61f44c779f42da499040d8398aa1'
  data: '0xbcfea821238a8bc63469ee0825166224a1c04b9cb5b7edf6ca64f0d5d4c10914dcdc9975210f7ccd70b1936b662c321f0b5c97de8afb20b30371d6e283a3dc8c47ee86da12ee6d5cb24eefb80966f2f2b255ea6f1f877a0712e663dd2a641377596a20f20b254ad02794bab4d80d4194496f2fc99ccfb27a3da585d3dda863c7c2be708b0e181f8372f34e28906e05d198ac141fbad346e3ae7570825d655698ea56781f0ea30070adbbf337e263c9eb99b02d288c781fc5a34442d1f579c6211f5ddf501a3868e2ccbf1d47571819c6acc7b7cd35ec90181f80c7710a20fe93037ceb0518635d8c0e1e50439639575c2ba64be52fc17376aabe807985e5144dd8f3318000000000000000000000000000000000f4040f62473900d8706f9b7d719e382f00000000000000000000000000000000ba256e373eaa1f8bb30fd0409c0a3dfc0000000000000000000000000000000000000000000000000000000001960e5c'
  at: 26611307
  reverts_with: '0x7fcdd1f4'
  from: '0x78c16c4717ef853c7ac885362f3c1dbf8c06e2a7'
  says: with one digit of the proof changed it is refused
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - notes
- id: collect-other
  call: '0x0c45b0bac27f61f44c779f42da499040d8398aa1'
  data: '0xbcfea821238a8bc63469ee0825166224a1c04b9cb5b7edf6ca64f0d5d4c10914dcdc9975210f7ccd70b1936b662c321f0b5c97de8afb20b30371d6e283a3dc8c47ee86da12ee6d5cb24eefb80966f2f2b255ea6f1f877a0712e663dd2a641377596a20f20b254ad02794bab4d80d4194496f2fc99ccfb27a3da585d3dda863c7c2be708b0e181f8372f34e28906eb5d198ac141fbad346e3ae7570825d655698ea56781f0ea30070adbbf337e263c9eb99b02d288c781fc5a34442d1f579c6211f5ddf501a3868e2ccbf1d47571819c6acc7b7cd35ec90181f80c7710a20fe93037ceb0518635d8c0e1e50439639575c2ba64be52fc17376aabe807985e5144dd8f3318000000000000000000000000000000000f4040f62473900d8706f9b7d719e382f00000000000000000000000000000000ba256e373eaa1f8bb30fd0409c0a3dfc0000000000000000000000000000000000000000000000000000000001960e5c'
  at: 26611307
  reverts_with: '0xded7c80c'
  from: '0x1111111111111111111111111111111111111111'
  says: a caller that is not the stored payee is refused
  for:
  - what
  - notes
- id: owner
  call: '0x0c45b0bac27f61f44c779f42da499040d8398aa1'
  data: '0x00afdb7d'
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
  - '0x0c45b0bac27f61f44c779f42da499040d8398aa1'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: refund
  call: '0x0c45b0bac27f61f44c779f42da499040d8398aa1'
  data: '0x9cec4c6e0000000000000000000000000000000000000000000000000000a3ce246b9e1c'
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
  call: '0x0c45b0bac27f61f44c779f42da499040d8398aa1'
  data: '0x9cec4c6e0000000000000000000000000000000000000000000000000000a3ce246b9e1c'
  reverts_with: '0x618bbdd5'
  from: '0x1111111111111111111111111111111111111111'
  says: nobody else can fund it
  for:
  - whose
  - notes
- id: reopen
  call: '0x0c45b0bac27f61f44c779f42da499040d8398aa1'
  data: '0x318bbb0300000000000000000000000000000000000000000000000000003c30b592ce4600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041c11edf37a3a60fa3477c3c9851dd6e185c721861c70a829c08fc7ccad60bb622540ab3f27414d84c9bcd2df6758ec30fcafe3e97f9b4d9bd17773a7631c03d281c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x2e1018c0'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x0c45b0bac27f61f44c779f42da499040d8398aa1':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000003af528d989707'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000000000000000000000000000000004e45d77cf2c00'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000003af528d989707'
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

- The [decompiled escrow](code/883eb44a620add225f08dc3d1cb3eb1bbedcbd0e85f5151352445cc0df2a05ff.sol) checks a Groth16 proof with the BN254 pairing precompile before it pays.
- [A payee](https://etherscan.io/tx/0x29ee6c03458884d2dace6230aefff7fa5ac8c7fe06f862bcba4f966b4cab1939) collected the rest of the payment here with such a proof. With one digit of the proof changed, the same call is refused.
- The [contract](https://etherscan.io/address/0x0c45b0bac27f61f44c779f42da499040d8398aa1) holds no ETH. Funding it again as its deployer passes the contract's own checks at the block.

## Reviewer notes

### Mechanism

The ETH form of 0x0c79f913e05fa33bd090e342fac8032ef90722fc's design, with its own signer, constants and shuffled selectors. The deployer 0x3d5ca9afb232493fc1e97daf4328857062b0133e funds it with 0x9cec4c6e: an amount of at least 180,105,769,623,068 wei plus a fixed 0.001377 ETH, sent with the call. The function wants only that the escrow is not funded now, sets the funded byte of slot 6 and clears the byte that marks it as settled. 0xbcfea821 (11 words) answers only the stored payee and verifies a compressed Groth16 proof over BN254 before it pays the rest. The verification key is fixed in the code. To be stored, the caller also needs the approval of the fixed key 0xb48d8f043c567c10d7d35b50f4b60017d3e95109, which is another card. A new deployment fixes it: MEDIUM, as for the parent.

### Checks

- eth_getCode at block 26,680,000: 14,097 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0x0c45b0bac27f61f44c779f42da499040d8398aa1: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- Funding was run as a call from the deployer with the amount and the fixed 0.001377 ETH, its balance raised: it passes. One wei below the minimum is refused.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: the lead on #4657: a spent escrow that can be funded again mirrors both cards of 0x0c79f913. First read as closed, because only token funding had been tried.
