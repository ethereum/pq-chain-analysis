---
id: contract-72ff2a26-snark-verifier
format: 2
title: Escrow pays its last instalment against a proof a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: 'If it is funded again, a false proof releases the rest of the payment: the deployer''s own money. Spent today.'
category: classical-exposure
pattern: PQ-7
study: null
as_of: 2026-12-21
block: 26680000
contract:
  address: '0x72ff2a261ed1288113ffabc381352aedf35509e4'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/bbf0f67ea60f58129d29ceee4b518301fb6d46423001f1d2942d65afa7ef05c4.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: null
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
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a193-7f9f-7654-bc90-2a628ccb135a, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The escrow pays the stored payee against a Groth16 proof checked with the BN254 pairing precompile; the deployer withdrew and can fund it again after clearing cancellation; a new deployment fixes it."
  claims: "b06f92b2f6c77eea4895477757bed55339ff7feae13cb9bdc20ccf54b1797cd2"
related: []
checks:
- id: pairing
  bytecode: '0x72ff2a261ed1288113ffabc381352aedf35509e4'
  has: 6020816103008160085afa
  says: the code calls the BN254 pairing precompile on four pairs of points
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: withdrawn
  tx: '0x5af62368964cebc6382ff41aa1f62da168f0887443a6ad52a73f562f39e0756c'
  to: '0x72ff2a261ed1288113ffabc381352aedf35509e4'
  ok: true
  says: the deployer took the money back before anyone collected
  for:
  - evidence-2
  - notes
- id: owner
  call: '0x72ff2a261ed1288113ffabc381352aedf35509e4'
  data: '0x194415a6'
  is: '0x000000000000000000000000f579a21c77499e454c83b07202ad73023fc89192'
  says: the contract names the deployer 0xf579a21c77499e454c83b07202ad73023fc89192 as its owner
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
  - '0x72ff2a261ed1288113ffabc381352aedf35509e4'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: refund
  call: '0x72ff2a261ed1288113ffabc381352aedf35509e4'
  data: '0xb8d68fba0000000000000000000000000000000000000000000000000000f5dd89b10d6f'
  reverts_with: '0x201c04ab'
  from: '0xf579a21c77499e454c83b07202ad73023fc89192'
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
  call: '0x72ff2a261ed1288113ffabc381352aedf35509e4'
  data: '0xb8d68fba0000000000000000000000000000000000000000000000000000f5dd89b10d6f'
  reverts_with: '0x618bbdd5'
  from: '0x1111111111111111111111111111111111111111'
  says: nobody else can fund it
  for:
  - whose
  - notes
- id: takes-back
  call: '0x72ff2a261ed1288113ffabc381352aedf35509e4'
  data: '0xfd78edff'
  is: 0x
  from: '0xf579a21c77499e454c83b07202ad73023fc89192'
  says: the deployer can take its cancellation back by a direct call
  for:
  - what
  - evidence-3
  - notes
- id: reopen
  call: '0x72ff2a261ed1288113ffabc381352aedf35509e4'
  data: '0x134640b400000000000000000000000000000000000000000000000000003c30b592ce4600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041c11edf37a3a60fa3477c3c9851dd6e185c721861c70a829c08fc7ccad60bb622540ab3f27414d84c9bcd2df6758ec30fcafe3e97f9b4d9bd17773a7631c03d281c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x2e1018c0'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x72ff2a261ed1288113ffabc381352aedf35509e4':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000000000000000000000000000000441fe327c8718'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000000000000000000000000000002e2f6e5e148000'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000000000000000000000000000000441fe327c8718'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000001000000000000'
  says: with the deployer's funding in place, cancellation undone, the payee's call reaches the signature check
  for:
  - what
  - justification
  - notes
---

## What happens

This unverified escrow pays ETH to one approved payee, the last part against a zero-knowledge proof about a recent block. The proof system rests on the BN254 curve; whoever breaks its setup can make a false proof. The escrow is spent, but its deployer can fund it again.

## Evidence

- The [decompiled escrow](code/bbf0f67ea60f58129d29ceee4b518301fb6d46423001f1d2942d65afa7ef05c4.sol) checks a Groth16 proof with the BN254 pairing precompile before it pays.
- [The deployer](https://etherscan.io/tx/0x5af62368964cebc6382ff41aa1f62da168f0887443a6ad52a73f562f39e0756c) took the ETH back before a payee collected it.
- The [contract](https://etherscan.io/address/0x72ff2a261ed1288113ffabc381352aedf35509e4) holds no ETH. Funding it again as its deployer passes the contract's own checks at the block.

## Reviewer notes

### Mechanism

The ETH form of 0x0c79f913e05fa33bd090e342fac8032ef90722fc's design, with its own signer, constants and shuffled selectors. The deployer 0xf579a21c77499e454c83b07202ad73023fc89192 funds it with 0xb8d68fba: an amount of at least 270,331,846,659,439 wei plus a fixed 0.013 ETH, sent with the call. The function wants only that the escrow is not funded now, sets the funded byte of slot 6 and clears the byte that marks it as settled. The deployer had also cancelled; it takes that back with 0xfd78edff. 0x5f856166 (11 words) answers only the stored payee and verifies a compressed Groth16 proof over BN254 before it pays the rest. The verification key is fixed in the code. To be stored, the caller also needs the approval of the fixed key 0x4a59cf93bdbd43d83bcac1c57c1c2d380e92e464, which is another card. A new deployment fixes it: MEDIUM, as for the parent.

### Checks

- eth_getCode at block 26,680,000: 13,838 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0x72ff2a261ed1288113ffabc381352aedf35509e4: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- Funding was run as a call from the deployer with the amount and the fixed 0.013 ETH, its balance raised: it passes. One wei below the minimum is refused.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: the lead on #4657: a spent escrow that can be funded again mirrors both cards of 0x0c79f913. First read as closed, because only token funding had been tried.
