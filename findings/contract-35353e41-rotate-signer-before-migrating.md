---
id: contract-35353e41-rotate-signer-before-migrating
format: 2
title: Payments stop if the order-signing key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Payments stop only if the authorizer's account moves to real code; the owner Safe can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35353e41b68d83a286557fb09975303a9da75179'
  code: bytecode
  code_url: https://etherscan.io/address/0x35353e41b68d83a286557fb09975303a9da75179#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6de3ec88bb4a51d05394055f37cde7562ab391fa'
value:
  usd: 10
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner Safe set a new authorizer with updateAuthorizer before the current key's account moves to
  real code.
evidence_level: bytecode
checks:
- id: pay
  bytecode: '0x35353e41b68d83a286557fb09975303a9da75179'
  has: 5b6102bf8787878787878761085e56
  says: pay jumps to the signature check (0x85e) before the deadline, used-order and payment steps
  for:
  - what
- id: prefix
  bytecode: '0x35353e41b68d83a286557fb09975303a9da75179'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the order hash is wrapped in the Ethereum signed-message prefix
  for:
  - what
- id: recover
  bytecode: '0x35353e41b68d83a286557fb09975303a9da75179'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x35353e41b68d83a286557fb09975303a9da75179'
  has: 5b6001549091506001600160a01b0380831691161461098f57
  says: the recovered address is compared with storage slot 1, the authorizer
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0x35353e41b68d83a286557fb09975303a9da75179'
  has: 5061796d656e743a20496e76616c6964207369676e6174757265
  says: 'a mismatch reverts with ''Payment: Invalid signature'''
  for:
  - evidence-1
- id: noerc1271
  bytecode: '0x35353e41b68d83a286557fb09975303a9da75179'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is not in the code
  for:
  - what
- id: authorizer
  call: '0x35353e41b68d83a286557fb09975303a9da75179'
  fn: authorizer()(address)
  is: '0xa7c90ff3fdf9b13f82db49f1f0a8a8d4226cc3a0'
  says: the stored authorizer key
  for:
  - evidence-2
  - what
- id: authcode
  code: '0xa7c90ff3fdf9b13f82db49f1f0a8a8d4226cc3a0'
  is: empty
  says: the authorizer account has no code at the block
  for:
  - notes
- id: auththen
  storage: '0x35353e41b68d83a286557fb09975303a9da75179'
  slot: 1
  is: '0xa7c90ff3fdf9b13f82db49f1f0a8a8d4226cc3a0'
  at: 23202198
  says: the same authorizer was stored when the cited payment was made
  for:
  - evidence-2
- id: paytx
  tx: '0x8865e329e5e54d072cfec31bc1611979e8137b64bd145de8bdb947e4b2e9422a'
  to: '0x35353e41b68d83a286557fb09975303a9da75179'
  ok: true
  says: a pay call to this contract succeeded
  for:
  - evidence-2
- id: setter
  bytecode: '0x35353e41b68d83a286557fb09975303a9da75179'
  has: 5b600180546001600160a01b038381166001600160a01b031983168117909355
  says: updateAuthorizer writes the new key into storage slot 1
  for:
  - action
  - evidence-3
  - justification
  - what
