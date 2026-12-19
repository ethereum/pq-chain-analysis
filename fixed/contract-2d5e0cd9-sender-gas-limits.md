---
id: contract-2d5e0cd9-sender-gas-limits
format: 2
title: Relayed requests sent with a tight gas limit fail under EIP-8151
status: candidate
severity: LOW
justification: 'The limit left 646 gas spare, less than the 3,100 a cold recovery adds under EIP-8151: the sender''s
  limit fails it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf'
  code: bytecode
  code_url: https://etherscan.io/address/0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf#code
  proxy_of: '0x1b7a410ecc527a4ab97693efd7850fcf088db989'
  copies: 2
  family: 38c4c1e36ef916f431924a4777ee7e98
  upgradeable: 'yes'
  admin: '0xb9e239591e59d4bcf9b1736c84bbe180f3c1d2c9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 369
impact: liveness
action: Have the senders of relayed requests re-estimate their gas limits under EIP-8151; 646 spare gas does not
  cover the recovery's 3,100.
evidence_level: executed
checks:
- id: px-code
  code: '0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf'
  is: contract
  bytes: 163
  says: this address is a 163-byte proxy contract at the block
  for:
  - notes
- id: impl-slot
  storage: '0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x1b7a410ecc527a4ab97693efd7850fcf088db989'
  says: the proxy's implementation slot holds 0x1b7a…b989
  for:
  - notes
- id: impl-code
  code: '0x1b7a410ecc527a4ab97693efd7850fcf088db989'
  is: contract
  bytes: 6791
  says: the code behind the proxy is 6,791 bytes
  for:
  - notes
- id: ec-gas
  bytecode: '0x1b7a410ecc527a4ab97693efd7850fcf088db989'
  has: 60019060a0016020604051602081039080840390855afa
  says: 'the recovery STATICCALL to 0x01 takes GAS: no fixed amount is set'
  for:
  - evidence-2
  - justification
  - what
- id: cmp-signer
  bytecode: '0x1b7a410ecc527a4ab97693efd7850fcf088db989'
  has: 6001549091506001600160a01b03808316911614
  says: the recovered address is compared with slot 1, the stored signer
  for:
  - evidence-2
  - what
- id: call-gas
  bytecode: '0x1b7a410ecc527a4ab97693efd7850fcf088db989'
  has: 91602083604481808b5af1
  says: the call that forwards the request takes GAS too
  for:
  - what
- id: signer
  call: '0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf'
  fn: signer()(address)
  is: '0x0fb129a6fe01f37bdacb752cfaa4f13662608139'
  says: the signer the contract stores is 0x0fb1…8139
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x0fb129a6fe01f37bdacb752cfaa4f13662608139'
  is: empty
  says: the stored signer has no code at the block
  for:
  - evidence-3
- id: sender-code
  code: '0xa339870745598b61ee30e6df7ac38a6fb0c44426'
  is: empty
  says: the sender is a plain account that sets its own gas limit
  for:
  - action
- id: paused
  call: '0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf'
  is: '0'
  says: this address holds no ETH at the block
  for:
  - notes
- id: tx
  tx: '0xe9e76acc161a6d028158d7d55646ae49993585fecbefe252c89b2451d2b6a879'
  to: '0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf'
  ok: true
  says: limit 98,206, used 91,572; least that passes 97,560 by eth_call bisect
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-today
  replay: '0xe9e76acc161a6d028158d7d55646ae49993585fecbefe252c89b2451d2b6a879'
  run: today
  ok: true
  says: replayed today it reproduces its receipt
  for:
  - evidence-1
  - what
- id: r-8151
  replay: '0xe9e76acc161a6d028158d7d55646ae49993585fecbefe252c89b2451d2b6a879'
  run: eip8151
  ok: false
  says: under EIP-8151 the same transaction fails
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-signer-code
  replay: '0xe9e76acc161a6d028158d7d55646ae49993585fecbefe252c89b2451d2b6a879'
  run: eip8151_signer_code
  ok: false
  says: with code at the signer it fails earlier, at 68,638 gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2d5e0cd9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Proxy 0x2d5e0cd9 to unverified implementation 0x1b7a...b989, read from bytecode. A relay transaction
    to the proxy succeeds today inside its 98,206 gas limit and runs out of gas under EIP-8151 (replay from the
    dossier), so the sender''s own limit is what breaks, not a gas amount fixed in the code: the recovery is made
    with GAS and compared with a stored signer. PQ-18, LOW, candidate because the dossier has no eip8151_more_gas
    run, so ''more gas carries it'' is unproven; the 646-gas margin is the author''s eth_call bisect at block 26,343,963,
    not a card check. Refuter re-ran every claim and agreed, including the bisect (97,560 least passing, 97,559
    reverting).'
