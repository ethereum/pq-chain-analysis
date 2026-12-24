---
id: contract-33d71bca-fixed-signer
format: 2
title: Metaero FLY reward claims stop if the fixed voucher signer takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, NFT holders lose the claim and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33d71bca7a80aa5b9c8e8f681e239dfe6ac36e14'
  code: bytecode
  code_url: https://etherscan.io/address/0x33d71bca7a80aa5b9c8e8f681e239dfe6ac36e14#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc90a5663326637d6c852258400ca9643ca4aef5f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the voucher signer's account free of real code while claims are needed; this contract cannot replace
  its signer.
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0x33d71bca7a80aa5b9c8e8f681e239dfe6ac36e14'
  has: 7f000000000000000000000000c90a5663326637d6c852258400ca9643ca4aef5f6001600160a01b031661045e
  says: the code pushes the constant signer address at the comparison with the recovered address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-call
  call: '0x33d71bca7a80aa5b9c8e8f681e239dfe6ac36e14'
  fn: signer()(address)
  is: '0xc90a5663326637d6c852258400ca9643ca4aef5f'
  says: the contract's signer is 0xc90a…ef5f
  for:
  - justification
  - what
- id: owner-call
  call: '0x33d71bca7a80aa5b9c8e8f681e239dfe6ac36e14'
  fn: owner()(address)
  is: '0xc90a5663326637d6c852258400ca9643ca4aef5f'
  says: the owner is the same address as the signer
  for:
  - action
- id: signer-eoa
  code: '0xc90a5663326637d6c852258400ca9643ca4aef5f'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: recover
  bytecode: '0x33d71bca7a80aa5b9c8e8f681e239dfe6ac36e14'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a STATICCALL to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: no-setter
  selector: '0x33d71bca7a80aa5b9c8e8f681e239dfe6ac36e14'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner function
  for:
  - action
  - justification
  - what
- id: no-1271
  selector: '0x33d71bca7a80aa5b9c8e8f681e239dfe6ac36e14'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: claim-sel
  selector: '0x33d71bca7a80aa5b9c8e8f681e239dfe6ac36e14'
  fn: claim(uint256,uint256,uint256,uint256,uint256,uint256,bytes)
  says: the code has the claim function
  for:
  - what
- id: pilot-gate
  bytecode: '0x33d71bca7a80aa5b9c8e8f681e239dfe6ac36e14'
  has: 72141a5b1bdd08139195081b9bdd081bdddb995960
  says: the claim pushes the revert text Pilot NFT not owned (as a shifted constant), its check that the caller
    holds a Pilot NFT
  for:
  - what
  - whose
- id: mint
  bytecode: '0x33d71bca7a80aa5b9c8e8f681e239dfe6ac36e14'
  has: 7f000000000000000000000000045fbcd8b31ca40f60f0535040cef485025c18f6909116906340c10f19
  says: the claim calls mint(address,uint256) on the FLY token
  for:
  - evidence-2
  - what
  - whose
- id: minter
  call: '0x045fbcd8b31ca40f60f0535040cef485025c18f6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x33d71bca7a80aa5b9c8e8f681e239dfe6ac36e14'
  is: true
  says: this contract holds FLY's minter role
  for:
  - evidence-2
  - what
- id: fly-name
  call: '0x045fbcd8b31ca40f60f0535040cef485025c18f6'
  fn: name()(string)
  is: Metaero FLY
  says: the minted token is Metaero FLY
  for:
  - what
- id: fly-admin
  call: '0x045fbcd8b31ca40f60f0535040cef485025c18f6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc90a5663326637d6c852258400ca9643ca4aef5f'
  is: true
  says: the signer holds FLY's admin role
  for:
  - notes
- id: not-paused
  call: '0x33d71bca7a80aa5b9c8e8f681e239dfe6ac36e14'
  fn: paused()(bool)
  is: false
  says: claims are not paused at the block
  for:
  - justification
- id: "who-sends"
  call: "0x33d71bca7a80aa5b9c8e8f681e239dfe6ac36e14"
  data: "0x821b340c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "Pilot NFT not owned"
  says: "any account can send claim: a plain one is stopped by a check on its input, not by who it is"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-33d71bca, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Metaero FLY claim contract: vouchers for Pilot NFT holders must be signed by 0xc90a..ef5f,
    a constant with no setter. PQ-17 notice, INFORMATIONAL from MEDIUM: breaks only if that key moves to real code;
    not PQ-15, since the signer can already stop every voucher with pause() without migrating. Claims work at the
    block. Refuter agrees. Candidate at bytecode level.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim compares the recovery with constant 0xc90a..ef5f; no setter or ERC-1271; claims work at the block"
  claims: "7e9310ab55f5cb6847d3a396e30dedf36945de86fa3477d9108a5c9c23129066"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NFT holders hold the key's signature and lose the claim; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "5121e3359a2615f8b280c687cb812a569c09e67d692d0d2c13d7cbd2be7e5c27"
related: []
---

## What happens

A Pilot NFT holder claims Metaero FLY tokens here with a voucher signed by one key written into the code, which no function can replace. If that key's account takes real code, claims stop and NFT holders cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x33d71bca7a80aa5b9c8e8f681e239dfe6ac36e14#code) compares the recovered address with the constant signer 0xc90a…ef5f and has no ERC-1271 check.
- The claim mints [FLY](https://etherscan.io/address/0x045fbcd8b31ca40f60f0535040cef485025c18f6), where this contract holds the minter role.

## Reviewer notes

### Mechanism

claim(uint256,uint256,uint256,uint256,uint256,uint256,bytes) (selector 0x821b340c) reverts while paused, asks the Pilot NFT contract 0x32eb…6e32 for the caller's Xbox id (revert 'Pilot NFT not owned'), refuses a voucher hash already used, recovers the 65-byte signature with ecrecover (STATICCALL to 0x01 with all remaining gas) and compares the result with the constant 0xc90a5663326637d6c852258400ca9643ca4aef5f pushed at the comparison site. It then reads the caller's stats from the Pilot contract, calls FLY.mint(address,uint256) and Pilot.updateMetrics. signer() is a pure getter of the same constant. The contract is not a proxy and has no function that sets a signer. Its owner is the same address as the signer; it was not paused at the block. Amended text: NFT holders send the key's signature and lose the claim when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the recovery forwards all remaining gas (GAS before STATICCALL), so the higher price alone breaks nothing.
- Ruled out: ERC-1271: the selector isValidSignature(bytes32,bytes) is absent from the code.
- Ruled out: a direct path: the signer also holds FLY's admin role and could grant itself the minter role and mint, but that path is the key holder's own and does not serve the Pilot holders who claim with vouchers; the owner functions here are only pause, unpause, setEmissionMul and ownership.
- Ruled out: a rechecked voucher: the signature is checked in the same call that mints, and the code shows nothing a holder gives up against an unclaimed voucher.
- Ruled out: key state: the signer account has no code at the block and has sent transactions (nonce 78).
- Ruled out: the Pilot NFT contract 0x32eb…6e32 also exposes signer() returning the same key and a signed mintPilotNFT; that is another contract and another row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
