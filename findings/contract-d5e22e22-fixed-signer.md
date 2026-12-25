---
id: contract-d5e22e22-fixed-signer
format: 2
title: 'Vault claimants lose payouts if its voucher signer''s account takes code'
status: candidate
severity: CRITICAL
justification: 'Claimants submit the signer''s voucher; it cannot vouch there, and replacing it needs a token contract''s signature.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd5e22e225f58c85be0cfbac718f0b04be887f995'
  code: bytecode
  code_url: https://etherscan.io/address/0xd5e22e225f58c85be0cfbac718f0b04be887f995#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 15377
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Pay out the held USDC with signed claims before the signer's account takes real code; the signer cannot
  be replaced.
evidence_level: bytecode
checks:
- id: signer
  storage: '0xd5e22e225f58c85be0cfbac718f0b04be887f995'
  slot: '0x1'
  is: '0x2362a7e92037b91636e4b6383b9c3fead6da9a96'
  says: the signer the vault trusts (storage slot 1) is 0x2362a7e9…9a96
  for:
  - evidence-1
  - justification
  - what
- id: signer-eoa
  code: '0x2362a7e92037b91636e4b6383b9c3fead6da9a96'
  is: empty
  says: that signer is a plain account with no code at the block
  for:
  - what
- id: verify
  bytecode: '0xd5e22e225f58c85be0cfbac718f0b04be887f995'
  has: 5b600180546040805160008082526020820180845289905260ff861692820192909252606081018790526080810186905290926001600160a01b03909216919060a0016020604051602081039080840390855afa158015612742573d6000803e3d6000fd5b505050602060405103516001600160a01b031614
  says: the voucher check recovers with the precompile and compares with slot 1; it never asks the signer's code
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xd5e22e225f58c85be0cfbac718f0b04be887f995'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd5e22e225f58c85be0cfbac718f0b04be887f995'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: claim
  bytecode: '0xd5e22e225f58c85be0cfbac718f0b04be887f995'
  has: 6110a3818686866126de565b15156001146110b157600080fd5b60008681526005602052604090819020805460ff19166001179055517fa9059cbb000000000000000000000000000000000000000000000000000000008152336004820152602481018890526001600160a01b0383169063a9059cbb90604401602060405180830381600087803b15801561112b57600080fd5b505af1
  says: the token claim checks the voucher with that check, marks it used, then transfers tokens to the caller
  for:
  - action
  - what
- id: rotate
  bytecode: '0xd5e22e225f58c85be0cfbac718f0b04be887f995'
  has: 5b426105558b61012c612bfb565b11801561056c57508961056a61012c42612c13565b105b61057557600080fd5b600460008154811061059757634e487b7160e01b600052603260045260246000fd5b600091825260209182902001546040516bffffffffffffffffffffffff1960608f901b1692810192909252603482018c90526001600160a01b03169060019060540160408051601f198184030181528282528051602091820120600084529083018083525260ff8b1690820152606081018c9052608081018b905260a0016020604051602081039080840390855afa158015610637573d6000803e3d6000fd5b505050602060405103516001600160a01b03161461065457600080fd5b600460018154811061067657634e487b7160e01b600052603260045260246000fd5b600091825260209182902001546040516bffffffffffffffffffffffff1960608f901b1692810192909252603482018c90526001600160a01b03169060019060540160408051601f198184030181528282528051602091820120600084529083018083525260ff881690820152606081018990526080810188905260a0016020604051602081039080840390855afa158015610716573d6000803e3d6000fd5b505050602060405103516001600160a01b03161461073357600080fd5b600460028154811061075557634e487b7160e01b600052603260045260246000fd5b600091825260209182902001546040516bffffffffffffffffffffffff1960608f901b1692810192909252603482018c90526001600160a01b03169060019060540160408051601f198184030181528282528051602091820120600084529083018083525260ff851690820152606081018690526080810185905260a0016020604051602081039080840390855afa1580156107f5573d6000803e3d6000fd5b505050602060405103516001600160a01b03161461081257600080fd5b5050600180547fffffffffffffffffffffffff0000000000000000000000000000000000000000166001600160a01b039a909a1699909917909855
  says: the only function that writes the signer recovers three signatures and requires them to equal authorities
    0, 1 and 2 before it writes slot 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setauth
  bytecode: '0xd5e22e225f58c85be0cfbac718f0b04be887f995'
  has: 5b60005b60045481101561162e57336001600160a01b0316600482815481106115ad57634e487b7160e01b600052603260045260246000fd5b6000918252602090912001546001600160a01b0316141561161c5781600482815481106115ea57634e487b7160e01b600052603260045260246000fd5b9060005260206000200160006101000a8154816001600160a01b0302191690836001600160a01b031602179055505050565b8061162681612c2a565b915050611578565b50600080fd
  says: an authority entry changes only when the caller is that entry
  for:
  - what
- id: auth-count
  storage: '0xd5e22e225f58c85be0cfbac718f0b04be887f995'
  slot: '0x4'
  is: '0x3'
  says: the authority list holds three entries
  for:
  - what
