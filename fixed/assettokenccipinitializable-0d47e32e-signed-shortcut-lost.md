---
id: assettokenccipinitializable-0d47e32e-signed-shortcut-lost
format: 2
title: Permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'A notice: permit stops for holders whose accounts take real code; approve still sets the same allowance.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d47e32ee58f0a34c9c25d32f1e518ad1c0f6493'
  name: AssetTokenCCIPInitializable
  code: verified
  code_url: https://etherscan.io/address/0x0d47e32ee58f0a34c9c25d32f1e518ad1c0f6493#code
  copies: 28
  family: 30e520ccd65e3b55600aa618398cc9f1
  admin: '0x1dee90df6cdd8a7da3510fb5b0305efe57239641'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve instead of signing a permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: clonecode
  code: '0x0d47e32ee58f0a34c9c25d32f1e518ad1c0f6493'
  is: contract
  bytes: 44
  says: the address holds 44 bytes of contract code
  for:
  - evidence-2
  - what
- id: clonerun
  bytecode: '0x0d47e32ee58f0a34c9c25d32f1e518ad1c0f6493'
  has: 363d3d37363d73f49474ed86ba26eefd3108717cec33c05e67c1bb5af4
  says: its code copies the calldata and delegatecalls 0xf49474ed86ba26eefd3108717cec33c05e67c1bb with all gas (an
    EIP-1167 clone)
  for:
  - evidence-2
  - what
- id: selpermit
  selector: '0xf49474ed86ba26eefd3108717cec33c05e67c1bb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code it runs dispatches permit
  for:
  - evidence-1
  - what
- id: selapprove
  selector: '0xf49474ed86ba26eefd3108717cec33c05e67c1bb'
  fn: approve(address,uint256)
  says: the code it runs dispatches approve
  for:
  - action
  - what
- id: ecrec
  bytecode: '0xf49474ed86ba26eefd3108717cec33c05e67c1bb'
  has: 6020806080600060015afa8c3d5114611c3d5763ddafbaef6000526004601cfd
  says: permit calls the ecrecover precompile (address 1) with all gas and reverts with 0xddafbaef unless the recovered
    address equals owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permitslot
  bytecode: '0xf49474ed86ba26eefd3108717cec33c05e67c1bb'
  has: 6303faf4f960a51b89176040526034602c20889055
  says: after the recovery, permit writes the allowance slot of seed 0x7f5e9f20 (0x03faf4f9 << 165) keyed by owner
    and spender
  for:
  - justification
  - what
- id: approve
  bytecode: '0xf49474ed86ba26eefd3108717cec33c05e67c1bb'
  has: 637f5e9f20600c5233600052816034600c2055
  says: approve writes the allowance slot of seed 0x7f5e9f20 keyed by the caller and the spender, with no signature
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0xf49474ed86ba26eefd3108717cec33c05e67c1bb'
  has: 1626ba7e
  absent: true
  says: the code it runs has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: name
  source: '0x0d47e32ee58f0a34c9c25d32f1e518ad1c0f6493'
  file: contracts/assetToken/ccip/AssetTokenCCIPInitializable.sol
  line: 15
  has: contract AssetTokenCCIPInitializable is AssetTokenInitializable
  says: the verified source the tools match to this address declares AssetTokenCCIPInitializable
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0d47e32e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: the header says Code: verified, but the tool read verified=false and Etherscan shows only
    a similar-match source for 0xf494...; the card should say bytecode (or that the source is a similar match),
    consistent with its evidence level bytecode. (the card was edited after this answer)'
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A 44-byte clone whose code''s permit compares the ecrecover result with the owner, beside approve
    for the caller; no ERC-1271 path. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; a candidate.
    The refuter disagreed on the card''s verified-code header, since the clone''s code has only a similar-match
    source; the header is the tool''s, so the reader kept it, added the tool''s contract name with a check, and
    left the point as an open question.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: clone runs code whose permit compares ecrecover with the owner (clonerun, ecrec, permitslot); approve writes the same slot for the caller (approve); no ERC-1271 (no1271); name backed (name)"
  claims: "e4e167bd1f2eec68ec962695be50eeacc4cb43ad2422dddffbb11e384aa78314"
related: []
---

## What happens

This token lets a holder set an allowance by a signed permit or by calling approve directly. The permit is checked only with ECDSA, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [The code it runs](https://etherscan.io/address/0xf49474ed86ba26eefd3108717cec33c05e67c1bb#code) requires the permit signer recovered by ecrecover to be the owner named, with no ERC-1271 path.
- [This address](https://etherscan.io/address/0x0d47e32ee58f0a34c9c25d32f1e518ad1c0f6493#code) is a 44-byte minimal clone of that code with its own state.

## Reviewer notes

### Mechanism

The address is a 44-byte EIP-1167 clone that delegates every call to 0xf49474ed86ba26eefd3108717cec33c05e67c1bb, so its state is its own. That code is a Solady-style ERC-20 in assembly. permit (0xd505accf) reverts once the deadline has passed (error 0x1a15a3cc), reads the owner's nonce, builds the EIP-712 digest, calls the ecrecover precompile with all gas and reverts (error 0xddafbaef) unless the recovered address equals the owner argument; it then bumps the nonce and writes the allowance slot keyed by owner and spender (seed 0x7f5e9f20). approve (0x095ea7b3) writes the same slot for the caller directly, with no other guard. A holder whose account takes real code gets nothing back from ecrecover under EIP-8151 and loses permit, but keeps approve.

### Checks

- Header facts: this address alone, at block 26,438,999; 28 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor 0x20c13b0b appears in the code it runs.
- Ruled out: a second signed path: the code it runs has one call to the ecrecover precompile, in permit; the other static calls go to addresses taken from state or to itself.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all gas (GAS before STATICCALL).
- Ruled out: a loss with nobody migrating: permit checks the signature in the same call that uses it, so it is not a signature another party already relied on.
- Ruled out: the 27 other addresses that run this code are their own rows and are not described here.

### Questions

- The tools read this address as verified through an Etherscan similar match from another address, while neither this clone nor 0xf49474ed86ba26eefd3108717cec33c05e67c1bb has source on Sourcify: should a similar-match source count as verified for this clone?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
