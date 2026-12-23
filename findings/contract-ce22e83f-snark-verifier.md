---
id: contract-ce22e83f-snark-verifier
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
  address: '0xce22e83f4181d6b4ae9acdc961f2ff68ff446ca2'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/b608501321e9bd159941f5f845d219b4f3145a5682087e042970d01bc7de6850.sol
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
  claims: "c5a48c42793f4739208aac5ab6268dce54d9c2d46c146e94fdc3af34e8a135b6"
related: []
checks:
- id: pairing
  bytecode: '0xce22e83f4181d6b4ae9acdc961f2ff68ff446ca2'
  has: 6020816103008160085afa
  says: the code calls the BN254 pairing precompile on four pairs of points
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: collected
  tx: '0x84b00681aa3e94e97b471dfa4f605a83b092d292e59bb12bca19b175a6b537dc'
  to: '0xce22e83f4181d6b4ae9acdc961f2ff68ff446ca2'
  ok: true
  says: a payee collected the rest with a proof
  for:
  - what
  - evidence-2
  - notes
- id: real
  call: '0xce22e83f4181d6b4ae9acdc961f2ff68ff446ca2'
  data: '0xc3aeef1526efd1be8e1a0a858a13fecf5d7b2f6f348c5e57d844bb585409ff6480cf594904b9929e9f47533e12dbbb79bb107257e4f5ea0a8d7978c8d8909cabe6c6cf870e0ab7fb2adb3dc1a1050c202ff3c0cff5516bb3e6737f68013e113dfd215aa92de60865b250d0318bdc7435e4562515bc0534371b29d1bbab85252359b2bfc91e3c968a070a5546c4ff309c8cd2d7a1f03fb072a6e6c68bbc5fcc5a5ff41a860ac514b10ef0b6982c0c952d5d5a84abab26f9c032464bf6ab63a403910a02c31a48f25da10f76ae72e78c70eb090574a580c1de99dfec90f6e19c7a94d1ad370ffcf8b540bee077f1dcb528de7a473d7cbeab3d7e1d73b859f5a859f5868a90000000000000000000000000000000004a551e644af21923b9d1853b06a1b86a000000000000000000000000000000005f28e33bf13957186c54d186896197c9000000000000000000000000000000000000000000000000000000000196a866'
  at: 26650753
  is: 0x
  from: '0x978e9aea9717e581473b1f6a9c1d039739a15677'
  says: the same call passes one block earlier
  for:
  - what
  - evidence-2
  - notes
- id: changed
  call: '0xce22e83f4181d6b4ae9acdc961f2ff68ff446ca2'
  data: '0xc3aeef1526efd1be8e1a0a858a13fecf5d7b2f6f348c5e57d844bb585409ff6480cf594904b9929e9f47533e12dbbb79bb107257e4f5ea0a8d7978c8d8909cabe6c6cf870e0ab7fb2adb3dc1a1050c202ff3c0cff5516bb3e6737f68013e113dfd215aa92de60865b250d0318bdc7435e4562515bc0534371b29d1bbab85252359b2bfc91e3c968a070a5546c4ff009c8cd2d7a1f03fb072a6e6c68bbc5fcc5a5ff41a860ac514b10ef0b6982c0c952d5d5a84abab26f9c032464bf6ab63a403910a02c31a48f25da10f76ae72e78c70eb090574a580c1de99dfec90f6e19c7a94d1ad370ffcf8b540bee077f1dcb528de7a473d7cbeab3d7e1d73b859f5a859f5868a90000000000000000000000000000000004a551e644af21923b9d1853b06a1b86a000000000000000000000000000000005f28e33bf13957186c54d186896197c9000000000000000000000000000000000000000000000000000000000196a866'
  at: 26650753
  reverts_with: '0x7fcdd1f4'
  from: '0x978e9aea9717e581473b1f6a9c1d039739a15677'
  says: with one digit of the proof changed it is refused
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - notes
- id: collect-other
  call: '0xce22e83f4181d6b4ae9acdc961f2ff68ff446ca2'
  data: '0xc3aeef1526efd1be8e1a0a858a13fecf5d7b2f6f348c5e57d844bb585409ff6480cf594904b9929e9f47533e12dbbb79bb107257e4f5ea0a8d7978c8d8909cabe6c6cf870e0ab7fb2adb3dc1a1050c202ff3c0cff5516bb3e6737f68013e113dfd215aa92de60865b250d0318bdc7435e4562515bc0534371b29d1bbab85252359b2bfc91e3c968a070a5546c4ff309c8cd2d7a1f03fb072a6e6c68bbc5fcc5a5ff41a860ac514b10ef0b6982c0c952d5d5a84abab26f9c032464bf6ab63a403910a02c31a48f25da10f76ae72e78c70eb090574a580c1de99dfec90f6e19c7a94d1ad370ffcf8b540bee077f1dcb528de7a473d7cbeab3d7e1d73b859f5a859f5868a90000000000000000000000000000000004a551e644af21923b9d1853b06a1b86a000000000000000000000000000000005f28e33bf13957186c54d186896197c9000000000000000000000000000000000000000000000000000000000196a866'
  at: 26650753
  reverts_with: '0xded7c80c'
  from: '0x1111111111111111111111111111111111111111'
  says: a caller that is not the stored payee is refused
  for:
  - what
  - notes
