---
id: contract-8b4c5f32-rotate-signer-before-migrating
format: 2
title: Wallet's two owners must be rotated before either moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an owner moves to real code; replacing an owner takes both owners' signatures, so
  do it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  code: bytecode
  code_url: https://etherscan.io/address/0x8b4c5f329dc428eb5ab40a367269d7c763f3819a#code
  proxy_of: '0x882066717e47e757a4495ac72d90a0ae51c4c7b2'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a replacement owner and remove the old one, signed by both owners, before either owner moves its account
  to real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x882066717e47e757a4495ac72d90a0ae51c4c7b2'
  says: the wallet proxy runs the code at 0x8820…c7b2
  for:
  - what
- id: dispatch
  bytecode: '0x882066717e47e757a4495ac72d90a0ae51c4c7b2'
  has: 6319db1e3414610175578063283d8d24146101b357
  says: the dispatcher sends 0x19db1e34 to 0x175 and 0x283d8d24 to 0x1b3, which jump to the owner-change bodies
    at 0x8f4 and 0xe56
  for:
  - action
  - evidence-2
- id: ecrecover
  bytecode: '0x882066717e47e757a4495ac72d90a0ae51c4c7b2'
  has: 600060018d86868660405160008152602001604052604051612bda94939291906157aa565b6020604051602081039080840390855afa15801561
  says: the multi-signature check recovers each signature with a STATICCALL to precompile 0x01 forwarding all gas
    (0x2bb6-0x2beb)
  for:
  - evidence-1
  - justification
  - what
- id: owner-check
  bytecode: '0x882066717e47e757a4495ac72d90a0ae51c4c7b2'
  has: 5b8673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1611612ce5576040517f08c379a0000000000000000000000000000000000000000000000000000000008152600401612cdc906158a7565b60405180910390fd5b612cee816134b4565b612d2d576040517f08c379a0000000000000000000000000000000000000000000000000000000008152600401612d2490615913565b60405180910390fd
  says: each recovered signer must be above the previous one and pass the owner lookup at 0x34b4 (mapping at slot
    0), else 'Signer is not owner'
  for:
  - evidence-1
  - what
- id: threshold-code
  bytecode: '0x882066717e47e757a4495ac72d90a0ae51c4c7b2'
  has: 5b600654811015612a63576040517f08c379a0000000000000000000000000000000000000000000000000000000008152600401612a5a9061566156
  says: the signature count must be at least the threshold in slot 6, else 'Not enough signatures provided' (0x2a1e)
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  storage: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  slot: '0x6'
  is: '2'
  says: the wallet's signature threshold is 2
  for:
  - evidence-1
  - justification
  - what
- id: owner-count
  storage: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  slot: '0x7'
  is: '2'
  says: the wallet has 2 owners
  for:
  - action
  - what
- id: owner-a
  storage: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  slot: '0xe846ef434e62413da142b63c7a2906576518f2abba7ee6fc1d0ba034334c6ddc'
  is: '1'
  says: 0x00554cccb9737e644e2f487548de72c6f8e25e09 (the deployer) is an owner (mapping at slot 0)
  for:
  - action
  - what
- id: owner-b
  storage: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  slot: '0xb54ac6a88b33ce7358a6dd5b777f90bcd7a739b9e59ea25432acb4c52a131da2'
  is: '1'
  says: 0x618bccf83ae79039692af47733d3cd5f48f6850a is an owner (mapping at slot 0)
  for:
  - action
  - what
- id: code-a
  code: '0x00554cccb9737e644e2f487548de72c6f8e25e09'
  is: empty
  says: the first owner has no code
  for:
  - what
- id: code-b
  code: '0x618bccf83ae79039692af47733d3cd5f48f6850a'
  is: empty
  says: the second owner has no code
  for:
  - what
