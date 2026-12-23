---
id: contract-06440916-rotate-signer-before-migrating
format: 2
title: Bitcoin price feed stops counting feed keys whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A feed key that moves to real code stops counting; keys are swapped with drop and lift, which need
  an approved caller.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x064409168198a7e9108036d072ef59f923dedc9a'
  code: bytecode
  code_url: https://etherscan.io/address/0x064409168198a7e9108036d072ef59f923dedc9a#code
  copies: 2
  family: 91d8af45f6e4e5611075e5472b885513
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: wat
  call: '0x064409168198a7e9108036d072ef59f923dedc9a'
  fn: wat()(bytes32)
  is: '0x4254435553440000000000000000000000000000000000000000000000000000'
  says: the contract's feed is named BTCUSD
  for:
  - what
- id: bar
  call: '0x064409168198a7e9108036d072ef59f923dedc9a'
  fn: bar()(uint256)
  is: 3
  says: a price update needs 3 signatures at the block
  for:
  - evidence-2
  - what
- id: bartest
  bytecode: '0x064409168198a7e9108036d072ef59f923dedc9a'
  has: 5b6002548a8a9050141515610b4e
  says: poke reverts unless the number of signatures equals the stored count
  for:
  - what
- id: barmsg
  bytecode: '0x064409168198a7e9108036d072ef59f923dedc9a'
  has: 4e6f7420656e6f756768207369676e6564206d65737361676573
  says: the revert text for a wrong signature count is present
  for:
  - what
- id: ec
  bytecode: '0x064409168198a7e9108036d072ef59f923dedc9a'
  has: 6020604051602081039080840390855afa
  says: the recovery is a call to the ecrecover precompile, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: orclchk
  bytecode: '0x064409168198a7e9108036d072ef59f923dedc9a'
  has: 50600360008273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff1615
  says: the recovered address is looked up in a stored list of approved feeds (mapping at slot 3)
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x064409168198a7e9108036d072ef59f923dedc9a'
  has: 5369676e617475726520627920696e76616c6964206f7261636c65
  says: poke reverts with 'Signature by invalid oracle' when the recovered address is not on the list
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x064409168198a7e9108036d072ef59f923dedc9a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 path for signers with real code
  for:
  - what
- id: feed1
  call: '0x064409168198a7e9108036d072ef59f923dedc9a'
  fn: orcl(address)(uint256)
  args:
  - '0x005B903dAdfD96229CBa5EB0e5Aa75C578e8F968'
  is: 1
  says: feed key 0x005B903dAdfD96229CBa5EB0e5Aa75C578e8F968 is approved at the block
  for:
  - what
- id: plain1
  code: '0x005b903dadfd96229cba5eb0e5aa75c578e8f968'
  is: empty
  says: feed key 0x005B903dAdfD96229CBa5EB0e5Aa75C578e8F968 is a plain account with no code at the block
  for:
  - notes
- id: feed2
  call: '0x064409168198a7e9108036d072ef59f923dedc9a'
  fn: orcl(address)(uint256)
  args:
  - '0xce93de6B854E75987961533BC1FabCBA7d02BE5a'
  is: 1
  says: feed key 0xce93de6B854E75987961533BC1FabCBA7d02BE5a is approved at the block
  for:
  - what
- id: plain2
  code: '0xce93de6b854e75987961533bc1fabcba7d02be5a'
  is: empty
  says: feed key 0xce93de6B854E75987961533BC1FabCBA7d02BE5a is a plain account with no code at the block
  for:
  - notes
- id: feed3
  call: '0x064409168198a7e9108036d072ef59f923dedc9a'
  fn: orcl(address)(uint256)
  args:
  - '0x25310bC78B9347F97DC664b46E5D4602a6De5f2C'
  is: 1
  says: feed key 0x25310bC78B9347F97DC664b46E5D4602a6De5f2C is approved at the block
  for:
  - what
- id: plain3
  code: '0x25310bc78b9347f97dc664b46e5d4602a6de5f2c'
  is: empty
  says: feed key 0x25310bC78B9347F97DC664b46E5D4602a6De5f2C is a plain account with no code at the block
  for:
  - notes
- id: droplift
  selector: '0x064409168198a7e9108036d072ef59f923dedc9a'
  fn: drop(address)
  says: the contract has a drop function that removes a feed key
  for:
  - notes
- id: liftarr
  selector: '0x064409168198a7e9108036d072ef59f923dedc9a'
  fn: lift(address[])
  says: the contract has a lift function that adds feed keys
  for:
  - notes
- id: dropbody
  bytecode: '0x064409168198a7e9108036d072ef59f923dedc9a'
  has: 5b60016000803373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020016000205414151561102157600080fd5b6000600360008373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060006101000a81548160ff02191690831515021790555050
  says: drop reverts unless the caller is approved in the wards list (slot 0), then clears the feed's entry in the
    list at slot 3
  for:
  - justification
