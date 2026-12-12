---
id: pre111k-d1432dd5-sender-gas-limits
format: 2
title: Sale purchases with tight gas limits fail once the signature check costs more
status: candidate
severity: LOW
justification: 'The purchase fails only on its sender''s gas limit: the recovery''s higher price no longer fits
  it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1432dd5ec5dba6861bd4c6a56212f54abcbc0b9'
  name: Pre111K
  code: verified
  code_url: https://etherscan.io/address/0xd1432dd5ec5dba6861bd4c6a56212f54abcbc0b9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x72d0c5623a05033f9ee4495d408bc6c05df8367d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Tell buyers to re-estimate the reserveRelic gas limit before sending, under the recovery's new price.
evidence_level: executed
checks:
- id: recover
  source: '0xd1432dd5ec5dba6861bd4c6a56212f54abcbc0b9'
  file: src/Pre111K.sol
  line: 50
  has: ECDSA.recoverCalldata(digest, signature) != quoteSigner
  says: the purchase's signature is recovered and compared with the stored quote signer
  for:
  - evidence-1
  - what
- id: stored-signer
  call: '0xd1432dd5ec5dba6861bd4c6a56212f54abcbc0b9'
  fn: quoteSigner()(address)
  is: '0x43c829cbb3648cc5eb8ebaa15fb7cfab21ecc2ea'
  says: the stored quote signer is the account the purchases' signatures recover
  for:
  - what
- id: sale-open
  call: '0xd1432dd5ec5dba6861bd4c6a56212f54abcbc0b9'
  fn: totalReserved()(uint256)
  is: 10
  says: ten relics were reserved
  for:
  - what
- id: cap
  source: '0xd1432dd5ec5dba6861bd4c6a56212f54abcbc0b9'
  file: src/Pre111K.sol
  line: 8
  has: MAX_RELICS = 17
  says: the sale allows seventeen relics
  for:
  - what
- id: purchase
  tx: '0xb9f83c1095562e54bd857c32818009f2184e59d6c7c57759f8e5c6875ec52763'
  to: '0xd1432dd5ec5dba6861bd4c6a56212f54abcbc0b9'
  ok: true
  says: the buyer's purchase succeeded at block 26,360,051
  for:
  - action
  - evidence-2
  - what
  - whose
- id: replay-today
  replay: '0xb9f83c1095562e54bd857c32818009f2184e59d6c7c57759f8e5c6875ec52763'
  run: today
  ok: true
  says: 'the replay reproduces the real receipt: the purchase used 59,686 gas'
  for:
  - evidence-2
  - justification
  - what
- id: replay-8151
  replay: '0xb9f83c1095562e54bd857c32818009f2184e59d6c7c57759f8e5c6875ec52763'
  run: eip8151
  ok: false
  says: under EIP-8151 the replay runs out of gas at the sender's 60,506 gas limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: replay-delegated
  replay: '0xb9f83c1095562e54bd857c32818009f2184e59d6c7c57759f8e5c6875ec52763'
  run: eip8151_signer_delegated
  ok: false
  says: with a 7702 delegation at the signer, which still recovers, the replay still runs out of gas
  for:
  - notes
- id: replay-signer-code
  replay: '0xb9f83c1095562e54bd857c32818009f2184e59d6c7c57759f8e5c6875ec52763'
  run: eip8151_signer_code
  ok: false
  says: 'when the signer''s account is given real code the replay reverts early: the stored-signer fault, a separate
    row'
  for:
  - notes
- id: signer-code
  code: '0x43c829cbb3648cc5eb8ebaa15fb7cfab21ecc2ea'
  is: empty
  says: the signer's account holds no code
  for:
  - notes
- id: signer-nonce
  nonce: '0x43c829cbb3648cc5eb8ebaa15fb7cfab21ecc2ea'
  is: 0
  says: the signer's account has never sent a transaction
  for:
  - notes
- id: no-1271a
  selector: '0xd1432dd5ec5dba6861bd4c6a56212f54abcbc0b9'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271b
  selector: '0xd1432dd5ec5dba6861bd4c6a56212f54abcbc0b9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no final ERC-1271 isValidSignature selector
  for:
  - notes
- id: forward-gas
  source: '0xd1432dd5ec5dba6861bd4c6a56212f54abcbc0b9'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover builtin, which forwards all remaining gas to the precompile
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d1432dd5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Pre111K, a relic sale (verified): reserveRelic recovers the buyer''s payment signature against a
    stored quote signer and takes the price. The row''s claim holds: real purchase 0xb9f83c10 (block 26,360,051)
    succeeded using 59,686 of its sender''s 60,506 gas (820 spare), and the published replay of it runs out of gas
    under EIP-8151 at that same limit (also with a 7702 delegation at the signer, which still recovers - the failure
    is the price, not the signer''s code). PQ-18, LOW: whoever sends the purchase fixes it by re-estimating the
    gas limit; the code fixes no gas amount anywhere (Solidity''s ecrecover builtin forwards all remaining gas).
    The sale was open at the block (ten of seventeen relics reserved); buyers set their own limits, so the action
    tells the team to have buyers re-estimate. The card stays a candidate: no eip8151_more_gas run is published
    for this transaction, so ''a raised limit is enough'' rests on the all-gas forwarding in the bytecode, not on
    a measured run. The signer-code failure mode is this address''s separate rotate-signer-before-migrating row,
    named in ruled_out and not folded in. Refuter agreed with no objections; reader re-read the receipt (59,686/60,506)
    and the replay record.'
