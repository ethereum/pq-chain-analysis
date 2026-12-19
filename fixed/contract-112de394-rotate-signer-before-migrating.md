---
id: contract-112de394-rotate-signer-before-migrating
format: 2
title: Signed ETH claims stop if the signer key moves to real code unrotated
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x112de3941c80d6ccfa4f026774306e189745d086'
  code: bytecode
  code_url: https://etherscan.io/address/0x112de3941c80d6ccfa4f026774306e189745d086#code
  copies: 2
  family: 6f74ec960565ba29bf80dba9b1c44695
  upgradeable: 'no'
  admin: '0x760dd8d8e43b99e8027e21a49f1b1111a8d6e297'
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: sel-claim
  selector: '0x112de3941c80d6ccfa4f026774306e189745d086'
  fn: claim(bytes32,uint8,bytes32,bytes32)
  says: the code dispatches claim(bytes32,uint8,bytes32,bytes32)
  for:
  - what
- id: sel-setsigner
  selector: '0x112de3941c80d6ccfa4f026774306e189745d086'
  fn: setSigner(address)
  says: the code dispatches setSigner(address)
  for:
  - evidence-2
- id: used
  bytecode: '0x112de3941c80d6ccfa4f026774306e189745d086'
  has: 5b5f8481526002602052604090205460ff161561022d57604051630c8d9eab60e31b815260040160405180910390fd
  says: claim reverts when the claim id is already marked used
  for:
  - what
- id: recover
  bytecode: '0x112de3941c80d6ccfa4f026774306e189745d086'
  has: 5f546001600160a01b03166001610243866103ac565b604080515f8152602081018083529290925260ff871690820152606081018590526080810184905260a0016020604051602081039080840390855afa15801561028e573d5f5f3e3d5ffd5b505050602060405103516001600160a01b0316146102bf57604051635cd5d23360e01b815260040160405180910390fd
  says: claim recovers the signature over digest(id) at precompile 1 with all gas, and reverts unless it equals
    the signer in slot 0
  for:
  - evidence-1
  - justification
  - what
- id: pay
  bytecode: '0x112de3941c80d6ccfa4f026774306e189745d086'
  has: 5b6001544710156102e2576040516370d4654f60e11b815260040160405180910390fd
  says: claim requires the balance to cover the payout in slot 1
  for:
  - what
- id: send
  bytecode: '0x112de3941c80d6ccfa4f026774306e189745d086'
  has: 6001546040515f9133918381818185875af1
  says: claim sends the payout in slot 1 to the caller with all gas
  for:
  - what
- id: rotate
  bytecode: '0x112de3941c80d6ccfa4f026774306e189745d086'
  has: 5b336001600160a01b037f000000000000000000000000760dd8d8e43b99e8027e21a49f1b1111a8d6e297161461048b576040516330cd747160e01b815260040160405180910390fd5b6001600160a01b0381166104b25760405163e5c48ac560e01b815260040160405180910390fd5b5f80546001600160a01b0319166001600160a01b039290921691909117905556
  says: setSigner reverts unless the caller is the fixed owner 0x760dd8d8…, rejects the zero address and writes
    the new signer to slot 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setpayout
  bytecode: '0x112de3941c80d6ccfa4f026774306e189745d086'
  has: 5b336001600160a01b037f000000000000000000000000760dd8d8e43b99e8027e21a49f1b1111a8d6e297161461043d576040516330cd747160e01b815260040160405180910390fd5b600155
  says: setPayout reverts unless the caller is the owner and writes the payout to slot 1
  for:
  - what
- id: withdraw
  bytecode: '0x112de3941c80d6ccfa4f026774306e189745d086'
  has: 5b336001600160a01b037f000000000000000000000000760dd8d8e43b99e8027e21a49f1b1111a8d6e297161461051c576040516330cd747160e01b815260040160405180910390fd5b5f826001600160a01b0316826040515f6040518083038185875af1
  says: withdraw lets only the owner send any amount of the contract's ETH to any address
  for:
  - whose
