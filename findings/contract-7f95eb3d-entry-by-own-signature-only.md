---
id: contract-7f95eb3d-entry-by-own-signature-only
format: 2
title: My Joonity NFT sale needs the buyer's own key; real-code accounts cannot mint
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a buyer moves its own account to real code; the supply is sold out, so nobody is blocked
  today.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f95eb3dc49f05de972486f9d2a0840a0dc1ee7b'
  code: decompiled
  code_url: code/0x8edcc861982eb936bec79e57c1173a5b93eb002d408e23ed4c551a5499b870cd.sol
  copies: 2
  family: 7729d73b9bf4a0e6bb9cd9148d022ed4
  upgradeable: 'no'
  admin: '0x7779fd42537c808cbd3db817f7e046c5eeab42ce'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Mint before moving the buying account to real code; the sale is full until the owner raises the supply with
  setMaxSupply.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x7f95eb3dc49f05de972486f9d2a0840a0dc1ee7b'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls precompile 1 (ecrecover) forwarding all gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x7f95eb3dc49f05de972486f9d2a0840a0dc1ee7b'
  has: 336001600160a01b0382161415
  says: the recovered address is compared with the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  selector: '0x7f95eb3dc49f05de972486f9d2a0840a0dc1ee7b'
  fn: mint(uint256,bytes)
  says: the mint function exists
  for:
  - what
- id: setmax
  selector: '0x7f95eb3dc49f05de972486f9d2a0840a0dc1ee7b'
  fn: setMaxSupply(uint256)
  says: a function to set the maximum supply exists
  for:
  - action
- id: wl
  call: '0x7f95eb3dc49f05de972486f9d2a0840a0dc1ee7b'
  fn: onlyWhitelisted()(bool)
  is: true
  says: the signature requirement is switched on
  for:
  - what
- id: supply
  call: '0x7f95eb3dc49f05de972486f9d2a0840a0dc1ee7b'
  fn: totalSupply()(uint256)
  is: 1
  says: one token is minted
  for:
  - evidence-2
  - justification
  - what
- id: maxs
  call: '0x7f95eb3dc49f05de972486f9d2a0840a0dc1ee7b'
  fn: maxSupply()(uint256)
  is: 1
  says: the maximum supply is one
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x7f95eb3dc49f05de972486f9d2a0840a0dc1ee7b'
  fn: owner()(address)
  is: '0x7779fd42537c808cbd3db817f7e046c5eeab42ce'
  says: the owner address
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7f95eb3d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-79, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: NFT sale where any buyer but the owner mints only with a message signed by their own key (ecrecover
    matched to the caller): PQ-21 (entry only by one''s own signature) INFORMATIONAL, not the study''s PQ-20 account-logic
    row; supply 1 of 1 is minted (dormant, the owner can raise it with setMaxSupply). Candidate (bytecode). The
    first reviewer rejected PQ-20 as the wrong pattern; I re-filed it as PQ-21 and a second reviewer accepted. Refuter
    agreed on the first form.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover with all gas compared to the caller, onlyWhitelisted true, supply 1 of max 1 (dormant, owner can reopen via setMaxSupply); PQ-21 fits and the card states the path state."
  claims: "c34b69038c36a80eb36275b7d2be8a363ef0cd6027aae3868c54cd5db726b983"
related: []
---

## What happens

Anyone but the owner mints only with a message signed by their own key, recovered with ecrecover and matched to the caller. A buyer whose account takes real code can no longer mint; an EIP-7702 delegation still works. The supply of 1 is already minted, so nothing is blocked today.

## Evidence

- The [contract code](https://etherscan.io/address/0x7f95eb3dc49f05de972486f9d2a0840a0dc1ee7b#code) is unverified; its bytecode compares the recovered signer with the caller.
- [totalSupply](https://etherscan.io/address/0x7f95eb3dc49f05de972486f9d2a0840a0dc1ee7b#readContract) is 1 and the maximum supply is 1.

## Reviewer notes

### Mechanism

The mint function (selector db7fd408) hashes this contract, the caller and a type byte, recovers the signer of that hash with OpenZeppelin ECDSA (staticcall to precompile 1 with all gas) and requires it to equal the caller. It runs for every caller except the owner while onlyWhitelisted is true. Read from bytecode; the decompiler was a lead.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: fixed gas for ecrecover: the call forwards all gas (GAS before STATICCALL), so no PQ-14 issue.
- Ruled out: the owner is exempt from the signature and is an EOA at the block.
- Ruled out: the owner can raise the supply (setMaxSupply, selector 6f8b44b0) and restart the sale; this card does not claim funds are held or locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