- id: auth0
  storage: '0xd5e22e225f58c85be0cfbac718f0b04be887f995'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd19b'
  is: '0x058f2ccc1c27d09402e453c53287a2c9a2a67636'
  says: authority 0 is a plain account
  for:
  - notes
- id: auth1
  storage: '0xd5e22e225f58c85be0cfbac718f0b04be887f995'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd19c'
  is: '0xd919fd88d44f6500cd33b534d27e367a950ef5a3'
  says: authority 1 is the LOOT token contract
  for:
  - action
  - evidence-2
  - justification
  - what
- id: auth2
  storage: '0xd5e22e225f58c85be0cfbac718f0b04be887f995'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd19d'
  is: '0x1a75280fe687a3063ed7da98a275c337c53d3da9'
  says: authority 2 is a plain account
  for:
  - notes
- id: loot-code
  code: '0xd919fd88d44f6500cd33b534d27e367a950ef5a3'
  is: contract
  bytes: 4255
  says: authority 1 runs contract code, so no key signs for it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: loot-no-call
  bytecode: '0xd919fd88d44f6500cd33b534d27e367a950ef5a3'
  has: c913d649
  absent: true
  says: the LOOT code never names the vault's authority-replacing selector, so it cannot call it
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d5e22e22, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified vault (bytecode): trusts one stored signer; the three-authority rotation cannot succeed
    because authority 1 is the LOOT token contract (no CALL in its code), so no live key can replace the signer:
    filed as fixed-signer INFORMATIONAL PQ-17 instead of rotate-signer-before-migrating; dormant since block 16.03M
    (not stated on the card, no re-runnable check; the header shows 0 calls in 90 days); whose unestablished; candidate.
    Refuter agreed; outstanding signed vouchers cannot be read on chain, so PQ-15 is not excluded by a check.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all checks ok: slot-1 signer ecrecover, no 1271 selectors, rotate needs 3 authorities, authority 1 is LOOT (4,255 bytes, no c913d649)"
  claims: "ed930a3fac014afb93c2dcc2e4cb41fb9fc1cf1b8f92d81a532a3d08187937e4"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block. The operator's key is fixed, or its setter recovers the same keys it replaces, and the payout is sent by users: the entry point takes any caller or pays the caller (the added open-call or pay-caller check). Under the amended text that is the third-party case: the users who lose send the transaction, and the operator's key accounts run no code there to vouch. It stays a migration notice at INFORMATIONAL, since nothing breaks unless a key holder takes real code."
  claims: "b54857d63266aa161b138f6827a77f8d7e65b157fea5c101ebcf69d94e301d79"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "db8d79cbed56bc3964709ff39448c7b91819d24b44b83ae4ca2aa79012c7f87c"
related: []
---

## What happens

This vault pays the caller tokens against a voucher signed by the one signer in storage. If that account takes real code, it recovers nothing in the claimant's transaction (EIP-7702 still works); replacing the signer needs three authorities' signatures, one a token contract that cannot sign.

## Evidence

- [Bytecode](https://etherscan.io/address/0xd5e22e225f58c85be0cfbac718f0b04be887f995#code): vouchers are recovered with ECDSA and compared with the stored signer; the signer's code is never asked.
- [Authority 1](https://etherscan.io/address/0xd919fd88d44f6500cd33b534d27e367a950ef5a3) is the LOOT token; replacing the signer needs a signature from each of three authorities.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. A shared check (0x26de) loads slot 1, recovers with ecrecover and compares; the token, ETH and NFT claims and a signed router swap all call it, and no ERC-1271 selector is present. Slot 1 holds 0x2362..., a plain account that is also the owner (slot 0). The only write to slot 1 is the function with selector 0x02f78b3f (0x0548-0x084d): it needs recovered signatures equal to authorities 0, 1 and 2 (slot 4 array). Authority 1 is the LOOT token (4,255 bytes, no CALL/CREATE/SELFDESTRUCT opcode, no 0xc913d649). An authority entry changes only when that entry calls 0xc913d649 (0x1575-0x1633). So the replacement cannot pass while that entry stands. The owner also needs three authority signatures to change the owner or the pause flag. The row's note named replace functions; they exist but cannot succeed. The vault is live (slot 8 = 1). Dossier: no calls in 90 days; last recoveries in Nov 2022 (block 16,032,724). Amended text: the claim pays the caller (claim), so the claimant sends; the signer's code never runs there to vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code, and the shared check only recovers.
- Ruled out: a direct owner path for the held USDC: the owner's functions set the router, write bookkeeping maps, selfdestruct (ETH only) and need three authority signatures for owner and pause changes; no owner function transfers tokens.
- Ruled out: a rated finding (PQ-15): nothing shows a party that holds a voucher and acted on it; the dossier shows no call in 90 days.
- Ruled out: copies: none (the family has one address).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151: users submit, and the keys cannot vouch there.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
