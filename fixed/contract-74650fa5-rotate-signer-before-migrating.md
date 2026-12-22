---
id: contract-74650fa5-rotate-signer-before-migrating
format: 2
title: Deposits stop if the operator key moves to real code before it is replaced
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the operator key or a signer moves to real code; the owner can replace both first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74650fa50e986ae63aa160331b5d9bdf5135dd9f'
  code: bytecode
  code_url: https://etherscan.io/address/0x74650fa50e986ae63aa160331b5d9bdf5135dd9f#code
  proxy_of: '0x6b65ac7f1cb493c6c04c5f9e59fdf22972e11abf'
  copies: 1
  upgradeable: 'yes'
  admin: '0x68203aa75a9819d9093f764e5c9e8c271a199c56'
value:
  usd: 87
  basis: held
activity: {}
impact: liveness
action: Replace the operator key with setAuthAddr, and any signer with setSigner, before that key's account moves
  to real code.
evidence_level: bytecode
checks:
- id: dep-cmp
  bytecode: '0x6b65ac7f1cb493c6c04c5f9e59fdf22972e11abf'
  has: 610ea681836111e2565b6066546001600160a01b03908116911614610ef557
  says: the deposit path recovers the signature and compares it with the stored key in slot 0x66 (authAddr)
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x6b65ac7f1cb493c6c04c5f9e59fdf22972e11abf'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to precompile 0x01 that forwards all gas
  for:
  - evidence-1
  - what
- id: sig-error
  bytecode: '0x6b65ac7f1cb493c6c04c5f9e59fdf22972e11abf'
  has: 6e29b4b3b730ba3ab9329032b93937b9
  says: the code holds the revert text Signature error
  for:
  - evidence-1
- id: auth
  call: '0x74650fa50e986ae63aa160331b5d9bdf5135dd9f'
  fn: authAddr()(address)
  is: '0x09f8ef356dfb3d9d36bbd8028d1397168b0ffee3'
  says: the stored operator key at the block
  for:
  - what
- id: dep-probe
  call: '0x74650fa50e986ae63aa160331b5d9bdf5135dd9f'
  from: '0x00000000000000000000000000000000000000aa'
  data: '0xaee2b1210000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000075bcd1500000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000003ade68b10000000000000000000000000000000000000000000000000000008159b108e300000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000e7265766965772d70726f62652d310000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Signature error
  says: a fresh deposit passes the nonce, deadline and order checks and stops only at the signature check
  for:
  - evidence-1
  - what
- id: no-pause
  selector: '0x6b65ac7f1cb493c6c04c5f9e59fdf22972e11abf'
  fn: pause()
  absent: true
  says: the logic has no pause()
  for:
  - what
- id: no-paused
  selector: '0x6b65ac7f1cb493c6c04c5f9e59fdf22972e11abf'
  fn: paused()
  absent: true
  says: the logic has no paused()
  for:
  - what
- id: set-auth
  bytecode: '0x6b65ac7f1cb493c6c04c5f9e59fdf22972e11abf'
  has: 5b610576611137565b606680546001600160a01b0319166001600160a01b039290921691909117905556
  says: setAuthAddr runs the owner check (0x1137) and writes slot 0x66
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-setauth
  selector: '0x6b65ac7f1cb493c6c04c5f9e59fdf22972e11abf'
  fn: setAuthAddr(address)
  says: setAuthAddr is in the logic
  for:
  - action
  - evidence-2
- id: set-signer
  bytecode: '0x6b65ac7f1cb493c6c04c5f9e59fdf22972e11abf'
  has: 5b61045f611137565b6001600160a01b03919091165f908152606d60205260409020805460ff191691151591909117905556
  says: setSigner runs the owner check and writes the signer map at slot 0x6d
  for:
  - action
  - evidence-2
  - justification
- id: sel-setsigner
  selector: '0x6b65ac7f1cb493c6c04c5f9e59fdf22972e11abf'
  fn: setSigner(address,bool)
  says: setSigner is in the logic
  for:
  - action
  - evidence-2
- id: owner-check
  bytecode: '0x6b65ac7f1cb493c6c04c5f9e59fdf22972e11abf'
  has: 5b6033546001600160a01b0316331461056c57
  says: the owner check compares the caller with slot 0x33
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x74650fa50e986ae63aa160331b5d9bdf5135dd9f'
  fn: owner()(address)
  is: '0x916ced782bea8fc904983519a91eb9c77722c0e9'
  says: the owner at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x916ced782bea8fc904983519a91eb9c77722c0e9'
  min: 1
  says: the owner has sent transactions
  for:
  - evidence-2
  - what
- id: threshold
  bytecode: '0x6b65ac7f1cb493c6c04c5f9e59fdf22972e11abf'
  has: 5f61081a82600a611998565b606b5461082791906119a6565b88101590505f811561092057
  says: the withdrawal checks a signature only when the amount is at least slot 0x6b times 10 to the token's decimals
  for:
  - what
