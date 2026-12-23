---
id: escrow-727bf4ba-entry-by-own-signature-only
format: 2
title: Escrow buyers whose accounts take real code cannot open trades here
status: confirmed
severity: INFORMATIONAL
justification: A buyer whose account takes real code cannot open a trade here until the owner enables the direct
  path.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x727bf4baed69265bbafd39f0ab6e508f6fa118a7'
  name: Escrow
  code: verified
  code_url: https://etherscan.io/address/0x727bf4baed69265bbafd39f0ab6e508f6fa118a7#code
  copies: 2
  family: 02c8d5e28ca01c13aa29c1df57885dcd
  upgradeable: 'no'
  admin: '0x35f7c96c392cd70ca5dbaedb2005a946a82e8a95'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Before unpausing, have the owner Safe allow this escrow in the user store it also owns, so buyers with real
  code can open trades directly.
evidence_level: source
checks:
- id: pay-sig
  source: '0x727bf4baed69265bbafd39f0ab6e508f6fa118a7'
  file: Escrow.sol
  line: 2137
  has: address sender = _recoverAddress(_getSignHash(paySignHash(_escrowId)), _signature);
  says: pay with a signature recovers the signer with ECDSA and marks the trade paid for it
  for:
  - notes
- id: pay-direct
  source: '0x727bf4baed69265bbafd39f0ab6e508f6fa118a7'
  file: Escrow.sol
  lines:
  - 2097
  - 2098
  has: _pay(msg.sender, _escrowId);
  says: pay without a signature marks the trade paid for the caller
  for:
  - notes
