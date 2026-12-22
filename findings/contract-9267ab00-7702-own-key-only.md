---
id: contract-9267ab00-7702-own-key-only
format: 2
title: Account's signed batches stop if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68'
  is: delegation
  target: '0x605eabda2e627021bc08d0f2e48eb3b775eee836'
  says: the account's code is an EIP-7702 delegation to this logic
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68'
  is: 128
  says: 'the account''s transaction nonce is 128: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: sel
  bytecode: '0x605eabda2e627021bc08d0f2e48eb3b775eee836'
  has: 63b0b49641
  says: the code pushes selector 0xb0b49641, the signed batch entry
  for:
  - what
- id: own
  bytecode: '0x605eabda2e627021bc08d0f2e48eb3b775eee836'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146106f057
  says: ADDRESS is compared for equality with the recovered signer; only equality goes on
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-self
  bytecode: '0x605eabda2e627021bc08d0f2e48eb3b775eee836'
  has: 63353e6aec
  says: the code pushes selector 0x353e6aec, the unsigned batch entry
  for:
  - evidence-2
- id: self
  bytecode: '0x605eabda2e627021bc08d0f2e48eb3b775eee836'
  has: 5b3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461030857
  says: ADDRESS is compared for equality with CALLER; only equality goes on
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: bal-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68'
  is: '8045258841666'
  says: the account holds 0.000008045258841666 WETH
  for:
  - evidence-3
- id: owner
  storage: '0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the account owner slot 0 is address 0; changeOwner cannot pass its gate
  for:
  - notes
- id: batch-nonce
  call: '0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68'
  data: '0xaffed0e0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the account batch nonce in slot 1 is 1 at the block
  for:
  - notes
- id: recip
  call: '0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68'
  data: '0x66d003ac'
  is: '0x000000000000000000000000461f3851332a07408d08a75a65439cccc4a2e2f7'
  says: recipient() returns the fixed recipient 0x461f3851...
  for:
  - notes
- id: recv
  bytecode: '0x605eabda2e627021bc08d0f2e48eb3b775eee836'
  has: '5b5f4790505f811161019557'
  says: the fallback checks SELFBALANCE before sweeping
  for:
  - notes
- id: recip-const
  bytecode: '0x605eabda2e627021bc08d0f2e48eb3b775eee836'
  has: '7f000000000000000000000000461f3851332a07408d08a75a65439cccc4a2e2f7'
  says: the fallback sends the ETH balance to the fixed recipient 0x461f3851...
  for:
  - notes
- id: ecrec
  bytecode: '0x605eabda2e627021bc08d0f2e48eb3b775eee836'
  has: '6020604051602081039080840390855afa15'
  says: the signed batch recovers the signer through the ecrecover precompile
  for:
  - evidence-1
  - what
- id: chg-call
  call: '0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68'
  data: '0xa6f9dae100000000000000000000000000000000000000000000000000000000000000b1'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Caller is not owner
  says: changeOwner from a non-owner reverts Caller is not owner
  for:
  - notes
- id: sweep-call
  call: '0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68'
  data: '0xdeadbeef'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: No ETH to sweep
  says: 'the fallback reverts No ETH to sweep: the account holds no ETH'
  for:
  - notes
  - evidence-3
- id: bad-sig
  call: '0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68'
  data: '0xb0b496410000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a3eb8a3051b84c92c81278bac5dc78fd5e2ac6a81052422e66857cce4f8db5ed1fb707adf6fffd4da49a83cd6b99708ef135fda19abb51a38afc6c8aa7d032161b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Invalid signature
  says: a signed batch with a signature from another key reverts Invalid signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self-call
  call: '0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68'
  data: '0x353e6aec00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Invalid authority
  says: the unsigned batch from an outside sender reverts Invalid authority
  for:
  - action
  - evidence-2
  - what
- id: self-run
  call: '0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68'
  data: '0x353e6aec00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68'
  is: '0x'
  says: the unsigned batch succeeds when the account calls itself
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0x605eabda2e627021bc08d0f2e48eb3b775eee836'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic offers no ERC-1271 path
  for:
  - what
  - notes
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28d67-cb5d-747c-85ec-d07e05ec2967, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed batches require a recovery equal to ADDRESS and unsigned batches require CALLER == ADDRESS; owner slot 0 is address 0 and gates only changeOwner; the fallback pays only the fixed recipient; no other key or ERC-1271 path."
  claims: "80ac587c3dadc2363b89d3c1f74fbffbc4d81cb59b99812070d50989ebbb191b"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. A relayer runs a batch only with a signature recovering the account itself, or the account calls itself. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [logic's code](https://etherscan.io/address/0x605eabda2e627021bc08d0f2e48eb3b775eee836#code) runs a signed batch only when the signature recovers the address it runs at.
- The [same code](https://etherscan.io/address/0x605eabda2e627021bc08d0f2e48eb3b775eee836#code) runs an unsigned batch only when the account calls itself.
- The [account](https://etherscan.io/address/0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68) delegates to this logic, has nonce 128 and holds no ETH and 0.000008045258841666 WETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0x605eabda2e627021bc08d0f2e48eb3b775eee836 (no verified source). 0xb0b49641(calls, signature) takes a 65-byte signature with s at most n/2, recovers the signer with the ecrecover precompile (0xb8e) and reverts "Invalid signature" unless it equals ADDRESS (0x683-0x6a5). 0x353e6aec runs a batch only when CALLER equals ADDRESS (0x29b-0x2cd). The stored owner in slot 0 is address 0 at the block and gates only changeOwner(address) (0xa6f9dae1, 0x399); the fallback sends the account's whole ETH balance to the fixed recipient 0x461f3851332a07408d08a75a65439cccc4a2e2f7. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x605eabda2e627021bc08d0f2e48eb3b775eee836)
- the delegate 0x605eabda2e627021bc08d0f2e48eb3b775eee836 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68: not verified
- Sourcify/Blockscout/Routescan for 0x605eabda2e627021bc08d0f2e48eb3b775eee836: not verified
- value at block 26,650,000: 0.00 ETH + 1 priced token = $0
- Etherscan getsourcecode for the delegate: no verified source.
- Read from the disassembly: the comparison with ADDRESS (0x683), the self-call gate (0x29b-0x2cd) and the owner gate on changeOwner (0x399).
- At the block slot 0 (owner) is 0, slot 1 (batch nonce) is 1, recipient() returns 0x461f3851..., and the fallback reverts No ETH to sweep (it would send the whole ETH balance to that fixed address); changeOwner reverts Caller is not owner; a signed batch with another key's signature reverts Invalid signature; the unsigned batch reverts Invalid authority from an outside sender and succeeds from the account itself.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3625: second reading from the bytecode, state and calls at the block: every path to CALL or SSTORE needs a signature recovering the account or the account's own call; the stored owner slot 0 is address 0 and gates only changeOwner; the fallback sends the ETH balance only to the fixed recipient 0x461f3851...; no stored key or ERC-1271 can authorise; as real code the account recovers nothing and cannot send, which settles the replay question.
