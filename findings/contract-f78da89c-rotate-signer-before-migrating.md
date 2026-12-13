---
id: contract-f78da89c-rotate-signer-before-migrating
format: 2
title: ETH claims stop if the claim signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can set a new signer key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf78da89c1fd7785742e2ea9a4495527db7b99d5b'
  code: bytecode
  code_url: https://etherscan.io/address/0xf78da89c1fd7785742e2ea9a4495527db7b99d5b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x28da9df25b7c201ecae01110643f66e41f0be4a3'
value:
  usd: 2807
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the claim signer with setSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: selclaim
  selector: '0xf78da89c1fd7785742e2ea9a4495527db7b99d5b'
  fn: claim(uint256,uint256,bytes)
  says: the contract has a claim(uint256,uint256,bytes) function
  for:
  - what
- id: selset
  selector: '0xf78da89c1fd7785742e2ea9a4495527db7b99d5b'
  fn: setSigner(address)
  says: the contract has a setSigner(address) function
  for:
  - action
  - evidence-3
- id: claimcmp
  bytecode: '0xf78da89c1fd7785742e2ea9a4495527db7b99d5b'
  has: '0x610876565b9050609860009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff166102bc82846108a6565b73ffffffffffffffffffffffffffffffffffffffff161461031257'
  says: claim recovers the signer of the hashed message and requires it to equal the address in storage slot 0x98,
    else it reverts
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xf78da89c1fd7785742e2ea9a4495527db7b99d5b'
  has: '0x600186848484604051600081526020016040526040516108e494939291906111b9565b6020604051602081039080840390855afa'
  says: the recovery is a STATICCALL to precompile address 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0xf78da89c1fd7785742e2ea9a4495527db7b99d5b'
  has: '0x19457468657265756d205369676e6564204d6573736167653a0a3332'
  says: the hash is wrapped as an Ethereum signed message before recovery
  for:
  - evidence-1
  - what
- id: transfer
  bytecode: '0xf78da89c1fd7785742e2ea9a4495527db7b99d5b'
  has: '0x3373ffffffffffffffffffffffffffffffffffffffff166108fc859081150290604051600060405180830381858888f1'
  says: claim sends the amount in ETH to the caller with a 2,300-gas transfer
  for:
  - what
- id: setter
  bytecode: '0xf78da89c1fd7785742e2ea9a4495527db7b99d5b'
  has: '0x5b61045d61091b565b73ffffffffffffffffffffffffffffffffffffffff1661047b61059d565b73ffffffffffffffffffffffffffffffffffffffff16146104d1576040517f08c379a00000000000000000000000000000000000000000000000000000000081526004016104c89061125e565b60405180910390fd5b80609860006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055505056'
  says: setSigner reverts unless the caller is the owner, then writes the new signer into storage slot 0x98
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer
  storage: '0xf78da89c1fd7785742e2ea9a4495527db7b99d5b'
  slot: '0x98'
  is: '0x00000000000000000000000067be92fd88cfc719ffbfe890c8e9d558eb4d7ba0'
  says: the stored signer key is 0x67be92fd88cfc719ffbfe890c8e9d558eb4d7ba0
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x67be92fd88cfc719ffbfe890c8e9d558eb4d7ba0'
  is: empty
  says: the signer's account has no code at the block, so its signatures still recover
  for:
  - evidence-1
- id: owner
  call: '0xf78da89c1fd7785742e2ea9a4495527db7b99d5b'
  fn: owner()(address)
  is: '0x28da9df25b7c201ecae01110643f66e41f0be4a3'
  says: the owner who can call setSigner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ownercode
  code: '0x28da9df25b7c201ecae01110643f66e41f0be4a3'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ownernonce
  nonce: '0x28da9df25b7c201ecae01110643f66e41f0be4a3'
  is: 25
  says: the owner has sent 25 transactions
  for:
  - action
  - evidence-3
