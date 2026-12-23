---
id: contract-9f158284-rotate-signer-before-migrating
format: 2
title: Mint-redeem proxy refuses new requests if its signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f158284efc62d4cbf89b720ba99db4deb9ca033'
  code: bytecode
  code_url: https://etherscan.io/address/0x9f158284efc62d4cbf89b720ba99db4deb9ca033#code
  proxy_of: '0x15da115a1b9da57e623acec0037ce142da732764'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf9c4059c0c3ec99a0d2fe2f867d531de8f1ffd78'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: domain
  call: '0x9f158284efc62d4cbf89b720ba99db4deb9ca033'
  data: '0x84b0196e'
  is: '0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000009f158284efc62d4cbf89b720ba99db4deb9ca033000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000015457468656e614d696e7452656465656d50726f78790000000000000000000000000000000000000000000000000000000000000000000000000000000000000131000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the proxy's EIP-712 domain is named EthenaMintRedeemProxy, version 1, verifying contract the proxy
  for:
  - what
- id: sig-load
  bytecode: '0x15da115a1b9da57e623acec0037ce142da732764'
  has: 7fbb7dec041b496148f6d6ee96ff3d907a72dbf0a86f48c78867bd8d63fd1adc02546001600160a01b0316611f55611f1a85612aee
  says: the request check loads the stored signer from slot ...adc02 and hashes the order
  for:
  - evidence-1
  - what
- id: sig-cmp
  bytecode: '0x15da115a1b9da57e623acec0037ce142da732764'
  has: 5b6001600160a01b0316146111b557604051638baa579f
  says: the recovered address must equal the stored signer, else the call reverts with InvalidSignature()
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x15da115a1b9da57e623acec0037ce142da732764'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the signature is recovered by the ecrecover precompile with all gas forwarded
  for:
  - evidence-1
  - what
- id: req-a
  call: '0x9f158284efc62d4cbf89b720ba99db4deb9ca033'
  data: '0x35b4c9ac00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000a11ce00000000000000000000000000000000000000000000000000000000000a11ce0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000a11ce000000000000000000000000000000000000000000000000000000006afd0f91000000000000000000000000000000000000000000000000000000006afd136f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041997c61aa10e2330c076d6ba7abca1e71703a8f039291db103a62e085c9b2cf0d3f7e31ec9028229acc83093fbb722fa700fd6e4ea15d584df1bf384eb0051e0d1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a11ce'
  reverts_with: '0x8baa579f'
  says: a well-formed request signed by a random key reverts with InvalidSignature() (selector 0x35b4c9ac)
  for:
  - evidence-1
  - what
- id: req-b
  call: '0x9f158284efc62d4cbf89b720ba99db4deb9ca033'
  data: '0x560c033f00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000a11ce00000000000000000000000000000000000000000000000000000000000a11ce0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000a11ce000000000000000000000000000000000000000000000000000000006afd0f91000000000000000000000000000000000000000000000000000000006afd136f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041997c61aa10e2330c076d6ba7abca1e71703a8f039291db103a62e085c9b2cf0d3f7e31ec9028229acc83093fbb722fa700fd6e4ea15d584df1bf384eb0051e0d1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a11ce'
  reverts_with: '0x8baa579f'
  says: the same request through selector 0x560c033f reverts with InvalidSignature()
  for:
  - evidence-1
  - what
- id: signer
  call: '0x9f158284efc62d4cbf89b720ba99db4deb9ca033'
  fn: signer()(address)
  is: '0x33792e7140a5162f0bd13f210d68358e49931a62'
  says: the stored signer
  for:
  - what
- id: slot
  storage: '0x9f158284efc62d4cbf89b720ba99db4deb9ca033'
  slot: '0xbb7dec041b496148f6d6ee96ff3d907a72dbf0a86f48c78867bd8d63fd1adc02'
  is: '0x00000000000000000000000033792e7140a5162f0bd13f210d68358e49931a62'
  says: the slot the request check reads holds the signer
  for:
  - what
- id: signer-eoa
  code: '0x33792e7140a5162f0bd13f210d68358e49931a62'
  is: empty
  says: the signer's account holds no code today
  for:
  - what
- id: selector
  selector: '0x15da115a1b9da57e623acec0037ce142da732764'
  fn: setSigner(address)
  says: the implementation has setSigner
  for:
  - action
  - evidence-2