- id: rm-verify
  bytecode: '0x882066717e47e757a4495ac72d90a0ae51c4c7b2'
  has: 5b6000610a5e89898987612e1d565b90506000610a6d8288886129aa565b
  says: 0x19db1e34 hashes its arguments (0x2e1d) and runs the threshold signature check 0x29aa (0xa50)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rm-write
  bytecode: '0x882066717e47e757a4495ac72d90a0ae51c4c7b2'
  has: 2060006101000a81548160ff02191690831515021790555060076000815480929190610d44906147da565b9190505550600060075411
  says: 0x19db1e34 then clears each owner in the mapping and decrements the owner count in slot 7, which must stay
    above 0 (0xd1a)
  for:
  - action
  - evidence-2
- id: add-verify
  bytecode: '0x882066717e47e757a4495ac72d90a0ae51c4c7b2'
  has: 6000610fc089898987612ea7565b90506000610fcf8288886129aa565b
  says: 0x283d8d24 hashes its arguments (0x2ea7) and runs the threshold signature check 0x29aa (0xfb3)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-write
  bytecode: '0x882066717e47e757a4495ac72d90a0ae51c4c7b2'
  has: 60002060006101000a81548160ff0219169083151502179055506007600081548092919061122c90614b56565b91905055508080600101915050611047565b50
  says: 0x283d8d24 then sets each new owner in the mapping and increments the owner count in slot 7 (0x1200)
  for:
  - action
  - evidence-2
- id: secure-withdraw
  bytecode: '0x882066717e47e757a4495ac72d90a0ae51c4c7b2'
  has: 565b905060006116c08286866129aa565b90
  says: the ETH withdrawal 0x4c5fe53f runs the threshold signature check 0x29aa (0x16bc)
  for:
  - what
- id: small-limit
  bytecode: '0x882066717e47e757a4495ac72d90a0ae51c4c7b2'
  has: 5b60055485111561
  says: the one-signature ETH withdrawal 0x52712770 compares the amount with the limit in slot 5 (0x186e)
  for:
  - what
- id: small-verify
  bytecode: '0x882066717e47e757a4495ac72d90a0ae51c4c7b2'
  has: 5b905061193281858561301d56
  says: that withdrawal runs the one-owner signature check 0x301d (0x1925)
  for:
  - what
- id: limit
  storage: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  slot: '0x5'
  is: '40000000000000000'
  says: the one-signature limit is 0.04 ETH per call
  for:
  - what
- id: initialized
  storage: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  slot: '0x8'
  is: '1'
  says: the wallet is initialized
  for:
  - what
- id: no1271-impl
  selector: '0x882066717e47e757a4495ac72d90a0ae51c4c7b2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the wallet code has no ERC-1271 function
  for:
  - what
- id: no1271-proxy
  selector: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the proxy has no ERC-1271 function
  for:
  - what
- id: no1271-legacy
  bytecode: '0x882066717e47e757a4495ac72d90a0ae51c4c7b2'
  has: 20c13b0b
  absent: true
  says: the wallet code never names the legacy ERC-1271 selector, so an owner with code is never asked
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: nonce-eth
  storage: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  slot: '0x1'
  is: '0'
  says: 'the ETH withdrawal nonce (incremented at 0x16d5 and 0x1946) is 0: no ETH withdrawal has run'
  for:
  - what
- id: nonce-token
  storage: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  slot: '0x3'
  is: '0'
  says: the token withdrawal nonce (incremented at 0x1dc2) is 0
  for:
  - what
- id: nonce-admin
  storage: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  slot: '0x4'
  is: '0'
  says: 'the owner-operation nonce checked at 0xa0f is 0: no owner change has run'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8b4c5f32-r, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what: the card should say the wallet has never run a signed operation (ETH, token and owner nonces
    all 0) and holds nothing, i.e. it is dormant, as the rules require a notice to state (the card was edited after
    this answer)'
