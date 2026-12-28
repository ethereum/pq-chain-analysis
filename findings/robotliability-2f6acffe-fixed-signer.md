---
id: robotliability-2f6acffe-fixed-signer
format: 2
title: 'Robonomics liability: promisor must sign the result before taking real code'
status: candidate
severity: CRITICAL
justification: "The promisee's deposited token locks if the promisor takes real code; the keys and code cannot be changed."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f6acffe4b3e743869b1b0b9b0fa7dbf925e6a7c'
  name: RobotLiability
  project: robonomics
  code: bytecode
  code_url: https://etherscan.io/address/0x2f6acffe4b3e743869b1b0b9b0fa7dbf925e6a7c#code
  proxy_of: '0xa63596d263e7dfd012a635e4e13dd7dc0096a1f8'
  upgradeable: 'no'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: no-vouch
action: Sign the result and have a registered lighthouse finalize before the promisor account takes real code.
evidence_level: bytecode
checks:
- id: libslot
  storage: '0x2f6acffe4b3e743869b1b0b9b0fa7dbf925e6a7c'
  slot: '0xe'
  is: '0x000000000000000000000000a63596d263e7dfd012a635e4e13dd7dc0096a1f8'
  says: slot 0xe holds the library the liability delegates to
  for:
  - evidence-1
  - proxy_of
- id: fallback
  source: '0x2f6acffe4b3e743869b1b0b9b0fa7dbf925e6a7c'
  file: RobotLiability.sol
  lines:
  - 346
  - 348
  has: require(lib.delegatecall(msg.data));
  says: the fallback delegatecalls the library on every call
  for:
  - evidence-1
  - proxy_of
- id: lib-sel
  selector: '0xa63596d263e7dfd012a635e4e13dd7dc0096a1f8'
  fn: finalize(bytes,bytes,bool)
  says: the library's dispatcher has finalize
  for:
  - evidence-1
- id: lib-code
  code: '0xa63596d263e7dfd012a635e4e13dd7dc0096a1f8'
  is: contract
  bytes: 4876
  says: the library has 4,876 bytes of unverified code
  for:
  - evidence-1
  - evidence-2
- id: promisor
  call: '0x2f6acffe4b3e743869b1b0b9b0fa7dbf925e6a7c'
  fn: promisor()(address)
  is: '0x690388204c79283e8f62f59c204cda7fc83d5b03'
  says: the stored promisor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: promisee
  call: '0x2f6acffe4b3e743869b1b0b9b0fa7dbf925e6a7c'
  fn: promisee()(address)
  is: '0x008eb1c16451648e5ba1dabbf1aaf5d0b89d7e4c'
  says: the stored promisee
  for:
  - notes
- id: validator
  call: '0x2f6acffe4b3e743869b1b0b9b0fa7dbf925e6a7c'
  fn: validator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no validator is set
  for:
  - action
  - evidence-3
  - what
- id: isfinal
  call: '0x2f6acffe4b3e743869b1b0b9b0fa7dbf925e6a7c'
  fn: isFinalized()(bool)
  is: 'false'
  says: the liability is not finalized
  for:
  - justification
  - what
- id: factory
  call: '0x2f6acffe4b3e743869b1b0b9b0fa7dbf925e6a7c'
  fn: factory()(address)
  is: '0x44cfbcb1ca0d3df0925dda3354e955d38d78ad6b'
  says: the factory that created the liability
  for:
  - notes
- id: token
  call: '0x2f6acffe4b3e743869b1b0b9b0fa7dbf925e6a7c'
  fn: token()(address)
  is: '0x3cbaf1d511adf5098511b5c5b39e1f1b506c1afe'
  says: the token the liability pays
  for:
  - notes
- id: cost
  call: '0x2f6acffe4b3e743869b1b0b9b0fa7dbf925e6a7c'
  fn: cost()(uint256)
  is: '1'
  says: the cost is 1 base unit
  for:
  - what
- id: bal
  call: '0x3cbaf1d511adf5098511b5c5b39e1f1b506c1afe'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2f6acffe4b3e743869b1b0b9b0fa7dbf925e6a7c'
  is: '1'
  says: the liability holds 1 base unit of the token
  for:
  - what
- id: tokname
  call: '0x3cbaf1d511adf5098511b5c5b39e1f1b506c1afe'
  fn: name()(string)
  is: Robonomics Alpha
  says: the token is Robonomics Alpha
  for:
  - what
- id: toksym
  call: '0x3cbaf1d511adf5098511b5c5b39e1f1b506c1afe'
  fn: symbol()(string)
  is: XRT
  says: the token symbol is XRT
  for:
  - what
