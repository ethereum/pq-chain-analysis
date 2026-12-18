---
id: contract-4ccf883d-signer-upgrade-only
format: 2
title: Proxy owners must replace keys by upgrade before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until an owner's account takes real code; only an upgrade the owners sign can replace that
  owner's key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ccf883d9a45d77f90cb006e51dae10164bd53ad'
  code: bytecode
  code_url: https://etherscan.io/address/0x4ccf883d9a45d77f90cb006e51dae10164bd53ad#code
  proxy_of: '0x99e4c1169c27515fd235917766ce4215b19b4c3d'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Sign an upgrade that replaces an owner's key before that owner's account moves to real code; an EIP-7702
  delegation keeps working.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x4ccf883d9a45d77f90cb006e51dae10164bd53ad'
  has: 600060018d868686604051600081526020016040
  says: the proxy calls the ecrecover precompile (address 1) for each signature
  for:
  - evidence-1
  - justification
  - what
- id: not-self
  call: '0x4ccf883d9a45d77f90cb006e51dae10164bd53ad'
  data: '0xd4fa45340000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000412345678000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Not a self-call
  says: execute only calls the proxy itself
  for:
  - action
  - what
- id: one-sig
  call: '0x4ccf883d9a45d77f90cb006e51dae10164bd53ad'
  data: '0xd4fa45340000000000000000000000004ccf883d9a45d77f90cb006e51dae10164bd53ad000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000412345678000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Not enough signatures provided
  says: one signature is not enough for execute
  for:
  - evidence-2
  - what
- id: threshold
  storage: '0x4ccf883d9a45d77f90cb006e51dae10164bd53ad'
  slot: '0x1f71be69acaa5df5987e50b91490798dd3eff1b2ddec8c46b73c371070a2c588'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the signature threshold execute reads is 2
  for:
  - evidence-2
  - what
- id: strangers
  call: '0x4ccf883d9a45d77f90cb006e51dae10164bd53ad'
  data: '0xd4fa45340000000000000000000000004ccf883d9a45d77f90cb006e51dae10164bd53ad000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000243659cfe6000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008229c621348541fe249693336fa98e240df71e64b864e28aee762ac1009c5014f77ee47314946de025163bef1aa20ce413be6bf2b869d0017d5097625a4bff198a1c9b6262e866afbf10c590ce1547e93af45135003743bcb10726adc114ea8850042105275f55a35a205c3ceaa8ea54ef826c2eb02331cbb9bd69925f6e3ae85cda1c000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Signature validation failure
  says: two valid ECDSA signatures of an upgrade by keys outside the owner list are refused
  for:
  - evidence-1
  - justification
  - what
- id: upgrade-self
  call: '0x4ccf883d9a45d77f90cb006e51dae10164bd53ad'
  data: '0x3659cfe60000000000000000000000004ccf883d9a45d77f90cb006e51dae10164bd53ad'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Only callable from within contract
  says: upgradeTo runs only as a call from the proxy itself
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: impl-absent
  bytecode: '0x99e4c1169c27515fd235917766ce4215b19b4c3d'
  has: 7205e0ddcd03ff98b0b963b522f08ebeccd4c4e6629f42d0d907ae576afb651e
  absent: true
  says: the implementation's code does not refer to the proxy's owner-list slot
  for:
  - action
  - justification
  - what
- id: impl
  storage: '0x4ccf883d9a45d77f90cb006e51dae10164bd53ad'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000099e4c1169c27515fd235917766ce4215b19b4c3d'
  says: the proxy delegates to implementation 0x99e4c116
  for:
  - notes
- id: nonce
  call: '0x4ccf883d9a45d77f90cb006e51dae10164bd53ad'
  data: '0xee482528'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the execute nonce is 0: no signed call has run'
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4ccf883d9a45d77f90cb006e51dae10164bd53ad'
  is: 0
  says: the proxy holds no ETH
  for:
  - what
- id: owner-a
  storage: '0x4ccf883d9a45d77f90cb006e51dae10164bd53ad'
  slot: '0x8f1a78e5dd8a70d4cc57e365ff42182f03f2d1434a4b06c8c00f81d237773da3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x00554cccb9737e644e2f487548de72c6f8e25e09 is an owner
  for:
  - what
- id: owner-b
  storage: '0x4ccf883d9a45d77f90cb006e51dae10164bd53ad'
  slot: '0xe9a9f569e6f70b375601c96d0f8854c1afb2d4696fdd2c1c2582799a6d7caa09'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x19a64c667ca029d53b6a09e4dfceeae56d14d4b0 is an owner
  for:
  - what
- id: owner-a-eoa
  code: '0x00554cccb9737e644e2f487548de72c6f8e25e09'
  is: empty
  says: first owner has no code
  for:
  - what
- id: owner-b-eoa
  code: '0x19a64c667ca029d53b6a09e4dfceeae56d14d4b0'
  is: empty
  says: second owner has no code
  for:
  - what
