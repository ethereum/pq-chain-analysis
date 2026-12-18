---
id: contract-40e7f41a-rotate-signer-before-migrating
format: 2
title: Payments stop if the signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can replace the signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40e7f41aecd0d7db06192f688382bce9ad5613c6'
  code: bytecode
  code_url: https://etherscan.io/address/0x40e7f41aecd0d7db06192f688382bce9ad5613c6#code
  proxy_of: '0xc4b556bc26a6374b46c3aa1924a535e43cba76ab'
  copies: 2
  family: 91aca55c4e0e16a5b7b9effddbbc059c
  upgradeable: 'yes'
  admin: '0xaec51a9a5ef162805aa928e13f32794a160ab4d6'
value:
  usd: 65
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSignerAddress before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: pay-dispatch
  bytecode: '0xc4b556bc26a6374b46c3aa1924a535e43cba76ab'
  has: 8063ccc2b8f014610393
  says: the dispatcher routes selector 0xccc2b8f0, the payable payment function, to its body
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0xc4b556bc26a6374b46c3aa1924a535e43cba76ab'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a static call to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: signer-cmp
  bytecode: '0xc4b556bc26a6374b46c3aa1924a535e43cba76ab'
  has: 60c9549091506001600160a01b03808316911614610b6c5760405162461bcd60e51b8152602060048201526015602482015274496e76616c6964207369676e657241646472657373
  says: the recovered address is compared with the signer in slot 0xc9 and the payment reverts 'Invalid signerAddress'
    when it differs
  for:
  - evidence-1
  - justification
  - what
- id: pay-event
  bytecode: '0xc4b556bc26a6374b46c3aa1924a535e43cba76ab'
  has: 7f6b317c269630b92ac39b180702724e91aad636c3cf4b10b672ebfff2f752b9e4
  says: the payment path emits the event with topic 0x6b317c26 after the signer check
  for:
  - evidence-3
- id: signer-call
  call: '0x40e7f41aecd0d7db06192f688382bce9ad5613c6'
  fn: signerAddress()(address)
  is: '0x369cf9e5b7076a31071cfc846e85de1649a8be93'
  says: the stored signer is 0x369c...be93
  for:
  - what
- id: signer-code
  code: '0x369cf9e5b7076a31071cfc846e85de1649a8be93'
  is: empty
  says: the signer has no code at the block, so its signatures still recover
  for:
  - what
- id: set-dispatch
  bytecode: '0xc4b556bc26a6374b46c3aa1924a535e43cba76ab'
  has: 80638fa2a9f01461031e
  says: the dispatcher routes updateSignerAddress(address) (0x8fa2a9f0)
  for:
  - action
  - evidence-2
  - justification
- id: set-roles
  bytecode: '0xc4b556bc26a6374b46c3aa1924a535e43cba76ab'
  has: 5b61091e600080516020611e1f833981519152336109d6565b8061092f575061092f6000336109d6565b8061094457506033546001600160a01b031633145b
  says: updateSignerAddress accepts a caller with the admin role, the default admin role, or the owner in slot 0x33
  for:
  - action
  - evidence-2
  - justification
- id: set-store
  bytecode: '0xc4b556bc26a6374b46c3aa1924a535e43cba76ab'
  has: 5b60c980546001600160a01b0319166001600160a01b03831690811790915560405190815233907f7a75
  says: updateSignerAddress writes the new signer into slot 0xc9
  for:
  - action
  - evidence-2
  - justification
- id: owner-call
  call: '0x40e7f41aecd0d7db06192f688382bce9ad5613c6'
  fn: owner()(address)
  is: '0x9ff182ff9f78b91f4ed016fe2075f1e43034a020'
  says: the owner is 0x9ff1...a020
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x9ff182ff9f78b91f4ed016fe2075f1e43034a020'
  is: empty
  says: the owner is an account without code, so it can call the setter
  for:
  - action
  - evidence-2
  - justification
- id: wd-dispatch
  bytecode: '0xc4b556bc26a6374b46c3aa1924a535e43cba76ab'
  has: 8063044641eb14610164
  says: the dispatcher routes withdraw(address,uint8,uint256) (0x044641eb)
  for:
  - whose
- id: wd-owner-only
  bytecode: '0xc4b556bc26a6374b46c3aa1924a535e43cba76ab'
  has: 5b610445610ede56
  says: withdraw first runs the owner-only check
  for:
  - whose