- id: tokdec
  call: '0x3cbaf1d511adf5098511b5c5b39e1f1b506c1afe'
  fn: decimals()(uint8)
  is: '9'
  says: the token has 9 decimals
  for:
  - what
- id: lh-promisor
  call: '0x44cfbcb1ca0d3df0925dda3354e955d38d78ad6b'
  fn: isLighthouse(address)(bool)
  args:
  - '0x690388204c79283e8f62f59c204cda7fc83d5b03'
  is: 'false'
  says: the promisor is not a registered lighthouse
  for:
  - action
  - evidence-3
  - what
- id: promisor-code
  code: '0x690388204c79283e8f62f59c204cda7fc83d5b03'
  is: empty
  says: the promisor has no code at the block
  for:
  - justification
  - what
- id: promisee-code
  code: '0x008eb1c16451648e5ba1dabbf1aaf5d0b89d7e4c'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the promisee has an EIP-7702 delegation
  for:
  - what
- id: team
  source: '0x44cfbcb1ca0d3df0925dda3354e955d38d78ad6b'
  file: LiabilityFactory.sol
  line: 714
  has: lighthouse.0.robonomics.eth
  says: the source names Robonomics
  for:
  - project
- id: deposit
  source: '0x44cfbcb1ca0d3df0925dda3354e955d38d78ad6b'
  file: LiabilityFactory.sol
  lines:
  - 831
  - 833
  has: require(token.transferFrom(liability.promisee(),
  says: the promisee deposited the cost
  for:
  - evidence-3
  - what
- id: newliab
  source: '0x44cfbcb1ca0d3df0925dda3354e955d38d78ad6b'
  file: LiabilityFactory.sol
  line: 814
  has: liability = new RobotLiability(robotLiabilityLib);
  says: the factory creates a new liability for each ask and bid
  for:
  - notes
- id: ask-call
  source: '0x44cfbcb1ca0d3df0925dda3354e955d38d78ad6b'
  file: LiabilityFactory.sol
  line: 818
  has: bytes4(0x82fbaa25)
  says: the factory calls ask on the new liability
  for:
  - notes
- id: bid-call
  source: '0x44cfbcb1ca0d3df0925dda3354e955d38d78ad6b'
  file: LiabilityFactory.sol
  line: 821
  has: bytes4(0x66193359)
  says: the factory calls bid on the new liability
  for:
  - notes
- id: islh-map
  source: '0x44cfbcb1ca0d3df0925dda3354e955d38d78ad6b'
  file: LiabilityFactory.sol
  line: 745
  has: mapping(address => bool) public isLighthouse;
  says: the factory keeps the lighthouse registry
  for:
  - evidence-3
- id: islh-set
  source: '0x44cfbcb1ca0d3df0925dda3354e955d38d78ad6b'
  file: LiabilityFactory.sol
  line: 869
  has: isLighthouse[lighthouse] = true;
  says: the factory registers a lighthouse it creates
  for:
  - evidence-3
- id: fin-isfinal
  bytecode: '0xa63596d263e7dfd012a635e4e13dd7dc0096a1f8'
  has: 600c549092507501000000000000000000000000000000000000000000900460ff1615610b4b57600080fd
  says: finalize requires isFinalized to be false
  for:
  - notes
- id: fin-promisor
  bytecode: '0xa63596d263e7dfd012a635e4e13dd7dc0096a1f8'
  has: 5b600a54909150600160a060020a03808316911614610c5357600080fd
  says: finalize loads slot 0xa (promisor) and requires it to equal the recovered address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fin-validator
  bytecode: '0xa63596d263e7dfd012a635e4e13dd7dc0096a1f8'
  has: 600c54600160a060020a03161515610d9e57
  says: finalize branches on the validator in slot 0xc
  for:
  - evidence-3
- id: fin-lh
  bytecode: '0xa63596d263e7dfd012a635e4e13dd7dc0096a1f8'
  has: 600d54604080517fbbb6630f0000000000000000000000000000000000000000000000000000000081523360048201529051600160a060020a039092169163bbb6630f916024808201926020929091908290030181600087803b158015610ccb57600080fd5b505af1158015610cdf573d6000803e3d6000fd5b505050506040513d6020811015610cf557600080fd5b50511515610d0257600080fd
  says: with the validator zero, finalize calls factory.isLighthouse(caller) and requires true
  for:
  - action
  - evidence-3
  - what
- id: fin-ecrecover
  bytecode: '0xa63596d263e7dfd012a635e4e13dd7dc0096a1f8'
  has: 60019360a0808501949193601f19840193928390039091019190865af1
  says: the recovery calls precompile 1 with GAS
  for:
  - evidence-2
  - what
- id: fin-hash
  bytecode: '0xa63596d263e7dfd012a635e4e13dd7dc0096a1f8'
  has: 5b604080517f19457468657265756d205369676e6564204d6573736167653a0a3332000000008152601c8101839052905190819003603c019020919050
  says: the recovery hashes with the Ethereum signed message prefix
  for:
  - evidence-2
  - what
- id: fin-msg
  bytecode: '0xa63596d263e7dfd012a635e4e13dd7dc0096a1f8'
  has: 308b8b6040516020018084600160a060020a0316600160a060020a03166c01000000000000000000000000028152601401838380828437
  says: finalize hashes the contract address followed by the result bytes
  for:
  - evidence-2
  - what
- id: fin-pay-promisor
  bytecode: '0xa63596d263e7dfd012a635e4e13dd7dc0096a1f8'
  has: 60048054600a546005546040805160e060020a63a9059cbb028152
  says: on confirmation finalize transfers cost in token slot 4 to promisor slot 0xa
  for:
  - notes
- id: fin-pay-promisee
  bytecode: '0xa63596d263e7dfd012a635e4e13dd7dc0096a1f8'
  has: 5b60048054600b546005546040805160e060020a63a9059cbb028152
  says: on refusal finalize transfers cost in token slot 4 to promisee slot 0xb
  for:
  - notes
- id: fin-store
  bytecode: '0xa63596d263e7dfd012a635e4e13dd7dc0096a1f8'
  has: 5b610fde60028989611245565b50600c805475ff00000000000000000000000000000000000000000019167501000000000000000000000000000000000000000000179055
  says: finalize stores the result and sets isFinalized
  for:
  - notes
- id: fin-factory-call
  bytecode: '0xa63596d263e7dfd012a635e4e13dd7dc0096a1f8'
  has: 63c9b94eb9
  says: finalize calls the factory's liabilityFinalized
  for:
  - notes
- id: bid-store
  bytecode: '0xa63596d263e7dfd012a635e4e13dd7dc0096a1f8'
  has: 5b600a805473ffffffffffffffffffffffffffffffffffffffff1916600160a060020a0392909216919091179055
  says: bid stores the recovered signer in slot 0xa (promisor)
  for:
  - notes
- id: ask-store
  bytecode: '0xa63596d263e7dfd012a635e4e13dd7dc0096a1f8'
  has: 600b805473ffffffffffffffffffffffffffffffffffffffff1916600160a060020a0392909216919091179055
  says: ask stores the recovered signer in slot 0xb (promisee)
  for:
  - notes
- id: bid-gate
  bytecode: '0xa63596d263e7dfd012a635e4e13dd7dc0096a1f8'
  has: 600d54600090600160a060020a0316331461059b57600080fd
  says: bid requires caller == factory (slot 0xd)
  for:
  - notes
- id: ask-gate
  bytecode: '0xa63596d263e7dfd012a635e4e13dd7dc0096a1f8'
  has: 600d54600090600160a060020a0316331461091c57600080fd
  says: ask requires caller == factory (slot 0xd)
  for:
  - notes
- id: factory-lib
  call: '0x44cfbcb1ca0d3df0925dda3354e955d38d78ad6b'
  fn: robotLiabilityLib()(address)
  is: '0xa63596d263e7dfd012a635e4e13dd7dc0096a1f8'
  says: the factory's library is the one in slot 0xe
  for:
  - notes
- id: promisor-nonce
  nonce: '0x690388204c79283e8f62f59c204cda7fc83d5b03'
  is: '0'
  says: the promisor has never sent a transaction
  for:
  - notes
- id: ask-sel-bytes
  bytecode: '0xa63596d263e7dfd012a635e4e13dd7dc0096a1f8'
  has: 6382fbaa25
  says: the library's dispatcher contains the ask selector
  for:
  - notes
- id: bid-sel-bytes
  bytecode: '0xa63596d263e7dfd012a635e4e13dd7dc0096a1f8'
  has: '6366193359'
  says: the library's dispatcher contains the bid selector
  for:
  - notes
- id: impl-slot
  storage: '0x2f6acffe4b3e743869b1b0b9b0fa7dbf925e6a7c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: admin-slot
  storage: '0x2f6acffe4b3e743869b1b0b9b0fa7dbf925e6a7c'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is empty
  for:
  - upgradeable
- id: beacon-slot
  storage: '0x2f6acffe4b3e743869b1b0b9b0fa7dbf925e6a7c'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 beacon slot is empty
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x2f6acffe4b3e743869b1b0b9b0fa7dbf925e6a7c'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall selector
  for:
  - upgradeable
- id: no-upgrade2
  selector: '0x2f6acffe4b3e743869b1b0b9b0fa7dbf925e6a7c'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo selector
  for:
  - upgradeable

sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2f6acffe, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer: RobotLiability 0x2f6acffe delegatecalls the unverified library 0xa63596d2,
    whose finalize recovers the result signer and requires it to equal the stored promisor; the keys are written
    only by ask/bid, which only the factory calls at creation, so no function replaces them. With no validator set,
    finalize requires a registered lighthouse caller; the promisor 0x69038820 has no code and is not a lighthouse,
    so the promisor loses the 1 unit of XRT Alpha and cannot vouch in the lighthouse''s call: PQ-17 INFORMATIONAL,
    unfixed no-vouch, funds-locked, candidate at bytecode evidence. Author and refuter agree; no reader correction.
    Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: the liability delegatecalls the unverified library whose finalize recovers the result signer and requires it to equal the stored promisor; a registered lighthouse sends it (the promisor is not one), the promisor has no code and isFinalized is false, so unfixed no-vouch fits; proxy_of and name are backed by checks; no other card covers this contract."
  claims: "434816200cda324f7558c97abe2febda704269236160dae16ccb55b34a322715"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "8fddd0eaaceb2b15c92360b0d946b3bae6c844ae981c17ec8ef0ef4afb604304"
related: []
---

## What happens

This unfinalized liability holds the promisee's 1 base unit of XRT Alpha. Finalize needs the stored promisor's ECDSA signature; a lighthouse, not the promisor, sends it. Real code at the promisor makes ecrecover return nothing, locking the promisee's token; warming or a vouch does not help.

## Evidence

- [The liability](https://etherscan.io/address/0x2f6acffe4b3e743869b1b0b9b0fa7dbf925e6a7c#code) forwards every call to the library at 0xa63596d263e7dfd012a635e4e13dd7dc0096a1f8, which has finalize.
- [The library](https://etherscan.io/address/0xa63596d263e7dfd012a635e4e13dd7dc0096a1f8#code) is unverified; its finalize recovers the signer of the result and requires that address to equal the stored promisor.
- [The factory](https://etherscan.io/address/0x44cfbcb1ca0d3df0925dda3354e955d38d78ad6b#code) takes the promisee's cost into the liability and records lighthouses; finalize calls it to require a lighthouse caller when the validator is zero.

## Reviewer notes

### Mechanism

RobotLiability at 0x2f6acffe is a light contract: its fallback delegatecalls the library in slot 0xe (0xa63596d2). The library is unverified; its dispatcher has the getters, ask (0x82fbaa25), bid (0x66193359) and finalize(bytes,bytes,bool) (0x8580563c). ask and bid require caller == factory (slot 0xd) and store the recovered signers as promisee (slot 0xb) and promisor (slot 0xa); the factory calls them only on a newly created liability, so no function replaces the keys after creation. finalize requires isFinalized false, builds eth_sign(keccak256(address(this) || result)) from its second bytes argument, recovers the signer from its first bytes argument through precompile 1, and requires the recovered address to equal promisor (slot 0xa). With validator (slot 0xc) zero it calls factory.isLighthouse(msg.sender) and requires true; otherwise it requires msg.sender == validator. It sets isConfirmed, pays cost in token (slot 4) to promisor if confirmed or promisee if refused, stores result, sets isFinalized and calls factory.liabilityFinalized. At the block: promisor 0x6903... has no code and nonce 0, promisee 0x008e... has an EIP-7702 delegation, validator zero, isFinalized false, cost 1, token balance 1.

Rated CRITICAL (R3/R4, the owner, 2026-12-25): the promisee deposited the cost and loses it, and the fixed code has no update path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signature-rechecked: finalize checks a new result signature, not one another party already holds and acted on; the promisor can already withhold it without migrating.
- Ruled out: a function that replaces the stored promisor or promisee: the library's dispatcher has only the getters, ask, bid and finalize; ask and bid require caller == factory and the factory calls them only on a new liability, so the keys are fixed per liability.
- Ruled out: an ERC-1271 path for a promisor with real code: the library recovers with ecrecover and compares with slot 0xa; it never calls the promisor account.
- Ruled out: a gas amount fixed below 6,100 in the library: every call in the library forwards GAS; the recovery calls precompile 1 with GAS.
- Ruled out: the promisor can send finalize itself: validator is zero, so the caller must satisfy factory.isLighthouse(msg.sender); isLighthouse(promisor) is false.
- Ruled out: the promisee's EIP-7702 delegation: a delegation still recovers under EIP-8151, and the promisee's key is not checked after creation.
- Ruled out: other RobotLiability copies: this card is about 0x2f6acffe only; its library 0xa63596d2 is older and different from the library of the 0x367b3f1a card.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: re-rated INFORMATIONAL to CRITICAL (R3/R4, the owner, 2026-12-25): the promisee's deposited token locks if the promisor takes real code; no update path exists.