- id: liftbody
  bytecode: '0x064409168198a7e9108036d072ef59f923dedc9a'
  has: 565b60016000803373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168152602001908152602001600020541415156110c957600080fd5b60008090505b8282905081101561123857600073ffffffffffffffffffffffffffffffffffffffff16838383818110151561110057fe5b9050602002013573ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16141515156111a9576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040180806020018281038252600b8152602001807f4e6f206f7261636c65203000000000000000000000000000000000000000000081525060200191505060405180910390fd5b60016003600085858581811015156111bd57fe5b9050602002013573ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060006101000a81548160ff02191690831515021790555080806001019150506110cf56
  says: lift(address[]) reverts unless the caller is approved in the wards list (slot 0), then sets each feed's
    entry in the list at slot 3
  for:
  - justification
- id: lift1body
  bytecode: '0x064409168198a7e9108036d072ef59f923dedc9a'
  has: 5b60016000803373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168152602001908152602001600020541415156107c857600080fd5b600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415151561086d576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040180806020018281038252600b8152602001
  says: lift(address) reverts unless the caller is approved in the wards list (slot 0)
  for:
  - notes
- id: lift1sel
  selector: '0x064409168198a7e9108036d072ef59f923dedc9a'
  fn: lift(address)
  says: the contract also has a single-address lift
  for:
  - notes
- id: age
  call: '0x064409168198a7e9108036d072ef59f923dedc9a'
  fn: age()(uint256)
  is: 1606344410
  says: the stored time of the last price update is 1606344410, 25 November 2020 22:46:50 UTC
  for:
  - evidence-2
  - what
- id: agewrite
  bytecode: '0x064409168198a7e9108036d072ef59f923dedc9a'
  has: 5042600160106101000a81548163ffffffff021916908363ffffffff1602179055
  says: poke stores the block timestamp as that time (the last step of an update)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bitcoin price feed stops counting feed keys whose accounts take real code. This contract is a BTC/USD
    price feed. A price update needs 3 signatures from approved feed keys, each checked with ECDSA. A feed key whose
    account takes real code stops counting; an EIP-7702 delegation keeps working. The last price update was on 25
    November 2020. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter unsure, objections kept as
    the reader''s notes, none a failing part: action: no approved caller (wards) was found; the card should not
    promise a remedy until one is shown live; the single call in the last 90 days (block 26132709) is unexplained.
    Reader (overnight rule): action emptied (the refuter found it not backed).'
related: []
---

## What happens

This contract is a BTC/USD price feed. A price update needs 3 signatures from approved feed keys, each checked with ECDSA. A feed key whose account takes real code stops counting; an EIP-7702 delegation keeps working. The last price update was on 25 November 2020.

## Evidence

- [Contract bytecode](https://etherscan.io/address/0x064409168198a7e9108036d072ef59f923dedc9a#code): poke recovers each signer with ECDSA and accepts it only if it is on the approved feed list.
- [Contract page](https://etherscan.io/address/0x064409168198a7e9108036d072ef59f923dedc9a#readContract): 3 signatures are needed, and the stored update time is 25 November 2020 22:46:50 UTC.

## Reviewer notes

### Mechanism

The code is unverified; this is a reading of its bytecode. poke(uint256[],uint256[],uint8[],bytes32[],bytes32[]) (0x89bbb8b2) requires the number of signatures to equal the stored count (slot 2, 3 at the block). For each signature it recovers an address with the ecrecover precompile (one staticcall, all gas forwarded) and requires that the mapping at slot 3 holds a non-zero entry for it ('Signature by invalid oracle'); it also checks prices are in ascending order, messages are newer than the stored time and one signature per feed. There is no ERC-1271 path. The feed list is changed by lift (address and address[] forms) and drop (address), each of which reverts unless the caller has a non-zero entry in the wards mapping at slot 0. Under EIP-8151 an account with real code recovers nothing, so its entry never matches; a swap with drop and lift before the move keeps the count reachable.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the bytecode has no isValidSignature selector (no1271); the one recovery is a plain ecrecover.
- Ruled out: Fixed gas (PQ-14): the recovery staticcall is preceded by the GAS opcode, so it forwards all gas (ec); nothing fixes 3,000.
- Ruled out: A signature rechecked later (PQ-15): signatures are used in the update that carries them and not stored; not applicable.
- Ruled out: The three feed keys read as approved (feed1-3) are plain accounts (plain1-3). Whether more keys are approved cannot be read here, so whether one key moving stops updates (3 are needed) is not shown.
- Ruled out: Wards: lift and drop need a caller with a non-zero wards entry. The three feed keys have none at the block; who has one is not read (questions).
- Ruled out: The dossier lists 2 addresses running this code; the other is not examined here and gets its own row.
- Ruled out: The one call to this address in the 90 days to the block (block 26,132,709) left the stored update time unchanged, so it was not a successful poke; its function is not read.

### Questions

- Which addresses are approved in the wards mapping at the block (rely/deny history from this address's logs)? Without one, nobody can swap a feed key and this is a fixed-signer case.
- How many feed keys are approved at the block? Three are read (feed1-3); more would mean one key moving to real code does not stop updates (bar is 3).
- Who holds the three feed keys, and who reads this feed (no dependent contract is listed)? The action cannot name a team without it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