- id: owner-check
  bytecode: '0xc4b556bc26a6374b46c3aa1924a535e43cba76ab'
  has: 5b6033546001600160a01b031633146109045760405162461bcd60e51b81526020600482018190
  says: the owner-only check reverts unless the caller is the owner in slot 0x33
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x40e7f41aecd0d7db06192f688382bce9ad5613c6'
  is: '36190000000000000'
  says: the contract holds 0.03619 ETH at the block
  for:
  - whose
- id: no-1271
  bytecode: '0xc4b556bc26a6374b46c3aa1924a535e43cba76ab'
  has: 1626ba7e
  absent: true
  says: the implementation never uses the ERC-1271 selector
  for:
  - notes
- id: tx-pay
  tx: '0x129341792b677fdd3b6ddcdd7a53e06726d86c968b5e39761835e21eb69d74b8'
  to: '0x40e7f41aecd0d7db06192f688382bce9ad5613c6'
  ok: true
  says: a real transaction to this proxy succeeded (its receipt holds the payment event, topic 0x6b317c26)
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-40e7f41a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified payment contract behind a proxy, judged from bytecode (candidate): its payment function
    accepts a payment only on an ECDSA signature from the stored signer, no ERC-1271; the owner (a live account
    without code) replaces the signer with updateSignerAddress and withdraws the 0.036 ETH without a signature.
    A migration notice: INFORMATIONAL PQ-17 (was LOW), whose operator. No corrections by the reader; refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settled by node checks: ECDSA recovery compared with signer slot 0xc9 (signer-cmp), updateSignerAddress writes it callable by codeless owner, tx-pay succeeded"
  claims: "1a9cd9ae05e25e6f99ce09a424d43ded4a9c73a65d8fe22af543c26c44b5ec89"
related: []
---

## What happens

This contract takes a payment in ETH or tokens only with an approval signed by its stored signer key, checked with ECDSA. If the signer's account moves to real code, every payment fails until the key is replaced; an EIP-7702 delegation keeps working.

## Evidence

- [The payment function](https://etherscan.io/address/0xc4b556bc26a6374b46c3aa1924a535e43cba76ab#code) recovers the signature with ECDSA and reverts unless it matches the stored signer.
- [updateSignerAddress](https://etherscan.io/address/0xc4b556bc26a6374b46c3aa1924a535e43cba76ab#code) replaces the signer; the owner, an account without code, may call it.
- [A real payment](https://etherscan.io/tx/0x129341792b677fdd3b6ddcdd7a53e06726d86c968b5e39761835e21eb69d74b8) to this contract passed the signer check and succeeded.

## Reviewer notes

### Mechanism

Transparent proxy (XCUpgradeableProxy) to unverified 0xc4b5...76ab (bytecode). Payable function 0xccc2b8f0 (dispatch to 0x0393, body 0x0a01) takes (bytes, uint256, uint256 deadline, uint8 payment type, uint256 amount, bytes signature): it reverts 'Signature timed out' after the deadline and 'Invalid zero amount' for zero, hashes the arguments with the chain id, applies the eth-signed-message prefix and recovers with OpenZeppelin ECDSA (static call to the precompile with all gas, 0x1764). The result is compared with the signer in slot 0xc9 (0x0b14) and reverts 'Invalid signerAddress' on mismatch; then a per-caller nonce (slot 0xcb) must increase. Type 0 requires msg.value == amount; other types pull a token, looked up in the payment-mode contract (slot 0xca), with transferFrom. updateSignerAddress (0x8fa2a9f0, body 0x0906) accepts ADMIN_ROLE, DEFAULT_ADMIN_ROLE or the owner (slot 0x33), rejects the zero address and writes slot 0xc9. withdraw (0x044641eb, body 0x043d) is onlyOwner (0x0ede) and sends ETH or a token to any address. At the block the signer 0x369c...be93 and the owner 0x9ff1...a020 have no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the implementation's static calls go to the payment-mode contract (0x3c093a06), a token's balanceOf and the ecrecover precompile; the ERC-1271 selector 0x1626ba7e is absent from its code.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (0x1763-0x1764); the dossier lists no replays, so nothing is shown to break under the change by itself.
- Ruled out: locked funds: withdraw is a direct owner call with no signature, so the ETH held (0.03619 ETH) stays movable by the owner whatever the signer does.
- Ruled out: an unused address: signerAddress and owner are set at the block, and a real payment to this proxy succeeded with an event from the payment path.
- Ruled out: other copies: the family has two addresses; this card covers this proxy and its own signer only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