- id: signer
  storage: '0x112de3941c80d6ccfa4f026774306e189745d086'
  slot: '0x0'
  is: '0x0000000000000000000000005077a93f83d54237ee94594517589a5b505776e3'
  says: the stored signer is 0x5077a93f…
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0x5077a93f83d54237ee94594517589a5b505776e3'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: owner
  call: '0x112de3941c80d6ccfa4f026774306e189745d086'
  fn: owner()(address)
  is: '0x760dD8d8E43b99E8027e21A49F1B1111a8d6e297'
  says: the owner is 0x760dd8d8…
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner-eoa
  code: '0x760dd8d8e43b99e8027e21a49f1b1111a8d6e297'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: owner-live
  nonce: '0x760dd8d8e43b99e8027e21a49f1b1111a8d6e297'
  is: 31
  says: the owner has sent 31 transactions, so its key is live
  for:
  - action
  - justification
- id: payout
  call: '0x112de3941c80d6ccfa4f026774306e189745d086'
  fn: payout()(uint256)
  is: '200000000000000'
  says: each claim pays 0.0002 ETH
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x112de3941c80d6ccfa4f026774306e189745d086'
  is: '10000000000000000'
  says: the contract holds 0.01 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-112de394, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified claim contract: pays a fixed 0.0002 ETH per claim signed by one stored signer key;
    the owner (fixed in code, live EOA) can replace it with setSigner. PQ-17 migration notice, INFORMATIONAL from
    LOW; bytecode evidence, stays candidate. XATU traces show no call in the 90 days to the block, as the card says.
    Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode claim compares ecrecover with the stored signer and pays the stored amount; setSigner gated by the code-fixed owner, an EOA with 31 txs"
  claims: "4c29a5ecc1535513a6322091f0dca146ff60908d0ec587470231f7714a492a45"
related: []
---

## What happens

It pays a fixed amount of ETH, set by its owner, to whoever submits a claim signed by one stored signer key. It holds 0.01 ETH and pays 0.0002 ETH per claim. If the signer's account takes real code, every claim is refused until the owner replaces the signer. An EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x112de3941c80d6ccfa4f026774306e189745d086#code) recovers each claim's signature with ecrecover and reverts unless it matches the stored signer.
- In the same [code](https://etherscan.io/address/0x112de3941c80d6ccfa4f026774306e189745d086#code), setSigner lets only the fixed owner write a new non-zero signer.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. claim(bytes32 id, uint8 v, bytes32 r, bytes32 s) reverts if used[id] is set, computes digest(id) = keccak256(chainid, this address, id), calls the ecrecover precompile (address 1) forwarding all gas, and reverts BadSignature unless the result equals the address in storage slot 0 (signer()). It then requires the balance to cover payout (slot 1), marks id used, emits an event and sends payout to the caller. setSigner(address) is owner-only (owner is an immutable in the code, 0x760dd8d8e43b99e8027e21a49f1b1111a8d6e297, an account without code with 31 transactions) and rejects the zero address before writing slot 0. setPayout and withdraw(address,uint256) are owner-only too. The signer at the block, 0x5077a93f83d54237ee94594517589a5b505776e3, has no code and has sent no transaction.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the only STATICCALL in the code is the one to the precompile, and the recovered address is compared with slot 0 directly.
- Ruled out: a fixed gas amount: the precompile call passes GAS, all remaining gas.
- Ruled out: a rated voucher finding: the owner can already void every outstanding claim without the signer migrating, by setSigner or by withdrawing the balance, so a claim holder relies on nothing the signer's migration takes away.
- Ruled out: a direct path for the signer: the signer key has no function of its own; the owner's withdraw is a different key's act.
- Ruled out: an implementation used only by proxies: the address holds its own state (signer, payout, balance) and no proxy points here in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
