---
id: contract-bce3e653-rotate-signer-before-migrating
format: 2
title: ETH claims stop if the signer key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can set a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbce3e6531bdfd78865e48aed6ccf8d4e30ca82c7'
  code: bytecode
  code_url: https://etherscan.io/address/0xbce3e6531bdfd78865e48aed6ccf8d4e30ca82c7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 577
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer key with setSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xbce3e6531bdfd78865e48aed6ccf8d4e30ca82c7'
  has: 6000600160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16600184846000015185602001518660400151604051600081526020016040526040516103359493929190610a19565b6020604051602081039080840390855afa158015610357573d6000803e3d6000fd5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff1614905092915050565b
  says: the code calls precompile 0x01 with all remaining gas and compares the recovered address with the signer
    kept in slot 1
  for:
  - evidence-1
  - justification
  - what
- id: claim-hash
  bytecode: '0xbce3e6531bdfd78865e48aed6ccf8d4e30ca82c7'
  has: 5b60006103b88486853360405160200161039c949392919061099f565b60405160208183030381529060405280519060200120836102cb56
  says: the claim hashes its arguments with the caller's address and passes the hash to the signature check
  for:
  - what
- id: verr
  bytecode: '0xbce3e6531bdfd78865e48aed6ccf8d4e30ca82c7'
  has: 5369676e20766572696669636174696f6e206572726f72
  says: the claim reverts with 'Sign verification error' when the signature does not match
  for:
  - evidence-1
- id: pay
  bytecode: '0xbce3e6531bdfd78865e48aed6ccf8d4e30ca82c7'
  has: 5b60003373ffffffffffffffffffffffffffffffffffffffff16866040516104cc906109e9565b60006040518083038185875af1
  says: after the checks, the claim sends the amount to the caller
  for:
  - what
- id: setter
  bytecode: '0xbce3e6531bdfd78865e48aed6ccf8d4e30ca82c7'
  has: 60008054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16146101d8576040517f08c379a00000000000000000000000000000000000000000000000000000000081526004016101cf90610a5e565b60405180910390fd5b80600160006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff16021790555050565b
  says: setSigner requires the caller to be the owner in slot 0 and writes the new signer into slot 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-setsigner
  selector: '0xbce3e6531bdfd78865e48aed6ccf8d4e30ca82c7'
  fn: setSigner(address)
  says: the contract exposes setSigner(address)
  for:
  - action
  - evidence-2
- id: owner-err
  bytecode: '0xbce3e6531bdfd78865e48aed6ccf8d4e30ca82c7'
  has: 596f75206d757374206265206f776e657220746f20736574207369676e6572
  says: setSigner reverts 'You must be owner to set signer' for any other caller
  for:
  - evidence-2
- id: owner
  storage: '0xbce3e6531bdfd78865e48aed6ccf8d4e30ca82c7'
  slot: '0x0'
  is: '0x000000000000000000000000f128c81a3ec8d8d1563cd526af4dd0f8c843710e'
  says: the owner is 0xf128…710e
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xf128c81a3ec8d8d1563cd526af4dd0f8c843710e'
  is: empty
  says: the owner account has no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xf128c81a3ec8d8d1563cd526af4dd0f8c843710e'
  is: 160
  says: the owner key has sent 160 transactions, so it is live
  for:
  - action
  - justification
- id: signer
  storage: '0xbce3e6531bdfd78865e48aed6ccf8d4e30ca82c7'
  slot: '0x1'
  is: '0x000000000000000000000000de887814d9768b3d96ee897edb2a359412dd1964'
  says: the signer key is 0xde88…1964
  for:
  - what
- id: signer-eoa
  code: '0xde887814d9768b3d96ee897edb2a359412dd1964'
  is: empty
  says: the signer account has no code today
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbce3e6531bdfd78865e48aed6ccf8d4e30ca82c7'
  is: 319854000000000000
  says: the contract holds 0.319854 ETH
  for:
  - what
- id: claim-tx
  tx: '0x3bec26843730ded635e449bb13c85e43f6ab8836c452b549c21b511fe6abb026'
  to: '0xbce3e6531bdfd78865e48aed6ccf8d4e30ca82c7'
  ok: true
  says: a signed claim to this contract succeeded at block 13,236,659
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bce3e653, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ETH vault (read from the bytecode): it pays claims whose ECDSA recovery equals one
    stored signer, an EOA, and the live owner can replace that key with setSigner first; no ERC-1271 path, no direct
    payout. A migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL. The refuter agreed. A candidate:
    unverified code.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks pass: claim 0xc580f2c6 recovers via 0x01 against slot 1 signer and pays caller; owner EOA (nonce 160) can setSigner; only 4 selectors, no other payout."
  claims: "aa6953b93814cfbedb81ba5bfd6d330909954ba3cf5d4fb4b937c67bbe2d330c"
related: []
---

## What happens

This contract holds 0.3199 ETH and pays ETH to a caller only on a claim signed with ECDSA by one stored signer key, which an EOA holds today. If that account moves to real code, claims fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0xbce3e6531bdfd78865e48aed6ccf8d4e30ca82c7#code) recovers the claim's signer with ECDSA and compares it with the stored signer key.
- Its [owner](https://etherscan.io/address/0xf128c81a3ec8d8d1563cd526af4dd0f8c843710e), an account with no code, can replace that key with setSigner.
- A [claim](https://etherscan.io/tx/0x3bec26843730ded635e449bb13c85e43f6ab8836c452b549c21b511fe6abb026) signed this way succeeded in 2021.

## Reviewer notes

### Mechanism

Unverified code, judged from bytecode. Selector 0xc580f2c6 (amount, id string, deadline, v, r, s) hashes the packed amount, id, deadline and msg.sender, then the internal verify (also public as 0xbcec5131) calls precompile 0x01 with all gas and compares the result with slot 1 (the signer). It reverts 'Sign verification error' on mismatch, 'Transaction has expired' when block.timestamp > deadline, and 'already been completed' when the id is used (slot 2 mapping); then it sends the amount to msg.sender with a call forwarding all gas and marks the id. setSigner (0x6c19e783) requires msg.sender == slot 0 (the owner, 'You must be owner to set signer') and writes slot 1. depositEther (0x98ea5fca) and the empty-calldata fallback take ETH and emit an event. No function changes the owner and no other function sends ETH out.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the only static call is to precompile 0x01, and its result is compared with the stored signer directly.
- Ruled out: a direct path for the same act: no function pays ETH out without the signer's signature, so the notice is not a lost shortcut.
- Ruled out: a signature held and relied on later: each claim is checked and paid in the same call, and its deadline in the sampled claim was hours after it was sent.
- Ruled out: the owner migrating: setSigner checks the caller, not a signature, so the owner keeps that power with real code.
- Ruled out: unused code: slot 0 and slot 1 are set, the address holds 0.3199 ETH (the same at block 14,000,000) and its claims succeeded in 2021; no copies are listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