- who: reader-25, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Second issue on the unverified wallet proxy, added by the reader from the upgrade-signer row''s author:
    the implementation''s two owners (0x00554ccc, the deployer, and 0x618bccf8; threshold 2) must both sign large
    withdrawals and owner changes, and only their signed owner changes replace them; no ERC-1271. PQ-17 notice,
    INFORMATIONAL, impact liveness (one owner can still send up to the limit). Reader correction from the refuter:
    the card now says the wallet never ran a signed operation (nonces in slots 1, 3 and 4 are 0). Linked in related
    with contract-8b4c5f32-signer-upgrade-only. Candidate at bytecode level. Claimed after authoring by the lead''s
    state.db recovery step on #818.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both owners are in the slot-0 mapping with threshold 2 and no code; owner changes run the threshold check; no ERC-1271; signed nonces are 0"
  claims: "89d246d3e75212aed0662382fbfd0cb429ce95fd3af17151a3e4a54774f9a844"
related: [contract-8b4c5f32-signer-upgrade-only]
---

## What happens

This wallet pays out on its owners' ECDSA signatures; large withdrawals and owner changes need both of its two owners, neither with code today. An owner whose account takes real code stops counting; a delegation keeps working. It holds no ETH and has never run a signed operation.

## Evidence

- In the [bytecode](https://etherscan.io/address/0x882066717e47e757a4495ac72d90a0ae51c4c7b2#code), each signature is recovered with ECDSA, must be an owner's, and their count must reach the stored threshold of 2.
- In the same [bytecode](https://etherscan.io/address/0x882066717e47e757a4495ac72d90a0ae51c4c7b2#code), the functions that add and remove owners run only with that threshold of owner signatures.

## Reviewer notes

### Mechanism

The proxy 0x8b4c…819a delegates to 0x8820…c7b2 (unverified; read from its disassembly). Signature check at 0x29aa: signatures in 65-byte pieces, count >= slot 6 ('Not enough signatures provided'), each low-s, v 27/28, recovered by STATICCALL to precompile 0x01 with all gas (0x2beb), non-zero, ascending, and owners[signer] in the mapping at slot 0 (0x34b4, 'Signer is not owner'). Selector 0x19db1e34 (body 0x8f4) requires the caller to be an owner or the wallet itself, the nonce in slot 4, then hashes (0x2e1d) and runs 0x29aa, lowers the threshold, clears owners in slot 0 and decrements the count in slot 7 ('No owners left active'). Selector 0x283d8d24 (body 0xe56) is the same with 0x2ea7 and 0x29aa, sets new owners ('Duplicate owner'), raises the threshold within the count. Withdrawals 0x4c5fe53f (ETH, 0x16bc) and 0x0cf10342 (tokens, 0x730), the limit setter 0x3985b20b and token settings 0xbb764abc also run 0x29aa. 0x52712770 sends ETH up to slot 5 (0.04 ETH) per call on one owner signature (0x301d, 'Signature validation failure' when no owner signed); 0x7fbfc4ab is its token twin. At the block: threshold 2, owner count 2, owners 0x00554ccc… (the deployer) and 0x618bccf8…, both without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for an owner with code: neither isValidSignature selector is in the proxy or the implementation; the only EXTCODESIZE (0x3561) is in the token-transfer helper, not the signature path.
- Ruled out: A direct path: the owner-change functions check the caller (owner or the wallet itself) in addition to the signatures, never instead of them.
- Ruled out: Funds locked: one remaining owner can still send ETH in pieces up to the 0.04 ETH limit per call with its own signature, so impact is liveness.
- Ruled out: Another fix path: the proxy's own upgrade, signed by its upgrade signers (the same two addresses), is the other card on this address and is not folded in here.
- Ruled out: Breaks by itself: every recovery forwards all gas (GAS before STATICCALL); no fixed gas amount.
- Ruled out: Unused implementation: this address is the proxy and is initialized (slot 8 = 1, threshold 2, both owners set).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