- id: upgrade-and-call-self
  call: '0x4ccf883d9a45d77f90cb006e51dae10164bd53ad'
  data: '0x4f1ef2860000000000000000000000004ccf883d9a45d77f90cb006e51dae10164bd53ad00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Only callable from within contract
  says: upgradeToAndCall is self-call only
  for:
  - upgradeable
- id: impl-caller-dead
  call: '0x4ccf883d9a45d77f90cb006e51dae10164bd53ad'
  data: '0x0cf103420000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Invalid caller address
  says: a withdrawal function refuses an outside caller
  for:
  - what
- id: impl-caller-self
  call: '0x4ccf883d9a45d77f90cb006e51dae10164bd53ad'
  data: '0x0cf103420000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4ccf883d9a45d77f90cb006e51dae10164bd53ad'
  reverts_with: Token is not enabled for withdrawal
  says: the same token-withdrawal function runs when the proxy calls itself
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-4ccf883d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: not only admin calls; every implementation function, withdrawals included, runs only
    via the owners'' signed execute; what-2: omit nothing: there are exactly two owners and threshold two, so one
    migrating owner ends all signed calls and any future upgrade; whose/impact: the card should say the contract
    is a withdrawal vault whose ETH and token exits need both owners (funds-locked for anything later held), not
    only admin; facts: Upgradeable shows not established though the owners can upgra (the card was edited after
    this answer)'
- who: reader-19, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified proxy (implementation 0x99e4c116, a withdrawal vault) runs every call to its logic
    only through an execute that needs ECDSA signatures from two stored owners. Its two owner keys are plain accounts
    (0x00554ccc..., 0x19a64c66...), and only a self-call upgrade they sign can change them. Re-rated from HIGH to
    INFORMATIONAL PQ-17, a migration notice: an owner whose account takes real code stops counting. Corrections
    after the refuter: what-1 now says every call to the logic (withdrawals included) needs the owners, not only
    admin calls; what-2 names the two owners with storage and code checks; upgradeable is stated yes with the self-call
    upgrade checks; the owner question is answered and removed. whose stays empty: the proxy holds no ETH. Stays
    a candidate: the code is unverified.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks show a 2-of-owners ecrecover execute, self-call-only upgradeTo/AndCall, EOA owners, and an implementation that lacks the owner slot; every implementation write function needs a self-call."
  claims: "f49edfa534ea5b766f9d2746acc048d09fea3b0d28399c21dc436101b31a8c3f"
related: []
---

## What happens

Every call to this proxy's logic, withdrawals and upgrades included, runs only when two of its stored owners sign it with ECDSA. Two owner keys, both plain accounts, are set, and only an upgrade they sign changes them. An owner whose account takes real code stops counting. It holds no ETH today.

## Evidence

- [Proxy code](https://etherscan.io/address/0x4ccf883d9a45d77f90cb006e51dae10164bd53ad#code) recovers each signature with ecrecover and refuses signers outside its owner list.
- [Proxy code](https://etherscan.io/address/0x4ccf883d9a45d77f90cb006e51dae10164bd53ad#code) needs two signatures and lets upgradeTo run only as a call from itself.

## Reviewer notes

### Mechanism

Unverified proxy, read from its bytecode. execute(address,bytes,bytes) (0xd4fa4534) requires the target to be the proxy itself ('Not a self-call'), no ETH, and calldata of at least 4 bytes; it hashes (target, keccak(data), nonce) under an EIP-712 domain, splits the signatures into 65-byte pieces, requires their count to reach the threshold kept at slot 0x1f71..c588 (2 at the block), recovers each with the ecrecover precompile (STATICCALL with all gas), requires ascending signers and that each is in the owner mapping at keccak(signer, 0x7205..651d), then increments the nonce (slot 0x05c4..6196) and calls itself with the data. upgradeTo and upgradeToAndCall run only when the caller is the proxy itself, so an upgrade needs execute. The fallback refuses callers that are owners and delegates everyone else to the implementation kept at slot 0x3608..2bbc (0x99e4c116). The proxy's only SSTOREs write the implementation slot and the nonce; the owner list and threshold are written only at deployment. The implementation's code does not contain the owner-slot constant. So only a signed upgrade to code that rewrites those slots can replace an owner. An owner whose account takes real code recovers to nothing under EIP-8151 and execute reverts ('Invalid signature').

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for an owner: execute never reads the caller, upgradeTo needs a self-call (reverts 'Only callable from within contract' for others), and the fallback refuses owners.
- Ruled out: an ERC-1271 path for owners with code: the proxy has no isValidSignature call; the recovery goes only through the precompile.
- Ruled out: a fixed gas amount: the precompile is called with all remaining gas (GAS before STATICCALL).
- Ruled out: the implementation 0x99e4c116 is a multisig wallet with its own owner list and withdrawal signatures in other storage; its owner functions do not reach the proxy's owner list (the slot constant is absent from its code). Its own signers, if any, are a separate question for that code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