- id: owner
  call: '0xce22e83f4181d6b4ae9acdc961f2ff68ff446ca2'
  data: '0x16ec6321'
  is: '0x000000000000000000000000ba03b05569561f20be0c1738910a84e0132e640c'
  says: the contract names the deployer 0xba03b05569561f20be0c1738910a84e0132e640c as its owner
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
  - '0xce22e83f4181d6b4ae9acdc961f2ff68ff446ca2'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: refund
  call: '0xce22e83f4181d6b4ae9acdc961f2ff68ff446ca2'
  data: '0x30838eb50000000000000000000000000000000000000000000000000001d7c50a9e5c4a'
  reverts_with: '0x201c04ab'
  from: '0xba03b05569561f20be0c1738910a84e0132e640c'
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
  call: '0xce22e83f4181d6b4ae9acdc961f2ff68ff446ca2'
  data: '0x30838eb50000000000000000000000000000000000000000000000000001d7c50a9e5c4a'
  reverts_with: '0x618bbdd5'
  from: '0x1111111111111111111111111111111111111111'
  says: nobody else can fund it
  for:
  - whose
  - notes
- id: reopen
  call: '0xce22e83f4181d6b4ae9acdc961f2ff68ff446ca2'
  data: '0xf3a16bb900000000000000000000000000000000000000000000000000003c30b592ce4600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041c11edf37a3a60fa3477c3c9851dd6e185c721861c70a829c08fc7ccad60bb622540ab3f27414d84c9bcd2df6758ec30fcafe3e97f9b4d9bd17773a7631c03d281c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x2e1018c0'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xce22e83f4181d6b4ae9acdc961f2ff68ff446ca2':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000004eb6761347874'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000000000000000000000000000000278cc93b20400'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000004eb6761347874'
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

- The [decompiled escrow](code/b608501321e9bd159941f5f845d219b4f3145a5682087e042970d01bc7de6850.sol) checks a Groth16 proof with the BN254 pairing precompile before it pays.
- [A payee](https://etherscan.io/tx/0x84b00681aa3e94e97b471dfa4f605a83b092d292e59bb12bca19b175a6b537dc) collected the rest of the payment here with such a proof. With one digit of the proof changed, the same call is refused.
- The [contract](https://etherscan.io/address/0xce22e83f4181d6b4ae9acdc961f2ff68ff446ca2) holds no ETH. Funding it again as its deployer passes the contract's own checks at the block.

## Reviewer notes

### Mechanism

The ETH form of 0x0c79f913e05fa33bd090e342fac8032ef90722fc's design, with its own signer, constants and shuffled selectors. The deployer 0xba03b05569561f20be0c1738910a84e0132e640c funds it with 0x30838eb5: an amount of at least 518,716,263,390,282 wei plus a fixed 0.000696 ETH, sent with the call. The function wants only that the escrow is not funded now, sets the funded byte of slot 6 and clears the byte that marks it as settled. 0xc3aeef15 (11 words) answers only the stored payee and verifies a compressed Groth16 proof over BN254 before it pays the rest. The verification key is fixed in the code. To be stored, the caller also needs the approval of the fixed key 0x86e15d97bce40b7e0d5568409b5c64482d5a53dd, which is another card. A new deployment fixes it: MEDIUM, as for the parent.

### Checks

- eth_getCode at block 26,680,000: 13,995 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0xce22e83f4181d6b4ae9acdc961f2ff68ff446ca2: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- Funding was run as a call from the deployer with the amount and the fixed 0.000696 ETH, its balance raised: it passes. One wei below the minimum is refused.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: the lead on #4657: a spent escrow that can be funded again mirrors both cards of 0x0c79f913. First read as closed, because only token funding had been tried.