- who: "reader-62"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Proxy to an unverified implementation read from bytecode: a real relay tx succeeds inside its 98,206 limit today and runs out of gas under EIP-8151 in the study's replay, while the code forwards all gas and compares the recovery with a stored signer. LOW PQ-18, candidate; the 646-gas margin is an eth_call bisect, not a check, and the card says so."
  claims: "f927c935c38e22116ad24000955850d257fedd148c99cc02b401ee43845d8eeb"
related: []
---

## What happens

This contract forwards a signed request to a target: it recovers the signer with ecrecover given all gas and requires it to equal the signer it stores. One relay's limit left 646 gas spare, less than the 3,100 a cold recovery adds under EIP-8151, and that transaction fails.

## Evidence

- [A relay](https://etherscan.io/tx/0xe9e76acc161a6d028158d7d55646ae49993585fecbefe252c89b2451d2b6a879) to this contract: 91,572 used of 98,206 gas, 97,560 needed; replayed under EIP-8151 it fails.
- [The code](https://etherscan.io/address/0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf#code) recovers the signer with ecrecover given all gas and requires it to equal the signer it stores.
- [The signer's account](https://etherscan.io/address/0x0fb129a6fe01f37bdacb752cfaa4f13662608139) holds no code, so EIP-8151 still recovers it; only the price changes.

## Reviewer notes

### Mechanism

At block 26,438,999 this address is a 163-byte ERC-1967 proxy; its implementation slot holds 0x1b7a410ecc527a4ab97693efd7850fcf088db989 (6,791 bytes, unverified), the ERC-1967 admin slot is empty and owner() is 0xb9e239591e59d4bcf9b1736c84bbe180f3c1d2c9. The function with selector 0x2a0b3013 (entry 0x0183, body 0x0471) checks the deadline (custom error 0x0819bdcd), builds an EIP-191 digest over an abi.encode of chainid, this address, msg.sender, target, value, fee, data and deadline (KECCAK256 at 2,623 and 2,677), requires usedSignatures[digest] false (mapping slot 2, error 0x900bb2c9), sets it, recovers with ECDSA.tryRecover (STATICCALL to 0x01 with GAS at 5,655), requires the result to equal slot 1 (SLOAD 0x01 at 2,751, EQ, else InvalidSignature 0x8baa579f), then CALLs the target with the request's 68-byte payload and all gas (GAS CALL at 5,187). Transaction 0xe9e76acc…a879 (block 26,343,964) from 0xA339…4426 (no code, nonce 14) calls this address with 0x2a0b3013 and value 2.1e15 wei: limit 98,206, used 91,572. Bisected by eth_call at block 26,343,963 from the same sender with the same calldata and value: the least limit that passes today is 97,560, so the limit had 646 spare. Dossier replays: today ok (reproduces the receipt), eip8151 fails (97,174 of 98,206), eip8151_signer_code fails at 68,638 (the InvalidSignature path), eip8151_signer_delegated fails like eip8151. No eip8151_more_gas run is recorded.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in the code: the recovery and the forward both take GAS (ec-gas, call-gas), so the sender's limit decides.
- Ruled out: the signer's account taking real code: 0x0fb1…8139 has no code (signer-code), and with code at it the replay fails earlier, at 68,638 gas, in this contract's own check.
- Ruled out: another step of the same transaction checking the same signer: the transaction calls this address alone (tx); with code at the signer the failure comes here, before the forward.
- Ruled out: the caller: the digest names msg.sender (KECCAK256 at 2,623 and 2,677), so a request is bound to its account; read in bytecode, not shown by a call.
- Ruled out: the other address running this code: the study counts two; this card's facts, state and use are this proxy's own.
- Ruled out: a signer migration notice: the separate row of this address under rotate-signer-before-migrating covers it; not repeated here.
- Ruled out: a stop in the contract: not paused (paused), holds no ETH (eth-bal); what fails is the relay's liveness.

### Questions

- Does the same transaction pass under EIP-8151 with a higher gas limit? The dossier holds no eip8151_more_gas run of 0xe9e7…a879; that more gas carries it rests on the code fixing no gas amount and forwarding all gas, not on a measured run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
