---
id: contract-a61ba188-signed-shortcut-lost
format: 2
title: NOLMT token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa61ba188930e6b0f03f87eae63194e6a3d3fb9c3'
  code: bytecode
  code_url: https://etherscan.io/address/0xa61ba188930e6b0f03f87eae63194e6a3d3fb9c3#code
  proxy_of: '0x1cdcb19503dd9866c165a79cdbec8cd42be882c0'
  copies: 1
  upgradeable: 'yes'
  admin: '0xca3d44dcd4731e8b4335e1bbe2b3f882529c4e2f'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell NOLMT holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x1cdcb19503dd9866c165a79cdbec8cd42be882c0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation dispatches permit
  for:
  - what
- id: recover
  bytecode: '0x1cdcb19503dd9866c165a79cdbec8cd42be882c0'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the code calls the ecrecover precompile (address 1) with STATICCALL and all remaining gas
  for:
  - evidence-1
  - what
- id: probe-ok
  call: '0xa61ba188930e6b0f03f87eae63194e6a3d3fb9c3'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001ceaae3e017a0ae559e18df9f5844f04f06aef01effa067722b7bbf40f3fbe9f1b1e9b777c9dc3c539cedc74d7922b84913c8d918502f3408d86b6de6363e621ee'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: a permit for test key 1 signed by test key 1 succeeds when anyone submits it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: probe-bad
  call: '0xa61ba188930e6b0f03f87eae63194e6a3d3fb9c3'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b1a1e70bdfbf6b916586650b01501ecf6bcca46ae69255cf7697665a453c0bdfd4fe36a189f4f54f98170792521663f0610d8e3936ffb6e04b83394ba2d0c9078'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x4b800e460000000000000000000000002b5ad5c4795c026514f8317c7a215e218dccd6cf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: the same permit signed by another key is refused ERC2612InvalidSigner(recovered, owner)
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x1cdcb19503dd9866c165a79cdbec8cd42be882c0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x1cdcb19503dd9866c165a79cdbec8cd42be882c0'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - what
- id: no-1271-shl
  bytecode: '0x1cdcb19503dd9866c165a79cdbec8cd42be882c0'
  has: 630b135d3f60e11b
  absent: true
  says: nor builds the ERC-1271 selector by a shift
  for:
  - what
- id: approve
  call: '0xa61ba188930e6b0f03f87eae63194e6a3d3fb9c3'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '1000'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unpaused
  call: '0xa61ba188930e6b0f03f87eae63194e6a3d3fb9c3'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: supply
  call: '0xa61ba188930e6b0f03f87eae63194e6a3d3fb9c3'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1,000,000,000 NOLMT exist at the block
  for:
  - evidence-3
  - whose
- id: bal-1
  call: '0xa61ba188930e6b0f03f87eae63194e6a3d3fb9c3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3fc41e54db47ddfcd212f09e7a8b08b612d77f20'
  is: '900000000000000000000000000'
  says: Safe 0x3fc41e54 holds 900 million NOLMT
  for:
  - evidence-3
  - whose
- id: bal-2
  call: '0xa61ba188930e6b0f03f87eae63194e6a3d3fb9c3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8267348b5b84287cbc7ea928ddbf9d5d67fde75b'
  is: '100000000000000000000000000'
  says: Safe 0x8267348b holds the other 100 million
  for:
  - evidence-3
  - whose
- id: code-1
  code: '0x3fc41e54db47ddfcd212f09e7a8b08b612d77f20'
  is: contract
  says: 0x3fc41e54 is a contract (a Safe proxy)
  for:
  - evidence-3
- id: code-2
  code: '0x8267348b5b84287cbc7ea928ddbf9d5d67fde75b'
  is: contract
  says: 0x8267348b is a contract (a Safe proxy)
  for:
  - evidence-3
- id: admin-role
  call: '0xa61ba188930e6b0f03f87eae63194e6a3d3fb9c3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x3fc41e54db47ddfcd212f09e7a8b08b612d77f20'
  is: true
  says: the 900-million Safe holds the token's default admin role
  for:
  - evidence-3
  - whose