- id: threshold-slot
  storage: '0x74650fa50e986ae63aa160331b5d9bdf5135dd9f'
  slot: 107
  is: 100000000
  says: the limit is 100,000,000 whole tokens
  for:
  - what
- id: wd-signer
  bytecode: '0x6b65ac7f1cb493c6c04c5f9e59fdf22972e11abf'
  has: 6108c281866111e2565b6001600160a01b0381165f908152606d602052604090205490925060ff1661091e57
  says: above the limit the recovered address must be in the signer map
  for:
  - what
- id: wd-probe-big
  call: '0x74650fa50e986ae63aa160331b5d9bdf5135dd9f'
  from: '0x916ced782bea8fc904983519a91eb9c77722c0e9'
  data: '0x74a92dae00000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000005af3107a400000000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008159b108e300000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000e7265766965772d70726f62652d320000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Signature error
  says: a manager withdrawal of 100 million USDT with a wrong signature is refused
  for:
  - what
- id: wd-probe-small
  call: '0x74650fa50e986ae63aa160331b5d9bdf5135dd9f'
  from: '0x916ced782bea8fc904983519a91eb9c77722c0e9'
  data: '0x74a92dae00000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008159b108e300000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000e7265766965772d70726f62652d320000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the same withdrawal of one USDT unit goes through without a valid signature
  for:
  - what
- id: set-threshold
  bytecode: '0x6b65ac7f1cb493c6c04c5f9e59fdf22972e11abf'
  has: 5b335f908152606d602052604090205460ff16610ae657
  says: the limit setter requires the caller to be in the signer map
  for:
  - what
- id: owner-is-signer
  call: '0x74650fa50e986ae63aa160331b5d9bdf5135dd9f'
  data: '0x63dbf79e000000000000000000000000916ced782bea8fc904983519a91eb9c77722c0e9'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the owner is on the signer list
  for:
  - what
- id: dep-tx
  tx: '0x7bdd7890a03de3e7e7127f94b0e4537d576ed8fd4ee7160efe351a2ad9230217'
  to: '0x74650fa50e986ae63aa160331b5d9bdf5135dd9f'
  ok: true
  says: a signed deposit to this proxy succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-74650fa5, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed from bytecode: candidate INFORMATIONAL PQ-17; deposits live on one operator key, the
    owner can setAuthAddr.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: dep-cmp/ecrec/dep-probe show deposits live and gated by ecrecover == authAddr; set-auth/set-signer/owner-check show the live EOA owner can rotate both keys"
  claims: "cd987d959921c0d11da34af71887128f357a3dd8530b518524535ef58ea669a0"
related: []
---

## What happens

Deposits are open and each needs an ECDSA signature from one stored operator key. If that key's account moves to real code, deposits fail until the owner sets a new key. Manager withdrawals need a listed signer only from 100 million tokens up; signers can lower that limit.

## Evidence

- The [logic code](https://etherscan.io/address/0x6b65ac7f1cb493c6c04c5f9e59fdf22972e11abf#code) checks each deposit signature with ECDSA and reverts with "Signature error" unless it is the stored key.
- The [owner](https://etherscan.io/address/0x916ced782bea8fc904983519a91eb9c77722c0e9), an account that has sent transactions, can replace that key with setAuthAddr and the signers with setSigner.
- A [deposit](https://etherscan.io/tx/0x7bdd7890a03de3e7e7127f94b0e4537d576ed8fd4ee7160efe351a2ad9230217) signed by the operator key went through.

## Reviewer notes

### Mechanism

Unverified logic behind an EIP-1967 proxy; read from its disassembly. Deposit (selector 0xaee2b121, payable) checks a per-nonce map (slot 0x68), a deadline and a per-order-id map (slot 0x69), hashes the order with the caller under the eth_sign prefix, recovers it with ecrecover (all gas forwarded) and requires it to equal authAddr (slot 0x66), then checks the chain id, marks nonce and order used and moves ETH or tokens from the caller to collectAddr. Withdrawal (0x74a92dae) is callable only by managers (map 0x6a); it caps a fee at slot 0x6c and, when the amount is at least slot 0x6b (100,000,000) times 10 to the token's decimals, recovers a signature and requires a signer (map 0x6d); then it pays from the contract's own balance. setAuthAddr and setSigner are owner-only (slot 0x33); 0x789c5690 lets any signer set slot 0x6b. The owner is an EOA that is both manager and signer. EIP-8151 makes ecrecover return nothing for an account with real code, so the recovered address no longer matches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path: the logic has no isValidSignature call; ecrecover is the only signature check.
- Ruled out: a fixed gas amount: the ecrecover STATICCALL forwards GAS, so the new price breaks nothing by itself.
- Ruled out: the implementation 0x6b65ac7f is not used on its own; its row was removed and this proxy is the address in use.
- Ruled out: other signers on the withdrawal list cannot be listed without logs; only the owner was read as a signer.
- Ruled out: holdings: the proxy holds 86.9987 USDT and two unpriced spam tokens; the owner can sweep tokens (0x93fd8046) and ETH (0x708fc0cb).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
