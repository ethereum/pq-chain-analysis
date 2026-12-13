---
id: contract-744223b5-rotate-signer-before-migrating
format: 2
title: Prize claim signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims need one stored ECDSA key; the owner can replace it before that key's account takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x744223b5ca23545020372d69fcd4b73cf404b1ff'
  code: bytecode
  code_url: https://etherscan.io/address/0x744223b5ca23545020372d69fcd4b73cf404b1ff#code
  copies: 1
  upgradeable: 'no'
  admin: '0x05c24ba5ff8b2995ae581a5cefdbd181756f1f22'
value:
  usd: 10
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before its account takes real code, and before claims are unpaused.
evidence_level: bytecode
checks:
- id: claim
  bytecode: '0x744223b5ca23545020372d69fcd4b73cf404b1ff'
  has: 5b611e958787876128fe56
  says: claim calls the signature routine before it hands out a prize
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0x744223b5ca23545020372d69fcd4b73cf404b1ff'
  has: 6000600187878787604051600081526020016040526040516130e59493929190613e05565b6020604051602081039080840390855afa
  says: the signature routine calls the ecrecover precompile at address 0x01 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x744223b5ca23545020372d69fcd4b73cf404b1ff'
  has: 14158015612a125750601160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b612a1b57600080fd
  says: the recovered address must be non-zero and equal to the signer stored in slot 0x11, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: signerslot
  storage: '0x744223b5ca23545020372d69fcd4b73cf404b1ff'
  slot: '0x11'
  is: '0x000000000000000000000000025ee10b7b82b32b96b3c62ee052650c72c2b907'
  says: the stored signer is 0x025ee10b7b82b32b96b3c62ee052650c72c2b907
  for:
  - what
- id: signercode
  code: '0x025ee10b7b82b32b96b3c62ee052650c72c2b907'
  is: empty
  says: the signer's account has no code
  for:
  - what
- id: setsigner
  bytecode: '0x744223b5ca23545020372d69fcd4b73cf404b1ff'
  has: 5b6113c1612332565b80601160006101000a8154
  says: setSigner runs the owner check and writes the new signer into slot 0x11
  for:
  - action
  - evidence-1
  - justification
- id: onlyowner
  bytecode: '0x744223b5ca23545020372d69fcd4b73cf404b1ff'
  has: 5b600060019054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1633
  says: the owner check compares the caller with the owner stored in slot 0
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x744223b5ca23545020372d69fcd4b73cf404b1ff'
  fn: owner()(address)
  is: '0x05c24ba5ff8b2995ae581a5cefdbd181756f1f22'
  says: the owner is 0x05c24ba5ff8b2995ae581a5cefdbd181756f1f22
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x05c24ba5ff8b2995ae581a5cefdbd181756f1f22'
  is: empty
  says: the owner is an account with no code
  for:
  - justification
- id: ownernonce
  nonce: '0x05c24ba5ff8b2995ae581a5cefdbd181756f1f22'
  is: 17
  says: the owner has sent 17 transactions, so its key is in use
  for:
  - justification
- id: paused
  call: '0x744223b5ca23545020372d69fcd4b73cf404b1ff'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - action
  - what
- id: pausecheck
  bytecode: '0x744223b5ca23545020372d69fcd4b73cf404b1ff'
  has: 5b600080611d026128b4565b
  says: claim starts with the pause check
  for:
  - what
- id: unpause
  bytecode: '0x744223b5ca23545020372d69fcd4b73cf404b1ff'
  has: 5b610f4e612332565b610f56
  says: unpause runs the owner check before it clears the pause flag
  for:
  - what
- id: nftowner
  call: '0x744223b5ca23545020372d69fcd4b73cf404b1ff'
  fn: nftOwner()(address)
  is: '0x80b91f8deb56a2702b5caf5ec05d601dda333a30'
  says: the prize wallet is 0x80b91f8deb56a2702b5caf5ec05d601dda333a30
  for:
  - what
  - whose
- id: approval
  call: '0x08507226c0afb9a908bb4b117c311c2376584d60'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0x80b91f8deb56a2702b5caf5ec05d601dda333a30'
  - '0x744223b5ca23545020372d69fcd4b73cf404b1ff'
  is: true
  says: the prize wallet still lets this contract move its tokens of the prize collection
  for:
  - what
  - whose
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x744223b5ca23545020372d69fcd4b73cf404b1ff'
  is: '1053996572883479936'
  says: the contract holds about 1.05 LINK
  for:
  - whose