- id: owners-1
  call: '0x3fc41e54db47ddfcd212f09e7a8b08b612d77f20'
  fn: getOwners()(address[])
  is:
  - '0xf9332d0afddfe3932a4d4cd5de3219973f30869b'
  - '0x0060ce5ff5a820d93fddd26339838a4e0c1b0117'
  - '0x03e339da3235646b4fcb79b859c85e73193298d4'
  - '0x8ee76796ff24e46627eb3077509702bf52f48e1e'
  says: the admin Safe has four owners, 0xf9332d0a among them
  for:
  - evidence-3
  - whose
- id: owners-2
  call: '0x8267348b5b84287cbc7ea928ddbf9d5d67fde75b'
  fn: getOwners()(address[])
  is:
  - '0xf9332d0afddfe3932a4d4cd5de3219973f30869b'
  says: the 100-million Safe's only owner is 0xf9332d0a, also an owner of the admin Safe
  for:
  - evidence-3
  - whose
- id: nonce-1
  call: '0xa61ba188930e6b0f03f87eae63194e6a3d3fb9c3'
  fn: nonces(address)(uint256)
  args:
  - '0x3fc41e54db47ddfcd212f09e7a8b08b612d77f20'
  is: 0
  says: the 900-million Safe has never used permit
  for:
  - evidence-3
- id: nonce-2
  call: '0xa61ba188930e6b0f03f87eae63194e6a3d3fb9c3'
  fn: nonces(address)(uint256)
  args:
  - '0x8267348b5b84287cbc7ea928ddbf9d5d67fde75b'
  is: 0
  says: the 100-million Safe has never used permit
  for:
  - evidence-3
- id: pa-owner
  call: '0xca3d44dcd4731e8b4335e1bbe2b3f882529c4e2f'
  fn: owner()(address)
  is: '0x348344c336876476c00ff933b00daa06dc9e60e2'
  says: the proxy admin is owned by the deployer 0x348344c3, which can upgrade the token
  for:
  - notes
- id: pa-owner-code
  code: '0x348344c336876476c00ff933b00daa06dc9e60e2'
  is: empty
  says: the proxy admin's owner has no code
  for:
  - notes
- id: pa-owner-nonce
  nonce: '0x348344c336876476c00ff933b00daa06dc9e60e2'
  min: 1
  says: the proxy admin's owner has sent transactions
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a61ba188, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: NOLMT proxy runs an ECDSA-only permit, direct approve open; the refuter
    agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "31ce859abe1b922dd6dd269939424f8642f8f964f52a0b2ccb55250868cbb5c2"
related: []
---

## What happens

The NOLMT token sets a holder's allowance by permit when the holder's ECDSA signature recovers, with no ERC-1271 path; it is not paused, so permit is live. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xa61ba188930e6b0f03f87eae63194e6a3d3fb9c3#code) accepts a permit signed by the holder named in the call and refuses one signed by another key.
- [approve](https://etherscan.io/address/0xa61ba188930e6b0f03f87eae63194e6a3d3fb9c3#code) sets the caller's own allowance with no signature.
- [The supply](https://etherscan.io/address/0xa61ba188930e6b0f03f87eae63194e6a3d3fb9c3#code) of 1 billion sits in two Safe wallets tied to the token's admin; neither has used permit.

## Reviewer notes

### Mechanism

The transparent proxy delegatecalls 0x1cdcb195, an unverified OpenZeppelin 5 style upgradeable ERC-20 with AccessControl, Pausable and ERC20Permit (eip712Domain name NOLMT, version 1). permit (0xd505accf) builds the EIP-712 digest, recovers the signer through the ecrecover precompile with all remaining gas, and reverts ERC2612InvalidSigner(recovered, owner) unless it equals the owner named in the call; then it sets the allowance. No code path asks the owner through ERC-1271. approve (0x095ea7b3) sets the caller's allowance directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: neither ERC-1271 selector is in the implementation, directly or built by a shift.
- Ruled out: A fixed gas amount: the precompile call forwards all gas (GAS before STATICCALL).
- Ruled out: A paused path: paused() is false and the permit probe signed by the owner succeeds at the block.
- Ruled out: Unused address: the proxy was initialized in the deployment transaction 0x5fe47e15 (Initialized, roles granted, 1 billion minted); the implementation is used only through this proxy.
- Ruled out: Current holders: both are Safe contracts that already have real code, so EIP-8151 changes nothing for them; the notice concerns any holder account that later moves to real code.
- Ruled out: Who can change it: the proxy admin 0xca3d44dc is owned by 0x348344c3, an account with no code that has sent transactions, so an upgrade could add an ERC-1271 path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