- who: "reader-80"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: the sale's reserveRelic recovers the buyer's payment signature against the stored quoteSigner (source line 50 re-read; quoteSigner() returns 0x43c829cb...), the sale was open at the block (totalReserved 10 of MAX_RELICS 17), and the cited purchase is real and succeeded using 59,686 of its sender's 60,506 gas (receipt re-read in this thread and by the refuter), leaving 820 gas against a cold recovery that costs 3,100 more under EIP-8151, so the sender's limit is what fails; the same replay also fails out of gas with a 7702 delegation at the signer, which rules out the signer's code as the cause, and no gas amount is fixed anywhere on the path (OpenZeppelin's ecrecover builtin, ECDSA.sol line 190). LOW and liveness fit: whoever sends the purchase fixes it by re-estimating, and a failed purchase reverts whole with the payment returned. whose=users is right (the buyer's own act fails; the price is msg.value). The one open question (no published eip8151_more_gas run, so 'a raised limit is enough' rests on the all-gas forwarding) is stated in the card and keeps it a candidate, which is honest. The four replay checks are marked not re-run here because the published replays table has no run for this transaction; the study's dossier record lists the runs and the refuter read them, and a skip never rejects a claim. No other card covers this address's sender-gas-limit issue."
  claims: "b77fde0057cbdb2f89e403a2698599a957a3d6cfaa035f4a8a11384285c948ca"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all node checks re-read as stated; the out-of-gas claim follows from the receipt's 820 spare gas against the recovery's cold 3,100 price, and the skips are runs the published record lacks"
  claims: "b77fde0057cbdb2f89e403a2698599a957a3d6cfaa035f4a8a11384285c948ca"
related: []
---

## What happens

A buyer reserves a relic by paying this sale contract against a signature from its stored quote signer. The sale was open: ten of the seventeen relics were reserved. A real purchase passed with 820 gas left of its sender's limit; under EIP-8151 the replay of it runs out of gas.

## Evidence

- [reserveRelic](https://etherscan.io/address/0xd1432dd5ec5dba6861bd4c6a56212f54abcbc0b9#code) recovers the quote signature and compares it with the stored signer.
- [The purchase](https://etherscan.io/tx/0xb9f83c1095562e54bd857c32818009f2184e59d6c7c57759f8e5c6875ec52763) passed with 820 gas to spare; under EIP-8151 its replay runs out of gas.

## Reviewer notes

### Mechanism

reserveRelic (src/Pre111K.sol, lines 42-54) hashes an EIP-712 digest binding the buyer (msg.sender), a per-buyer nonce, a 10-minute deadline and the price (msg.value), recovers the signature with OpenZeppelin's ECDSA.recoverCalldata, and requires the recovered address to equal the stored quoteSigner (line 50); a matching signature books the relic. The recovery is Solidity's ecrecover builtin (ECDSA.sol, line 190), which forwards all remaining gas to the precompile and sets no gas amount of its own. Transaction 0xb9f8...52763 (block 26,360,051) is a real purchase: 2.23 ETH from a fresh wallet with a 60,506 gas limit, 59,686 used. The study's replay reproduces that receipt today; under EIP-8151 the recovery costs 200 gas more warm or 3,100 cold, and the same run consumes the whole limit and fails out of gas; with a 7702 delegation at the signer, which still recovers, it fails the same way, so the failure is the price, not the signer's code. An out-of-gas purchase reverts whole: the payment returns and the gas is spent. No replay of this transaction with a raised limit is published, so that a raised limit is enough rests on the recovery forwarding all its gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: the call is Solidity's ecrecover builtin (ECDSA.sol, line 190), which sets no gas amount of its own.
- Ruled out: The failure is not the signer's code: the signer's account holds no code and has sent nothing, and with a 7702 delegation at it, which still recovers, the replay still fails out of gas.
- Ruled out: A second way to ask the signer: none - the code has no ERC-1271 isValidSignature selector, and the only use of the recovered address is the comparison at line 50.
- Ruled out: The replayed transaction being another contract's step: it is a single direct call of reserveRelic to this contract, and its receipt logs this contract's own reservation event.
- Ruled out: The stored-signer fault beside this one: with real code at the signer the same replay reverts early (37,558 gas) instead - that is the key-replacement row filed for this address, not the sender's gas limit.

### Questions

- No replay of this purchase with a raised gas limit is published, so that a raised limit is enough rests on the recovery forwarding all its gas, not on a measured run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
