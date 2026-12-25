---
id: contract-1abb0b0b-signer-key
format: 2
title: "Payment gateway runs requests one role holder's key signs"
status: confirmed
severity: LOW
justification: "A forged signature only sets the terms of the payer's own payment; the owner can upgrade the gateway."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211"
  name:
  project:
  label:
  code: "bytecode"
  code_url: "https://etherscan.io/address/0xc93416df525963cee849ffa364621eab0413c3c3#code"
  proxy_of: "0xc93416df525963cee849ffa364621eab0413c3c3"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1a472863cf21d5aa27f417df9140400324c48f22"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the gateway to check a post-quantum signature on requests."
evidence_level: executed
checks:
- id: "owner"
  call: "0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211"
  fn: "owner()(address)"
  is: "0x1a472863cf21d5aa27f417df9140400324c48f22"
  says: "the gateway's owner is 0x1a47...8f22"
  for:
  - evidence-1
  - justification
  - action
- id: "grant-ok"
  call: "0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211"
  data: "0x1c10893f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x1a472863cf21d5aa27f417df9140400324c48f22"
  is: "0x"
  says: "the owner can call grantRoles at the block"
  for:
  - evidence-1
  - justification
  - action
- id: "revoke-ok"
  call: "0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211"
  data: "0x4a4ee7b10000000000000000000000001629ce9df01b10e7cf8837f559037a49d983aa100000000000000000000000000000000000000000000000000000000000000001"
  from: "0x1a472863cf21d5aa27f417df9140400324c48f22"
  is: "0x"
  says: "the owner can revoke role 1 from 0x1629...aa10 at the block"
  for:
  - evidence-1
- id: "signer-role"
  call: "0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211"
  fn: "hasAllRoles(address,uint256)(bool)"
  args: ["0x1629ce9df01b10e7cf8837f559037a49d983aa10", "1"]
  is: "true"
  says: "0x1629...aa10 holds role 1 at the block"
  for:
  - evidence-1
  - what
  - justification
  - action
- id: "recover"
  bytecode: "0xc93416df525963cee849ffa364621eab0413c3c3"
  has: "6020600160806000855afa5191503d611c2b57638baa579f"
  says: "the implementation calls the ecrecover precompile with all remaining gas and reverts InvalidSignature when it returns nothing"
  for:
  - what
- id: "rolecheck"
  bytecode: "0xc93416df525963cee849ffa364621eab0413c3c3"
  has: "82600161060556"
  says: "the recovered address is passed with role 1 to the role check"
  for:
  - what
- id: "sim-ok"
  call: "0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211"
  data: "0xe569cce8000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c04242424242424242424242424242424242424242424242424242424242424242000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ef7b65e220ea3b242c5a8bd8227e8bc8493c3e3ebd3a61f1548da3c4697d94dc5eab1f4697752cfa632092f7c2b292cb2152bcd2b92380af1c20f324bad6aac11c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000c0de"
  override:
    "0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211":
      stateDiff:
        "0x4c39a49e07eca67c0985da40c5a2795562111bb7161f80fb5d478a075a76b499": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0x000000000000000000000000000000000000beef":
      code: "0x600160005260206000f3"
  is: "0x"
  says: "a request signed by a test key, with role 1 given to that key in a simulation, runs through initiateTransaction"
  for:
  - notes
  - justification
  - what
- id: "sim-norole"
  call: "0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211"
  data: "0xe569cce8000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c04242424242424242424242424242424242424242424242424242424242424242000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ef7b65e220ea3b242c5a8bd8227e8bc8493c3e3ebd3a61f1548da3c4697d94dc5eab1f4697752cfa632092f7c2b292cb2152bcd2b92380af1c20f324bad6aac11c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000c0de"
  override:
    "0x000000000000000000000000000000000000beef":
      code: "0x600160005260206000f3"
  reverts_with: "0x1573f645"
  says: "the same signed request reverts when the test key does not hold role 1"
  for:
  - notes
  - justification
  - what