- id: withdrawlink
  bytecode: '0x744223b5ca23545020372d69fcd4b73cf404b1ff'
  has: 5b6116c7612332565b60006004600a9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1690508073ffffffffffffffffffffffffffffffffffffffff1663a9059cbb
  says: withdrawLink is owner-only and transfers the LINK to the caller
  for:
  - whose
- id: no1271
  bytecode: '0x744223b5ca23545020372d69fcd4b73cf404b1ff'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: tx
  tx: '0xd1997022679d8fc8b410595103e818763966ef121047697e618d29e5b2e0aab5'
  to: '0x744223b5ca23545020372d69fcd4b73cf404b1ff'
  ok: true
  says: a signed claim to this contract succeeded
  for:
  - evidence-2
  - what
- id: prizelog
  logs: '0x08507226c0afb9a908bb4b117c311c2376584d60'
  topic: '0xc3d58168c5ae7397731d063d5bbf3d657854427343f4c083240f7aacaa2d0f62'
  topics:
  - '0x000000000000000000000000744223b5ca23545020372d69fcd4b73cf404b1ff'
  - '0x00000000000000000000000080b91f8deb56a2702b5caf5ec05d601dda333a30'
  - '0x000000000000000000000000dfd76c55aad1c5c7a2674db44e76da4f78a22282'
  from: 17153261
  to: 17153261
  count: 1
  says: in that block this contract moved one prize token from the prize wallet to the claim's caller
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-744223b5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified prize-claim contract: claims need a code signed by one stored ECDSA signer; only the
    owner (live EOA) can replace it with setSigner. Claims are paused and the owner can unpause. INFORMATIONAL PQ-17
    notice, not LOW; the PQ-15 reading was rejected because the owner can pause or replace the signer at any time.
    Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show claim recovers with ecrecover and compares slot 0x11; setSigner and unpause are owner-only; cited tx is a claim() call whose caller received the prize log"
  claims: "62d2eeae03579e988cce14f12087f51eb95d4d2b06aee22a11b73ae67d06b640"
related: []
---

## What happens

This contract sends a prize from a set wallet to a caller who presents a code signed by one stored ECDSA key. Claims are paused at this block; the owner can unpause them. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x744223b5ca23545020372d69fcd4b73cf404b1ff#code) recovers the claim signature with ECDSA and reverts unless it equals the stored signer, which setSigner replaces.
- [A claim](https://etherscan.io/tx/0xd1997022679d8fc8b410595103e818763966ef121047697e618d29e5b2e0aab5) succeeded on 2023-04-29 and sent a prize from the prize wallet to its caller.

## Reviewer notes

### Mechanism

claim(bytes32,bytes) (selector 0xf0331024) first runs the pause check (0x28b4: reverts while slot 0 byte 0 is set), checks that the code is unclaimed (mapping at slot 0x0e), then calls the signature routine at 0x28fe. It hashes the request, recovers the signer with the ecrecover precompile (staticcall to 0x01 with all gas, at 0x30c0) and reverts unless the result is non-zero and equal to the address in slot 0x11 (0x29b8-0x2a1a). It then marks the code claimed and sends a prize from the list in slot 3 (223 entries) out of the prize wallet (nftOwner, slot 2), which has approved this contract. setSigner(address) (0x13b9) passes the owner check at 0x2332 (caller equals the owner in slot 0, offset 1) and writes slot 0x11. unpause (0x0f46) passes the same owner check and clears the pause flag. withdrawLink (0x16bf, owner only) sends the contract's whole LINK balance, its Chainlink VRF fee money, to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code has neither the 0x1626ba7e nor the 0x20c13b0b magic value.
- Ruled out: a closed path: claims are paused, but the owner is an account with no code that has sent 17 transactions, and unpause is owner-only, so the owner can reopen claims.
- Ruled out: an unset key: slot 0x11 holds 0x025ee10b7b82b32b96b3c62ee052650c72c2b907, an account with no code and no transactions, presumed live.
- Ruled out: a signature another party relies on later (a rated issue): a signed code only lets its caller take a prize while claims are open, and the owner can pause claims or replace the signer at any time without the signer migrating.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL).

### Questions

- Who holds the signing key 0x025ee10b7b82b32b96b3c62ee052650c72c2b907 (the team's own service or another party)? Nothing on chain names it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
