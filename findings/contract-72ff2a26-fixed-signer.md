---
id: contract-72ff2a26-fixed-signer
format: 2
title: No payee can be approved once the fixed signing key's account has real code
status: confirmed
severity: INFORMATIONAL
justification: Spent today. If the deployer funds it again and the fixed key has real code, no payee can be approved.
category: migration-notice
pattern: PQ-17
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
impact: liveness
action: Do not fund this escrow again once the signing key's account takes real code; deploy one with a new signing key.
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
  note: "tools/verify_card.py, another model, from --prepare: Funding succeeds from the deployer with the minimum plus fee; the cancellation can be taken back, and the payee's call then reaches the fixed-signer check; the signer is fixed with no ERC-1271 path."
  claims: "c9b2fc3ec0f451237e8b052b8c9fbd7ea161ce5007428d07652d92a03720b8da"
related: []
unfixed: third-party
checks:
- id: signer
  call: '0x72ff2a261ed1288113ffabc381352aedf35509e4'
  data: '0x582d2820'
  is: '0x0000000000000000000000004a59cf93bdbd43d83bcac1c57c1c2d380e92e464'
  says: the contract names 0x4a59cf93bdbd43d83bcac1c57c1c2d380e92e464 as its signer
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: constant
  bytecode: '0x72ff2a261ed1288113ffabc381352aedf35509e4'
  has: 7f0000000000000000000000004a59cf93bdbd43d83bcac1c57c1c2d380e92e464
  says: the signer is written into the code
  for:
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x72ff2a261ed1288113ffabc381352aedf35509e4'
  data: '0x194415a6'
  is: '0x000000000000000000000000f579a21c77499e454c83b07202ad73023fc89192'
  says: the contract names the deployer 0xf579a21c77499e454c83b07202ad73023fc89192 as its owner
  for:
  - what
  - whose
  - action
  - notes
- id: not-funded
  call: '0x72ff2a261ed1288113ffabc381352aedf35509e4'
  data: '0x134640b400000000000000000000000000000000000000000000000000003c30b592ce4600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041c11edf37a3a60fa3477c3c9851dd6e185c721861c70a829c08fc7ccad60bb622540ab3f27414d84c9bcd2df6758ec30fcafe3e97f9b4d9bd17773a7631c03d281c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xd5ef09ba'
  from: '0x1111111111111111111111111111111111111111'
  says: at the block an approval is refused because the escrow is not funded, before its signature is read
  for:
  - what
  - evidence-3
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
  - evidence-1
  - justification
  - action
  - notes
- id: no-1271
  bytecode: '0x72ff2a261ed1288113ffabc381352aedf35509e4'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
---

## What happens

This unverified escrow pays ETH to a payee who submits an approval signed by one key fixed in the code. It is spent and holds nothing, but its deployer can fund it again. If the key's account has real code by then, the payee's call fails and nobody can be approved.

## Evidence

- The [decompiled escrow](code/bbf0f67ea60f58129d29ceee4b518301fb6d46423001f1d2942d65afa7ef05c4.sol) recovers the signer of a payee's approval with ecrecover and pays only when it is the fixed key.
- The [contract](https://etherscan.io/address/0x72ff2a261ed1288113ffabc381352aedf35509e4#code) names one signing key, fixed in its code, and has no function that replaces it.
- The [contract](https://etherscan.io/address/0x72ff2a261ed1288113ffabc381352aedf35509e4) holds no ETH. Funding it again as its deployer passes the contract's own checks at the block.

## Reviewer notes

### Mechanism

The ETH form of 0x0c79f913e05fa33bd090e342fac8032ef90722fc's design, with its own signer, constants and shuffled selectors. The deployer 0xf579a21c77499e454c83b07202ad73023fc89192 funds it with 0xb8d68fba: an amount of at least 270,331,846,659,439 wei plus a fixed 0.013 ETH, sent with the call. The function wants only that the escrow is not funded now, sets the funded byte of slot 6 and clears the byte that marks it as settled. The deployer had also cancelled; it takes that back with 0xfd78edff. The payee's call (0x134640b4, `(uint256,bytes)`) recovers an approval with ecrecover, compares it with the signer constant 0x4a59cf93bdbd43d83bcac1c57c1c2d380e92e464 (getter 0x582d2820), pays the caller an advance and stores it; a second call pays the rest against a Groth16 proof. The payee submits a signature that is not its own, and only the key's own code can vouch for it.

### Checks

- eth_getCode at block 26,680,000: 13,838 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0x72ff2a261ed1288113ffabc381352aedf35509e4: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- Funding was run as a call from the deployer with the amount and the fixed 0.013 ETH, its balance raised: it passes. One wei below the minimum is refused.
- Ruled out: an ERC-1271 path; a setter for the signer (it is a constant of the code).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: the lead on #4657: a spent escrow whose signed path a new funding reopens is dormant and gets an entry. First read as closed, because only token funding had been tried.