- id: "impl"
  storage: "0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000c93416df525963cee849ffa364621eab0413c3c3"
  says: "the gateway runs the implementation 0xc934...c3c3"
  for:
  - notes
  - justification
  - what
- id: "owner-eoa"
  code: "0x1a472863cf21d5aa27f417df9140400324c48f22"
  is: "empty"
  says: "the owner is an account without code"
  for:
  - notes
  - justification
  - what
- id: "owner-nonce"
  nonce: "0x1a472863cf21d5aa27f417df9140400324c48f22"
  says: "the owner has sent 2 transactions"
  for:
  - notes
  - justification
  - what
  min: 2
- id: "signer-eoa"
  code: "0x1629ce9df01b10e7cf8837f559037a49d983aa10"
  is: "empty"
  says: "0x1629...aa10 is an account without code"
  for:
  - notes
  - justification
  - what
- id: "unpaused"
  call: "0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211"
  fn: "isPaused()(bool)"
  is: "false"
  says: "the gateway is not paused"
  for:
  - notes
  - justification
  - what
- id: "upgrade-owner"
  call: "0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211"
  fn: "upgradeToAndCall(address,bytes)()"
  args: ["0xc93416df525963cee849ffa364621eab0413c3c3", "0x"]
  from: "0x1a472863cf21d5aa27f417df9140400324c48f22"
  is: ""
  says: "an upgrade called by the owner succeeds at the block"
  for:
  - notes
  - justification
- id: "upgrade-other"
  call: "0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211"
  fn: "upgradeToAndCall(address,bytes)()"
  args: ["0xc93416df525963cee849ffa364621eab0413c3c3", "0x"]
  from: "0x000000000000000000000000000000000000dEaD"
  reverts_with: "0x82b42900"
  says: "an upgrade from another account reverts Unauthorized"
  for:
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode read with a test-key request: signature sets terms of the sender's own payment; owner upgrade succeeds, question answered; LOW kept."
  claims: "504e5753d0a3ae71f643a2b62b76de51397c501b9216ae1037e953cb806fba96"
related:
- universalbridgev1-1abb0b0b-rotate-signer-before-migrating
---

## What happens

This gateway forwards a user's payment when a key with the signer role has signed the request with ECDSA. A quantum attacker who derives that key can make its own requests look genuine. A user still has to send each payment.

## Evidence

- Role 1 went to 0x1629...aa10 at [deployment](https://etherscan.io/tx/0x1d143de8347776bf4d85065911a6e1bd508ca92306b701bbadfe9958cd9d8ac5); the owner can grant and revoke it.

## Reviewer notes

### Mechanism

initiateTransaction (0xe569cce8) takes a request (id, token, amount, target, spender, deadline, a fee address and rate, call data, extra data) and a signature. It rejects an expired deadline, hashes all fields as EIP-712 typed data (domain UniversalBridgeV1, version 1) and recovers the signer with the ecrecover precompile, forwarding all gas; when the precompile returns nothing it reverts InvalidSignature. It then marks the id used, checks the pause flag and a restriction list, takes fees, and moves the caller's tokens or ETH to the target, with an optional call. The owner grants and revokes roles (grantRoles, revokeRoles); simulated calls from it succeed. Rated LOW (exposure rubric): the signature only sets the terms of a payment that its sender makes. The implementation is upgradeable: upgradeToAndCall succeeds when the owner, a key account, calls it and reverts Unauthorized for another account. At the block the gateway is not paused and the role holder is a key account without code; a request signed by a test key given role 1 runs, and without the role it reverts.

### Checks

- eth_getCode at block 26,700,000: 343 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xc93416df525963cee849ffa364621eab0413c3c3
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x1a472863cf21d5aa27f417df9140400324c48f22
- Sourcify and Etherscan for 0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211: not verified
- Sourcify and Etherscan for 0xc93416df525963cee849ffa364621eab0413c3c3: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the role holder, the pause flag, a test-key request and the owner's upgrade read at the block; the question on the upgrade path answered; LOW kept (exposure rubric: the signature only sets the terms of the sender's own payment).