- id: claimtx
  tx: '0xc3a61090a3816aec3e5942b68d3b7c530816e2aee701c5de4a152d0794275c93'
  to: '0xf78da89c1fd7785742e2ea9a4495527db7b99d5b'
  ok: true
  says: a claim transaction to this contract succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f78da89c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified claim contract: claim pays ETH only against an ECDSA signature from the signer
    in slot 0x98 (covering caller, amount and nonce), no ERC-1271 path; the owner, a live account, can replace it
    with setSigner and so void outstanding claims: migration notice, INFORMATIONAL (PQ-17), down from the study''s
    LOW. Holds 1.556 ETH. Bytecode evidence, a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim compares the precompile recovery with slot 0x98 (claimcmp); setSigner is owner-only and writes slot 0x98; owner has no code, nonce 25; tx 0xc3a610 calls claim (0x5eddd157) and succeeded."
  claims: "a9ebd13744d8c9a1545d9b7f2c728d6786761f47030848150392aec78c2dc99a"
related: []
---

## What happens

This contract pays ETH to a caller who presents a claim signed by one signer key kept in storage, checked with ECDSA. If that signer's account takes real code, every claim fails until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0xf78da89c1fd7785742e2ea9a4495527db7b99d5b#code) recovers the claim's signer with ECDSA and compares it with the one stored signer key.
- A [real claim](https://etherscan.io/tx/0xc3a61090a3816aec3e5942b68d3b7c530816e2aee701c5de4a152d0794275c93) succeeded on this contract.
- setSigner, open only to the [owner](https://etherscan.io/address/0x28da9df25b7c201ecae01110643f66e41f0be4a3), replaces that key; the owner is an account without code that has sent 25 transactions.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. claim(uint256 amount, uint256 nonce, bytes sig) hashes the caller, amount and nonce, wraps the hash as an Ethereum signed message, recovers the signer through the ecrecover precompile with all remaining gas (STATICCALL to address 1 with GAS), and requires it to equal the address in storage slot 0x98. It then requires the amount to be below the contract's balance and above zero, and the nonce to equal the caller's counter (mapping at slot 0x97, read by selector 0xf51704fb); it sends the amount to the caller with a 2,300-gas transfer, increments the counter and emits an event. setSigner(address) checks that the caller is the owner (slot 0x65, read by owner()) and writes slot 0x98. At the block the signer is 0x67be92fd88cfc719ffbfe890c8e9d558eb4d7ba0, an account without code that has never sent a transaction; the owner is 0x28da9df25b7c201ecae01110643f66e41f0be4a3, an account without code with nonce 25. The bytecode has one CALL, the transfer in claim; no owner withdrawal of ETH was found. sendEth() is payable and does nothing else. Under EIP-8151 the recovery returns nothing once the signer's account has real code, the comparison fails and claims revert until the owner calls setSigner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or code-size branch for a signer with code: the bytecode has a single STATICCALL, to the ecrecover precompile, and no other external call except the claim transfer.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards GAS, all remaining gas.
- Ruled out: an unset key: slot 0x98 holds 0x67be92fd88cfc719ffbfe890c8e9d558eb4d7ba0, which has no code at the block.
- Ruled out: a rated re-checked signature: no check shows that a claimant delivered anything against a claim signature it cannot undo, and the owner can already void every outstanding claim signature with setSigner without anyone migrating, so migrating adds nothing for the operator.
- Ruled out: an unreachable owner: owner() is an account without code with nonce 25.
- Ruled out: other copies: the dossier lists none.

### Questions

- Whose ETH does this contract hold: amounts already owed to claimants, or the operator's own float for future claims? Nothing on chain that I can read shows it, so value.whose is left empty.
- Does anyone still rely on these claims? The dossier's leads show 15 recoveries, all of the stored signer, between blocks 13,804,060 and 14,730,849, and no call in the 90 days to the block; the stretch from block 24,700,000 to the start of that window is not covered.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