- id: set-owner
  call: '0x9f158284efc62d4cbf89b720ba99db4deb9ca033'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000beef'
  from: '0xf9c4059c0c3ec99a0d2fe2f867d531de8f1ffd78'
  is: 0x
  says: the owner's call to setSigner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-other
  call: '0x9f158284efc62d4cbf89b720ba99db4deb9ca033'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x00000000000000000000000000000000000a11ce'
  reverts_with: '0x118cdaa7'
  says: any other caller's setSigner reverts with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
- id: owner
  call: '0x9f158284efc62d4cbf89b720ba99db4deb9ca033'
  fn: owner()(address)
  is: '0xf9c4059c0c3ec99a0d2fe2f867d531de8f1ffd78'
  says: the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0xf9c4059c0c3ec99a0d2fe2f867d531de8f1ffd78'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs 2 signatures
  for:
  - evidence-2
  - what
- id: owners
  call: '0xf9c4059c0c3ec99a0d2fe2f867d531de8f1ffd78'
  fn: getOwners()(address[])
  is:
  - '0xcf52952eab895abc2576df732a5a71b128734c8d'
  - '0x89289931348c050c7030fce5e798c5cfbe725e14'
  - '0x62a0abb7fa5498f2fbaaca7d0bc52f8836204e8b'
  says: the Safe has 3 owners
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9f158284, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified proxy (signing domain EthenaMintRedeemProxy): accepts a new request only with an ECDSA
    signature from its stored signer, no ERC-1271; the owner, a 2-of-3 Safe, can setSigner first. Judged from bytecode
    with simulated calls. Key-rotation notice: INFORMATIONAL (PQ-17). Refuter agreed. Candidate: whose and project
    open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "7ce1ee8f241fd1fa9322133abb3cfb84509fdf343d4bf6d7917415f31b643baf"
- who: "skylenet:T-01a26f54-4708-73fe-9ac0-66ead4223d92, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both request selectors reach the signer check and revert with 0x8baa579f, the slot the check reads holds 0x3379...1a62 with no code, and the 2-of-3 Safe owner's setSigner succeeds."
  claims: "7ce1ee8f241fd1fa9322133abb3cfb84509fdf343d4bf6d7917415f31b643baf"
related: []
---

## What happens

This proxy, whose signing domain is EthenaMintRedeemProxy, takes a new request only with an ECDSA signature from its stored signer. If the signer's account takes real code, new requests fail; an EIP-7702 delegation keeps working. Its owner, a 2-of-3 Safe, can replace the signer.

## Evidence

- The [implementation](https://etherscan.io/address/0x15da115a1b9da57e623acec0037ce142da732764#code) recovers each request's signature with ECDSA and reverts unless it is the stored signer.
- setSigner accepts the [owner](https://etherscan.io/address/0xf9c4059c0c3ec99a0d2fe2f867d531de8f1ffd78#code), a 2-of-3 Safe, and reverts for other callers.

## Reviewer notes

### Mechanism

Both request functions (selectors 0x35b4c9ac and 0x560c033f) hash the order and jump to one check at 0x1ee3: it loads the signer from the namespaced slot ...adc02, recovers the signature with OpenZeppelin ECDSA (precompile 1, all gas forwarded, at 0x30da) and reverts with InvalidSignature (0x8baa579f) unless the two are equal. Calls with a well-formed order signed by a random key reach that revert for both selectors at the block. setSigner (0x6c19e783) is onlyOwner (OwnableUnauthorizedAccount 0x118cdaa7), refuses the zero address and writes the same slot; a simulated call from the owner Safe succeeds. The proxy's own isValidSignature checks a stored request hash and its expiry, with no recovery.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the implementation makes no call with selector 0x1626ba7e; its external calls use 0xd901561c, 0xdd62ed3e, 0x70a08231, 0x9be918e6, 0x7cef7e91, 0x0fd761e0, 0x52d1902d, 0xb58f203d, 0x095ea7b3, 0xa9059cbb and 0x23b872dd; 0x1626ba7e appears only in the dispatcher for its own isValidSignature.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS before STATICCALL at 0x30da).
- Ruled out: a rated issue: no request is accepted on a signature after the fact; refund(uint256) takes no signature, so a pending request does not depend on the signer.
- Ruled out: the key state: the signer 0x3379...1a62 is set, holds no code and has sent no transaction; the contract is not paused at the block.
- Ruled out: the implementation 0x15da115a itself: settled as not used on its own; this card is the proxy's own state.

### Questions

- Which team runs this proxy? Its EIP-712 domain is named EthenaMintRedeemProxy and it reads USDe at 0x4c9edd5852cd905f086c759e8383e09bff1e68b3, but no verified source or team record names its operator.
- Is the proxy in use, and whose funds pass through it? The dossier has no activity data for it, and the implementation source is not verified.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
