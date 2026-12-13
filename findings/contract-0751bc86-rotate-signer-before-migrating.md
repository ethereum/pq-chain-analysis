---
id: contract-0751bc86-rotate-signer-before-migrating
format: 2
title: Auction admins must rotate their signing keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signing admin's account moves to real code; registry admins can add a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0751bc866a6828872d5d3feb45539261def02c73'
  code: bytecode
  code_url: https://etherscan.io/address/0x0751bc866a6828872d5d3feb45539261def02c73#code
  copies: 2
  family: 0d15b38d7aef39ee5f1cbbe85088ab16
  upgradeable: 'no'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new admin key in the admin registry and remove the old one before moving a signing admin's account
  to real code.
evidence_level: bytecode
checks:
- id: sig-check
  bytecode: '0x0751bc866a6828872d5d3feb45539261def02c73'
  has: 6002546040805183356020808301919091528401358183015290830135606080830191909152830135608082015282916001600160a01b0316906313796e5f906105079060a00160408051601f198184030181529082905280516020918201207f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the sale terms are hashed under the signed-message prefix and the result is passed to isAdmin__ (0x13796e5f)
    on the contract in slot 2
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x0751bc866a6828872d5d3feb45539261def02c73'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signer is recovered by a static call to the precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: not-correct
  bytecode: '0x0751bc866a6828872d5d3feb45539261def02c73'
  has: 546865207369676e6174757265206973206e6f7420636f7272656374
  says: the code carries the revert reason 'The signature is not correct'
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x0751bc866a6828872d5d3feb45539261def02c73'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: registry-slot
  storage: '0x0751bc866a6828872d5d3feb45539261def02c73'
  slot: 2
  is: '0xdab6efdf8de07a7d7e34d9917c3288ad9bd656cf'
  says: storage slot 2 holds the admin registry
  for:
  - evidence-1
  - justification
  - what
- id: admin-is
  call: '0xdab6efdf8de07a7d7e34d9917c3288ad9bd656cf'
  fn: isAdmin__(address)(bool)
  args:
  - '0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df'
  is: true
  says: the key recovered in past sales is an admin at the block
  for:
  - evidence-2
- id: admin-eoa
  code: '0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df'
  is: empty
  says: that admin's account has no code at the block
  for:
  - evidence-2
- id: add-admin
  call: '0xdab6efdf8de07a7d7e34d9917c3288ad9bd656cf'
  data: '0x5878d9af000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df'
  is: 0x
  says: an admin can add another admin (addAdmin__)
  for:
  - action
  - justification
- id: add-admin-guard
  call: '0xdab6efdf8de07a7d7e34d9917c3288ad9bd656cf'
  data: '0x5878d9af000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: This operation only for admin
  says: a non-admin cannot add an admin
  for:
  - action
- id: del-admin
  call: '0xdab6efdf8de07a7d7e34d9917c3288ad9bd656cf'
  data: '0x6ec40bd2000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df'
  is: 0x
  says: an admin can remove another admin (delAdmin__)
  for:
  - action
  - justification
- id: tx
  tx: '0x13ddb3a44377405f1d7641c048fd760fc885d503684d9e31a3ffca5b677b403c'
  to: '0x0751bc866a6828872d5d3feb45539261def02c73'
  ok: true
  says: a signed sale listing to this contract succeeded
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0751bc866a6828872d5d3feb45539261def02c73'
  is: 800000000000000
  says: the contract holds 0.0008 ETH
  for:
  - whose
- id: tax
  call: '0x0751bc866a6828872d5d3feb45539261def02c73'
  fn: amountOfTax__()(uint256)
  from: '0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df'
  is: 800000000000000
  says: the stored tax collected for the operator equals the whole balance
  for:
  - whose
- id: withdraw
  call: '0x0751bc866a6828872d5d3feb45539261def02c73'
  data: '0x6ddd70590000000000000000000000000a6f715296af4f0bdd8718d0fdcd3e93f13ca8df0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df'
  is: 0x
  says: an admin withdraws the tax by a direct call, with no signature
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0751bc86, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): the auction lists a sale only
    with terms signed by a key the registry in slot 2 reports as admin (isAdmin__); admins add and remove admins
    there by direct calls, so a signing admin can rotate first. Holds 0.0008 ETH, the operator''s tax. Refuter agreed;
    no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: listings need terms signed by a key the slot-2 registry reports as admin, recovered by ECDSA with no ERC-1271 path, and a live admin can add and remove admins by direct calls. A PQ-17 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "f2b32afd0f03b89237add5be09a5ab5634f770b199483e4a12c9228e3c686eef"
related: []
---

## What happens

This auction contract lists an item for sale only with terms signed by an admin of a separate admin registry, checked with ECDSA. If that admin's account moves to real code, its signatures stop counting and the sales it signs are refused; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x0751bc866a6828872d5d3feb45539261def02c73#code) recovers the signer of the sale terms and asks the admin registry if it is an admin, else it reverts.
- A [sale listed this way](https://etherscan.io/tx/0x13ddb3a44377405f1d7641c048fd760fc885d503684d9e31a3ffca5b677b403c) succeeded; the admin key 0x0a6f…a8df has no code and is a registry admin.

## Reviewer notes

### Mechanism

The two sale functions (selectors 0x7e413d87 and 0xe0199efc) hash four words of the sale terms, wrap the hash with the Ethereum signed-message prefix and recover the signer through the precompile at address 1, forwarding all gas (GAS STATICCALL at 0x1156). The recovered address goes to the contract in storage slot 2 (0xdab6...56cf), whose isAdmin__(address) reads a flag per address; if it returns false the call reverts with 'The signature is not correct'. In the registry, addAdmin__ and delAdmin__ are open to any admin (others revert with 'This operation only for admin'); an admin cannot delete itself, so a sole admin adds a new key and the new key removes the old one. The recovered admin of past sales, 0x0a6f...a8df, is an account without code, nonce 127, and an admin at the block. The contract holds 0.0008 ETH, equal to its stored tax (amountOfTax__), which an admin withdraws by a direct call with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with real code: neither 0x1626ba7e nor 0x20c13b0b is in the code; the recovered address goes straight to isAdmin__.
- Ruled out: a fixed gas amount: the recovery call forwards all remaining gas (GAS STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: a signature another party already holds and relies on: the admin signature only authorises listing a sale; bids and payouts (buying__, finalization__) need no signature.
- Ruled out: the withdrawal of collected tax: withdrawal__ checks the caller against the registry, not a signature, so it is not affected.
- Ruled out: the dossier counts one more address with the same code; it is not named there and was not read.
- Ruled out: use: the dossier's leads show no calls in the 90 days to the block and recoveries last seen at block 19,814,090; not verified here, and dormancy does not close the path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