- id: onlyowner
  call: '0x35353e41b68d83a286557fb09975303a9da75179'
  fn: updateAuthorizer(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: anyone but the owner is refused with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-3
- id: ownerok
  call: '0x35353e41b68d83a286557fb09975303a9da75179'
  data: '0xe0a665780000000000000000000000000000000000000000000000000000000000000001'
  from: '0x6de3ec88bb4a51d05394055f37cde7562ab391fa'
  is: 0x
  says: the owner Safe can call updateAuthorizer at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x35353e41b68d83a286557fb09975303a9da75179'
  fn: owner()(address)
  is: '0x6de3ec88bb4a51d05394055f37cde7562ab391fa'
  says: the owner is this Safe
  for:
  - evidence-3
  - whose
- id: threshold
  call: '0x6de3ec88bb4a51d05394055f37cde7562ab391fa'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs two signatures
  for:
  - evidence-3
- id: owners
  call: '0x6de3ec88bb4a51d05394055f37cde7562ab391fa'
  fn: getOwners()(address[])
  is:
  - '0x76483e64e7c5a1d54ea047b373d25d738218d206'
  - '0xf233272796b9b35e6ccd379413af510264ba331c'
  - '0x09fa3ab8b61a87f97162873aef7a8d5f621ce3b5'
  says: the Safe has three owners
  for:
  - evidence-3
- id: withdraw
  call: '0x35353e41b68d83a286557fb09975303a9da75179'
  fn: withdraw(address,address,uint256)()
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: only the owner can withdraw what the contract holds
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-35353e41, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified payment contract: payments need an ECDSA signature from the stored authorizer, with
    no ERC-1271 path; the owner Safe (2 of 3) can replace it with updateAuthorizer. INFORMATIONAL PQ-17 notice,
    not LOW. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ECDSA recovery compared with slot 1 and no ERC-1271; cited tx is a pay call; owner Safe (2 of 3) can call updateAuthorizer at the block"
  claims: "103b1da0f4d68f6991c7ae88b90131cdc8956da17992311a4206f3a3822c7e2a"
related: []
---

## What happens

This payment contract takes ETH or tokens from a payer only with an order that its stored authorizer key signed, checked with ECDSA. If that key's account moves to real code, every payment fails; an EIP-7702 delegation keeps working. The owner Safe can replace the key.

## Evidence

- The [contract code](https://etherscan.io/address/0x35353e41b68d83a286557fb09975303a9da75179#code) recovers the order signer with ECDSA and reverts with "Invalid signature" unless it is the stored authorizer.
- A [payment](https://etherscan.io/tx/0x8865e329e5e54d072cfec31bc1611979e8137b64bd145de8bdb947e4b2e9422a) passed this check with the same authorizer that is stored at the block.
- updateAuthorizer replaces the key; only the [owner Safe](https://etherscan.io/address/0x6de3ec88bb4a51d05394055f37cde7562ab391fa), two of three owners, can call it.

## Reviewer notes

### Mechanism

pay(uint8,address,uint256,uint256,bytes32,bytes) checks the token and amount, then hashes type, token, amount, deadline, order hash, chain id and the contract's address, wraps the hash in the Ethereum signed-message prefix and recovers it with the ecrecover precompile (staticcall to 0x01 with all remaining gas). The recovered address is compared with storage slot 1 (authorizer()); a mismatch reverts with 'Payment: Invalid signature'. Then the deadline and the used-order flag are checked, and ETH (msg.value) or tokens (transferFrom from the payer) are taken into the contract. withdraw(address,address,uint256) and updateAuthorizer(address) start with the Ownable owner check (slot 0, error OwnableUnauthorizedAccount); updateAuthorizer refuses the zero address and writes slot 1. The owner is a Safe 1.4.1 with three owners and threshold 2. The authorizer 0xa7c9…c3a0 has no code at the block and was the recovered address of the 24 known recoveries.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authorizer with code: the ERC-1271 selectors 0x1626ba7e and 0x20c13b0b are absent from the code, and the only check is the comparison with slot 1.
- Ruled out: a payment without a signature: pay is the only payable entry and calls the signature check before taking funds.
- Ruled out: a closed path: the code has no pause, and the owner Safe can call updateAuthorizer at the block (simulated call succeeds).
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas. The known payment used 90,019 of a 95,419 gas limit, 5,400 above use against about 3,100 more for one recovery; no replay is listed, so this is not executed.
- Ruled out: a signature another party relies on: an order the payer has not submitted only fails, and the payer keeps its funds.
- Ruled out: no one called the contract in the 90 days to the block; the last known recovery is at block 23,504,525.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