- id: case-sig
  source: '0x727bf4baed69265bbafd39f0ab6e508f6fa118a7'
  file: Escrow.sol
  lines:
  - 2361
  - 2363
  has: require(trx.buyer == senderAddress || trx.seller == senderAddress
  says: openCase with a signature accepts it only if the recovered address is the buyer or the seller
  for:
  - notes
- id: case-direct
  source: '0x727bf4baed69265bbafd39f0ab6e508f6fa118a7'
  file: Escrow.sol
  lines:
  - 2324
  - 2327
  has: require(trx.buyer == msg.sender || trx.seller == msg.sender
  says: openCase without a signature lets the buyer or seller open the dispute by calling
  for:
  - notes
- id: fund-seller
  source: '0x727bf4baed69265bbafd39f0ab6e508f6fa118a7'
  file: Escrow.sol
  line: 2031
  has: require(transactions[_escrowId].seller == _from
  says: what the escrow holds is funded by the trade's seller
  for:
  - whose
- id: paused
  call: '0x727bf4baed69265bbafd39f0ab6e508f6fa118a7'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: no-trade
  call: '0x727bf4baed69265bbafd39f0ab6e508f6fa118a7'
  data: '0x9ace38c20000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: 'transactions(0) reverts: no trade has been created at this address'
  for:
  - what
- id: unpause
  source: '0x727bf4baed69265bbafd39f0ab6e508f6fa118a7'
  file: Escrow.sol
  lines:
  - 583
  - 585
  has: function unpause() external onlyOwner whenPaused {
  says: the owner can unpause the contract
  for:
  - what
- id: owner
  call: '0x727bf4baed69265bbafd39f0ab6e508f6fa118a7'
  fn: owner()(address)
  is: '0x35f7c96c392cd70ca5dbaedb2005a946a82e8a95'
  says: the owner is this address
  for:
  - action
  - what
- id: threshold
  call: '0x35f7c96c392cd70ca5dbaedb2005a946a82e8a95'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs two signatures
  for:
  - what
- id: signed-create
  source: '0x727bf4baed69265bbafd39f0ab6e508f6fa118a7'
  file: Escrow.sol
  line: 1976
  has: address payable _buyer = userStore.addOrUpdateUser(_signature, _contactData, _location, _username, _nonce);
  says: createEscrow with a signature takes the buyer from a signature the user store recovers
  for:
  - evidence-1
  - justification
  - what
- id: signed-create-fund
  source: '0x727bf4baed69265bbafd39f0ab6e508f6fa118a7'
  file: Escrow.sol
  line: 2070
  has: address payable _buyer = userStore.addOrUpdateUser(_bSignature, _bContactData, _bLocation, _bUsername, _bNonce);
  says: createAndFund also takes the buyer from a signature the user store recovers
  for:
  - evidence-1
  - justification
  - what
- id: not-allowed
  call: '0x0ab611f28165a5b694959c1454c0a9027eae536d'
  fn: allowedContracts(address)(bool)
  args:
  - '0x727bf4baed69265bbafd39f0ab6e508f6fa118a7'
  is: false
  says: the user store does not allow this escrow
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-create-reverts
  call: '0x727bf4baed69265bbafd39f0ab6e508f6fa118a7'
  fn: createEscrow(uint256,uint256,uint256,address,string,string,string)(uint256)
  args:
  - '0'
  - '1'
  - '1'
  - '0x00000000000000000000000000000000000000cc'
  - a
  - b
  - c
  from: '0x00000000000000000000000000000000000000cc'
  reverts_with: Only allowed contracts can invoke this function
  says: the direct createEscrow reverts in the user store
  for:
  - action
  - evidence-2
  - justification
  - what
- id: userstore-owner
  call: '0x0ab611f28165a5b694959c1454c0a9027eae536d'
  fn: owner()(address)
  is: '0x35f7c96c392cd70ca5dbaedb2005a946a82e8a95'
  says: the same Safe owns the user store
  for:
  - action
- id: set-allowed
  call: '0x0ab611f28165a5b694959c1454c0a9027eae536d'
  fn: setAllowedContract(address,bool)()
  args:
  - '0x727bf4baed69265bbafd39f0ab6e508f6fa118a7'
  - 'true'
  from: '0x35f7c96c392cd70ca5dbaedb2005a946a82e8a95'
  is: 0x
  says: the owner Safe can allow this escrow in the user store
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-727bf4ba, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To entry-by-own-signature-only, INFORMATIONAL PQ-21: a paused escrow where buyers open trades only
    with their own ECDSA signature (recovered by the UserStore), since the UserStore does not allow this escrow''s
    direct path; the owner Safe can allow it with setAllowedContract. The author first filed it as PQ-19; refuters
    corrected the action and then the pattern; the final card has a refuter''s agreement and verify_card''s acceptance.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Buyer enters only by signature: createEscrow (1976) and createAndFund (2070) take it from the user store's ecrecover; direct and relayed paths revert as allowedContracts is false"
  claims: "c0cbf2b83a337e005419905975ee331ad76f192e07b3a98eb8c97dd52e8393b8"
related: []
---

## What happens

A buyer opens a trade here only with its own ECDSA signature: the direct path reverts, as the user store does not allow this escrow. A buyer whose account takes real code cannot open one; an EIP-7702 delegation keeps signing. It is paused and holds no trade; its owner, a 2-of-3 Safe, can unpause it.

## Evidence

- [createEscrow](https://etherscan.io/address/0x727bf4baed69265bbafd39f0ab6e508f6fa118a7#code) with a signature, and createAndFund, take the buyer from a signature the user store recovers with ECDSA.
- [allowedContracts](https://etherscan.io/address/0x0ab611f28165a5b694959c1454c0a9027eae536d#readContract) of the user store is false for this escrow, so the direct createEscrow reverts.

## Reviewer notes

### Mechanism

pay(uint256,bytes) (line 2137) recovers the signer of paySignHash with ecrecover and passes it to _pay, which requires it to be the trade's buyer (line 2085). pay(uint256) (line 2098) calls _pay with msg.sender. openCase(uint256,uint8,bytes) (line 2361) recovers the signer of openCaseSignHash and requires the buyer or seller (line 2363); openCase(uint256,uint8) (lines 2324-2327) requires msg.sender to be the buyer or seller. A trader whose account takes real code gets nothing back from ecrecover under EIP-8151 and keeps the direct calls. At the block paused() is true, so createEscrow and fund (whenNotPaused) revert, and transactions(0) reverts, so no trade was ever created; pay and openCase need a funded or paid trade. unpause (line 583) is onlyOwner; owner() is a Safe 1.0.0 with threshold 2. Trade creation: createEscrow(...,_signature) (line 1976) and createAndFund (line 2070) take the buyer from a signature recovered in the user store 0x0ab611f2; the direct createEscrow (line 1947) and createEscrow_relayed (line 2007) call the user store's addOrUpdateUser(address,...), which is onlyAllowedContracts, and allowedContracts(this escrow) is false, so they revert. The owner Safe also owns the user store and can call setAllowedContract.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the old claim of a stored signer key: relayer and feeDestination are addresses that receive calls or fees, never compared with a recovered address; the only recoveries in Escrow compare with the trade's buyer or seller (lines 2085, 2363).
- Ruled out: a path closed for good: paused, but the owner multisig can call unpause (line 583).
- Ruled out: a break with nobody migrating: ecrecover is reached through Solidity's ecrecover with all gas, no fixed gas amount.
- Ruled out: a direct path for opening trades: the direct and relayed createEscrow call the user store's onlyAllowedContracts addOrUpdateUser and revert at the block; the owner Safe can allow this escrow, which the action names.
- Ruled out: pay and openCase: their signed forms (lines 2137, 2361) recover the buyer or seller, and direct forms (lines 2098, 2324) do the same for the caller, so a trader with real code keeps those acts on an existing trade.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
