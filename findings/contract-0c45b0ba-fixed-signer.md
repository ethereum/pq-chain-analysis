---
id: contract-0c45b0ba-fixed-signer
format: 2
title: No payee can be approved once the fixed signing key's account has real code
status: confirmed
severity: INFORMATIONAL
justification: Spent today. If the deployer funds it again and the fixed key has real code, no payee can be approved.
category: migration-notice
pattern: PQ-17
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
impact: liveness
action: Do not fund this escrow again once the signing key's account takes real code; deploy one with a new signing key.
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
  note: "tools/verify_card.py, another model, from --prepare: Funding succeeds from the deployer with the minimum plus fee; with the funded state override the payee's approval reaches the fixed-signer check; the signer is fixed and there is no ERC-1271 path."
  claims: "6ca957a34277a643e97b6fe2d7a1c87d7e67571e26b456eecadd8b61d07b74eb"
related: []
unfixed: third-party
checks:
- id: paid
  tx: '0xcd744c5b8810832d1157ee30085cba7e0b45f67b6dfe586c25156e8bb4dd08fd'
  to: '0x0c45b0bac27f61f44c779f42da499040d8398aa1'
  ok: true
  says: a payee sent the approval and was paid the advance
  for:
  - what
  - evidence-1
  - notes
- id: real
  call: '0x0c45b0bac27f61f44c779f42da499040d8398aa1'
  data: '0x318bbb0300000000000000000000000000000000000000000000000000003c30b592ce4600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041c11edf37a3a60fa3477c3c9851dd6e185c721861c70a829c38fc7ccad60bb622540ab3f27414d84c9bcd2df6758ec30fcafe3e97f9b4d9bd17773a7631c03d281c00000000000000000000000000000000000000000000000000000000000000'
  at: 26611250
  is: 0x
  from: '0x78c16c4717ef853c7ac885362f3c1dbf8c06e2a7'
  says: the same call passes one block earlier
  for:
  - what
  - evidence-1
  - notes
- id: changed
  call: '0x0c45b0bac27f61f44c779f42da499040d8398aa1'
  data: '0x318bbb0300000000000000000000000000000000000000000000000000003c30b592ce4600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041c11edf37a3a60fa3477c3c9851dd6e185c721861c70a829c08fc7ccad60bb622540ab3f27414d84c9bcd2df6758ec30fcafe3e97f9b4d9bd17773a7631c03d281c00000000000000000000000000000000000000000000000000000000000000'
  at: 26611250
  reverts_with: '0x2e1018c0'
  from: '0x78c16c4717ef853c7ac885362f3c1dbf8c06e2a7'
  says: with one digit of the signature changed it is refused as the wrong signer
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: signer
  call: '0x0c45b0bac27f61f44c779f42da499040d8398aa1'
  data: '0x24a81689'
  is: '0x000000000000000000000000b48d8f043c567c10d7d35b50f4b60017d3e95109'
  says: the contract names 0xb48d8f043c567c10d7d35b50f4b60017d3e95109 as its signer
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: constant
  bytecode: '0x0c45b0bac27f61f44c779f42da499040d8398aa1'
  has: 7f000000000000000000000000b48d8f043c567c10d7d35b50f4b60017d3e95109
  says: the signer is written into the code
  for:
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x0c45b0bac27f61f44c779f42da499040d8398aa1'
  data: '0x00afdb7d'
  is: '0x0000000000000000000000003d5ca9afb232493fc1e97daf4328857062b0133e'
  says: the contract names the deployer 0x3d5ca9afb232493fc1e97daf4328857062b0133e as its owner
  for:
  - what
  - whose
  - action
  - notes
- id: not-funded
  call: '0x0c45b0bac27f61f44c779f42da499040d8398aa1'
  data: '0x318bbb0300000000000000000000000000000000000000000000000000003c30b592ce4600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041c11edf37a3a60fa3477c3c9851dd6e185c721861c70a829c08fc7ccad60bb622540ab3f27414d84c9bcd2df6758ec30fcafe3e97f9b4d9bd17773a7631c03d281c00000000000000000000000000000000000000000000000000000000000000'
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
  - '0x0c45b0bac27f61f44c779f42da499040d8398aa1'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
  - evidence-3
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
  - evidence-1
  - justification
  - action
  - notes
- id: no-1271
  bytecode: '0x0c45b0bac27f61f44c779f42da499040d8398aa1'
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

- [A payee](https://etherscan.io/tx/0xcd744c5b8810832d1157ee30085cba7e0b45f67b6dfe586c25156e8bb4dd08fd) was paid here after sending an approval. With one digit of the signature changed, the same call is refused.
- The [contract](https://etherscan.io/address/0x0c45b0bac27f61f44c779f42da499040d8398aa1#code) names one signing key, fixed in its code, and has no function that replaces it.
- The [contract](https://etherscan.io/address/0x0c45b0bac27f61f44c779f42da499040d8398aa1) holds no ETH. Funding it again as its deployer passes the contract's own checks at the block.

## Reviewer notes

### Mechanism

The ETH form of 0x0c79f913e05fa33bd090e342fac8032ef90722fc's design, with its own signer, constants and shuffled selectors. The deployer 0x3d5ca9afb232493fc1e97daf4328857062b0133e funds it with 0x9cec4c6e: an amount of at least 180,105,769,623,068 wei plus a fixed 0.001377 ETH, sent with the call. The function wants only that the escrow is not funded now, sets the funded byte of slot 6 and clears the byte that marks it as settled. The payee's call (0x318bbb03, `(uint256,bytes)`) recovers an approval with ecrecover, compares it with the signer constant 0xb48d8f043c567c10d7d35b50f4b60017d3e95109 (getter 0x24a81689), pays the caller an advance and stores it; a second call pays the rest against a Groth16 proof. The payee submits a signature that is not its own, and only the key's own code can vouch for it.

### Checks

- eth_getCode at block 26,680,000: 14,097 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0x0c45b0bac27f61f44c779f42da499040d8398aa1: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- Funding was run as a call from the deployer with the amount and the fixed 0.001377 ETH, its balance raised: it passes. One wei below the minimum is refused.
- Ruled out: an ERC-1271 path; a setter for the signer (it is a constant of the code).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: the lead on #4657: a spent escrow whose signed path a new funding reopens is dormant and gets an entry. First read as closed, because only token funding had been tried.
