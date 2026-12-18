---
id: contract-38b99963-rotate-signer-before-migrating
format: 2
title: Signer key for the signed mint must rotate before that account takes real code
status: candidate
severity: INFORMATIONAL
justification: One stored signer key is checked; the owner can replace it before the signer takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38b9996376cffec77362fccb1cd15ba43c210db8'
  label: 'deployed by Tom Sachs Rocket Factory: Deployer'
  code: bytecode
  code_url: https://etherscan.io/address/0x38b9996376cffec77362fccb1cd15ba43c210db8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x76c54c77a58c376ff9533b3582b1f73c49049126'
value:
  usd: 2021
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSignerAddress before the signer account takes real code, if the signed mint is
  ever reopened.
evidence_level: bytecode
checks:
- id: sel-sigmint
  selector: '0x38b9996376cffec77362fccb1cd15ba43c210db8'
  fn: signatureMint(uint256,uint8[],uint8[],bytes)
  says: the contract exposes a signed mint function
  for:
  - what
- id: cmp
  bytecode: '0x38b9996376cffec77362fccb1cd15ba43c210db8'
  has: 5b6004546001600160a01b0316610cdc610ca0878787611cc8
  says: signatureMint loads the stored signer (slot 4) and compares it with the address the ECDSA recovery returns
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x38b9996376cffec77362fccb1cd15ba43c210db8'
  fn: signerAddress()(address)
  is: '0x859B00074BEFc8beDe1F47e82EF240A85205CE59'
  says: the stored signer key
  for:
  - what
  - whose
- id: setsigner
  bytecode: '0x38b9996376cffec77362fccb1cd15ba43c210db8'
  has: 6117e9565b600480546001600160a01b031916
  says: setSignerAddress runs the onlyOwner check and replaces the signer in slot 4
  for:
  - action
  - evidence-1
  - justification
  - whose
- id: owner
  call: '0x38b9996376cffec77362fccb1cd15ba43c210db8'
  fn: owner()(address)
  is: '0x76c54c77A58c376fF9533b3582B1f73c49049126'
  says: the owner who can replace the signer
  for:
  - justification
- id: owner-code
  nonce: '0x76c54c77a58c376ff9533b3582b1f73c49049126'
  min: 226
  says: the owner account has sent transactions and is live
  for:
  - justification
- id: end
  call: '0x38b9996376cffec77362fccb1cd15ba43c210db8'
  fn: privateMintDateEnd()(uint256)
  is: '1707368399'
  says: the signed mint window ended on 2024-02-08
  for:
  - what
- id: window
  bytecode: '0x38b9996376cffec77362fccb1cd15ba43c210db8'
  has: 4260095410155b610c2757
  says: signatureMint reverts once block time reaches privateMintDateEnd (slot 9)
  for:
  - what
- id: setend
  bytecode: '0x38b9996376cffec77362fccb1cd15ba43c210db8'
  has: 6117e9565b600955
  says: setPrivateMintDateEnd runs the onlyOwner check and writes slot 9, so the owner can reopen the window
  for:
  - action
  - what
- id: tx-mint
  tx: '0x3d8d7375fcab5c9d79ff1a69d3c4080d4f58e3618acc4401317e1e296b1d850b'
  to: '0x38b9996376cffec77362fccb1cd15ba43c210db8'
  ok: true
  says: a signatureMint call that succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-31, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Tom Sachs Rocket Factory minter: signatureMint recovers with ECDSA (all gas) and compares
    with one signer in slot 4, which the live owner (nonce 226) can replace with setSignerAddress; no ERC-1271.
    Re-rated LOW -> INFORMATIONAL PQ-17 (migration notice). The signed-mint window closed 2024-02-08, but the owner
    can reopen it with setPrivateMintDateEnd and the contract holds 1.12 ETH: dormant, not retired. Candidate on
    bytecode evidence. Refuter unsure only because no replay was available (breaks-by-itself could-not-check); every
    other attempt held; no correction by the reader.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signatureMint compares ECDSA result with slot 4 signer; onlyOwner setSignerAddress and setPrivateMintDateEnd (bytecode checks ok); window ended 1707368399"
  claims: "75069cb94891b590cc662439797edd25327afbdffcaff5794941df7f147252eb"
related: []
---

## What happens

This minter mints planets and rooms when the stored signer key signs for the caller, recovered with ECDSA. The signed mint is dormant: its window closed in February 2024, and the owner can reopen it. If the signer account takes real code, the mint stops; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x38b9996376cffec77362fccb1cd15ba43c210db8#code) compares the recovered address with the stored signer, which an owner-only setter replaces.
- A [signed mint](https://etherscan.io/tx/0x3d8d7375fcab5c9d79ff1a69d3c4080d4f58e3618acc4401317e1e296b1d850b) went through in January 2024.

## Reviewer notes

### Mechanism

Unverified bytecode. signatureMint (0x532b8481) jumps to 0x0bba, which requires privateMintDate (slot 7) <= block.timestamp < privateMintDateEnd (slot 9), then checks the badge is unused, loads slot 4 (signerAddress, 0x859b00074befc8bede1f47e82ef240a85205ce59, an EOA with nonce 0), recovers the eth_sign hash with OpenZeppelin ECDSA (STATICCALL to precompile 1 forwarding all gas at pc 11500) and reverts 'Invalid signature for the caller' when they differ. setSignerAddress (0x046dc166) and setPrivateMintDateEnd (0x1d34b400) call the onlyOwner modifier (0x17e9, slot 0 == caller) and write slots 4 and 9. Owner 0x76c54c77a58c376ff9533b3582b1f73c49049126 is an EOA with nonce 226. PUSH20 constants: only 0x1bdc881d1a194819da5d995b881c9bdbdb481a59, which is part of a revert string, not a key. PUSH32 constants: revert strings, the eth_sign prefix, OpenZeppelin's s upper bound and the OwnershipTransferred topic; no key constant. The only key the signature path compares with is slot 4.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL forwards GAS (pc 11499-11500).
- Ruled out: an ERC-1271 path for a signer with code: the bytecode has no isValidSignature selector 0x1626ba7e or 0x20c13b0b.
- Ruled out: the signer's own direct path for the same act: the signer is not the owner; ownerMint is the owner's, not the signer's, and no function lets the signer mint for a caller without a signature.
- Ruled out: not in use: it holds 1.12 ETH, the owner is a live EOA that can withdraw it and reopen the window, so it is dormant, not retired.
- Ruled out: copies: none in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
