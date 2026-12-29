---
id: contract-ae580d5f-fixed-signer
format: 2
title: Signed floor-price reads stop if the fixed oracle key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, readers of the oracle lose the floor price and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae580d5f870be4a3033a045b67d2b8431f7a0747'
  code: bytecode
  code_url: https://etherscan.io/address/0xae580d5f870be4a3033a045b67d2b8431f7a0747#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5756326dea5b548ba92a483169d88681a521a245'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: "Keep the price key's account free of real code, or move readers to a contract whose key can be replaced."
evidence_level: bytecode
checks:
- id: compare
  bytecode: '0xae580d5f870be4a3033a045b67d2b8431f7a0747'
  has: 5afa158015612137573d6000803e3d6000fd5b5050506020604051035190507f00000000000000000000000032da57e736e05f75aa4fae2e9be60fd90449272673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161495
  says: the precompile call forwards all gas and its result is compared with the constant signer 0x32da…2726
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0xae580d5f870be4a3033a045b67d2b8431f7a0747'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the message hash is wrapped in the Ethereum Signed Message prefix before recovery
  for:
  - evidence-1
  - what
- id: id
  bytecode: '0xae580d5f870be4a3033a045b67d2b8431f7a0747'
  has: 5b60006110567ff35e6905ecdbb1a083cf2e22b40ad7f12875bd1913e370a9c05d8f45cdd8029e61012c61105185612e18565b611f1c565b61108c576040517f6eca2e4b
  says: the price read checks the message against a constant id and a 300-second validity, and reverts with 0x6eca2e4b
    when the check fails
  for:
  - evidence-1
  - what
- id: refused
  call: '0xae580d5f870be4a3033a045b67d2b8431f7a0747'
  data: '0xa007a3f60000000000000000000000000000000000000000000000000000000000000020f35e6905ecdbb1a083cf2e22b40ad7f12875bd1913e370a9c05d8f45cdd8029e0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000006afd0f8700000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000022222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x6eca2e4b'
  says: a current message with the right id whose signature recovers nothing, as under EIP-8151 for real code, is
    refused
  for:
  - what
- id: signercode
  code: '0x32da57e736e05f75aa4fae2e9be60fd904492726'
  is: delegation
  target: '0x096965cceb716c99256a0fe5994873c184a8b1a6'
  says: the signer holds an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - evidence-2
  - what
- id: signernonce
  nonce: '0x32da57e736e05f75aa4fae2e9be60fd904492726'
  is: 17
  says: the signer has sent 17 transactions by the block
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xae580d5f870be4a3033a045b67d2b8431f7a0747'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - evidence-2
- id: notproxy
  storage: '0xae580d5f870be4a3033a045b67d2b8431f7a0747'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: 'the EIP-1967 implementation slot is empty: not a proxy'
  for:
  - action
  - justification
  - what
- id: noupgrade
  selector: '0xae580d5f870be4a3033a045b67d2b8431f7a0747'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - action
  - justification
  - what
- id: "who-sends"
  call: "0xae580d5f870be4a3033a045b67d2b8431f7a0747"
  data: "0xa007a3f6000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x6eca2e4b"
  says: "any account asks for the price and brings the signed message"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-ae580d5f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified contract whose one price function (0xa007a3f6) returns a floor price only from
    a Reservoir-style message signed by a key fixed in the code (0x32da…2726); no function replaces it and it is
    not a proxy. The old claim that deposits and claims need this signature is wrong: only the price function reaches
    the recovery. Re-rated from HIGH to INFORMATIONAL (PQ-17, migration notice): it breaks only if the key''s account
    takes real code; its EIP-7702 delegation still recovers, and the recovery gets all remaining gas. It holds no
    ETH. Action and whose left empty: who holds the key is not established. The refuter agrees; no correction to
    the author''s draft.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds on the node; the unmatched header lines are the card's open questions, which keep it a candidate. The bytecode checks show the signed price is verified against one oracle key constant in the code, with no setter or ERC-1271 path; that key holds an EIP-7702 delegation, which still recovers, so nothing breaks until its account takes real code: a migration notice (INFORMATIONAL, PQ-17)."
  claims: "6c35b3ef2e2b77eeab62b575770687dc925b9ae5bbc59f9aae3ab1374570d6b1"
- who: "skylenet:T-01a2c06e-142a-77b0-b217-b1805477a5da, GLM"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks re-ran clean: the price read compares one all-gas recovery against the code-fixed key, nothing replaces it, and a zeroed recovery reverts, so readers lose it if the key takes code."
  claims: "20dab620583462145c3803cc4d19c0c58da1293e41ec7a6563730eef2599cb2e"
related: []
---

## What happens

The contract returns a floor price only from a message signed by one key fixed in its code, and no function replaces that key. If that key's account takes real code, every message is refused; the EIP-7702 delegation it holds today keeps working. Readers of the oracle cannot make it vouch.

## Evidence

- [Bytecode](https://etherscan.io/address/0xae580d5f870be4a3033a045b67d2b8431f7a0747#code): the price read recovers the signer of the message and compares it with the constant 0x32da…2726.
- At the block the [signer](https://etherscan.io/address/0x32da57e736e05f75aa4fae2e9be60fd904492726) holds an EIP-7702 delegation and has sent 17 transactions; the contract holds no ETH.

## Reviewer notes

### Mechanism

Selector 0xa007a3f6 (unverified bytecode, entry at offset 0x101f) takes a message (id, payload, timestamp, signature). It calls the check at offset 0x1f1c with the constant id 0xf35e6905…029e and a validity of 300 seconds: the id must match and the timestamp be recent. The check hashes the message with typehash keccak("Message(bytes32 id,bytes payload,uint256 timestamp)"), wraps it in the Ethereum Signed Message prefix and calls the ecrecover precompile with all remaining gas (GAS, STATICCALL at 0x2126). The result is compared with the immutable 0x32da57e736e05f75aa4fae2e9be60fd904492726; on a mismatch the function reverts with 0x6eca2e4b. It then decodes (currency, price) from the payload, requires currency zero (WRONG_CURRENCY) and a price above zero (PRICE_IS_ZERO), and returns the price. Under EIP-8151 the precompile returns nothing for a signer with real code; the code then reads the zeroed output slot, the comparison fails and the call reverts, as an eth_call with an unrecoverable signature already shows. Amended text: readers of the oracle need the key's signature and lose the floor price when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old claim that deposit and claim need a signature of the signer: the code has one STATICCALL (offset 0x2126), whose check routine is reached only from selector 0xa007a3f6, a price read; the deposit, withdraw and buy functions recover nothing.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the only STATICCALL in the code is the precompile call.
- Ruled out: a fixed gas amount on the recovery: the call forwards GAS (bytes 5afa), so nothing fails with nobody migrating.
- Ruled out: replacing the key: it is a constant in code that is not a proxy (EIP-1967 slot empty) and has no upgradeTo or upgradeToAndCall selector; the owner 0x5756…a245 can only transfer ownership and set a rescuer.
- Ruled out: the state of the contract: floorPrice() is 0 and lastUpdatedAt() is 1665445811 (October 2022) at the block.
- Readers. Searched, none found: no transaction, call or static call reached this address in blocks 24,000,000 to 26,438,999 (execution traces of the archive), so nothing on chain reads prices here. Every contract's code and storage changes, blocks 14,000,000 to 26,700,000: none holds it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
- 2026-12-28: census reading: readers searched in the execution traces, none found (#6058 to #6061).
