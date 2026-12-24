---
id: identityrequestregistry-5ef65010-signed-shortcut-lost
format: 2
title: Registry users whose accounts take real code lose their signed, gas-free calls
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a user moves its account to real code; the manager, owner or validator sends and earns nothing.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  name: IdentityRequestRegistry
  project: certsign
  code: verified
  code_url: https://etherscan.io/address/0x5ef6501044f39cc5b55575ec0d6216817de137d5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8286eeb2eceb15f780d219bb8961d58e0a803386'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell users whose accounts will take real code to switch first to direct grantPermission and add-request
  calls, paying their own gas.
evidence_level: source
checks:
- id: recover
  source: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  file: browser/Feeless.sol
  lines:
  - 60
  - 61
  has: 'require(msgSender == sender, "Feeless: Unexpected sender");'
  says: the address recovered from the signature must equal the named user, or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  file: browser/CertECRecovery.sol
  line: 50
  has: return ecrecover(hash, v, r, s);
  says: the signer comes from ecrecover, with no other way to ask an account
  for:
  - evidence-1
  - justification
  - what
- id: sender-gate
  source: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  file: browser/Feeless.sol
  lines:
  - 69
  - 78
  has: msg.sender == dappManager || msg.sender == owner || isValidator
  says: performFeelessTransaction can be sent by the dapp manager, the owner or a validator
  for:
  - evidence-1
  - what
- id: gate-used
  source: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  file: browser/Feeless.sol
  lines:
  - 41
  - 47
  has: ) public payable onlyDappManagerOrOwnerOrValidator {
  says: the sender gate applies to the function that checks the signature
  for:
  - evidence-1
  - what
- id: client-refused
  call: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  data: '0x51b794950000000000000000000000007a80b1cddddcda511848921f3bb37ba868e791890000000000000000000000005ef6501044f39cc5b55575ec0d6216817de137d500000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7a80b1cddddcda511848921f3bb37ba868e79189'
  reverts_with: Dapp manager, owner or validator permissions required
  says: a client that has used signed calls cannot send performFeelessTransaction itself
  for:
  - evidence-1
  - what
- id: validator-passes
  call: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  data: '0x51b794950000000000000000000000007a80b1cddddcda511848921f3bb37ba868e791890000000000000000000000005ef6501044f39cc5b55575ec0d6216817de137d500000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xe24ae4c68db8bce1680d11316336aec48c93f16c'
  reverts_with: 'Feeless: Unexpected sender'
  says: a validator passes the sender gate at the block and reaches the signature check, which refuses an empty
    signature
  for:
  - what
- id: validator
  call: '0x3d5f5caf9b91c1cfd40f8ba971cfd999f6737ed6'
  fn: isValidator(address)(bool)
  args:
  - '0xe24ae4c68db8bce1680d11316336aec48c93f16c'
  is: true
  says: the account that sent the cited signed call is still a validator at the block
  for:
  - evidence-2
- id: validator-then
  call: '0x3d5f5caf9b91c1cfd40f8ba971cfd999f6737ed6'
  fn: isValidator(address)(bool)
  args:
  - '0xe24ae4c68db8bce1680d11316336aec48c93f16c'
  is: true
  at: 11607565
  says: that account was a validator when it sent the call
  for:
  - evidence-2
- id: validator-registry
  call: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  fn: validatorRegistry()(address)
  is: '0x3d5f5caf9b91c1cfd40f8ba971cfd999f6737ed6'
  says: the validator registry this contract asks
  for:
  - notes
- id: open
  call: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  fn: paused()(bool)
  is: false
  says: the registry is not paused at the block
  for:
  - what
- id: signed-tx
  tx: '0x374a0f5ae347cc1ac2506e40fb2db99919988a30f9b05016fbaf4c1ab2d02d7c'
  to: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  ok: true
  says: a validator sent a signed grantPermissionFeeless answer to request 29 for a client, and it succeeded
  for:
  - evidence-2
- id: signed-count
  call: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  fn: nonces(address)(uint256)
  args:
  - '0x7a80b1cddddcda511848921f3bb37ba868e79189'
  is: 3
  says: the contract has accepted three signed calls from that client
  for:
  - evidence-2
- id: nonce-write
  source: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  file: browser/Feeless.sol
  line: 62
  has: require(nonces[msgSender]++ == nonce
  says: the counter grows by one for each signed call accepted from the recovered address
  for:
  - evidence-2
- id: grant
  source: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  file: browser/IdentityRequestRegistry.sol
  lines:
  - 275
  - 286
  has: _keyExchangeClientConsumer, msg.sender
  says: grantPermission answers a request for the caller, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: grant-signed
  source: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  file: browser/IdentityRequestRegistry.sol
  lines:
  - 291
  - 302
  has: _keyExchangeClientConsumer, msgSender
  says: grantPermissionFeeless gives the same answer for the signer
  for:
  - evidence-3
- id: grant-direct
  call: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  data: '0x05dc85a8000000000000000000000000000000000000000000000000000000000000001900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x7a80b1cddddcda511848921f3bb37ba868e79189'
  is: 0x
  says: a direct grantPermission from the client of request 25, which is unanswered, succeeds at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: add
  source: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  file: browser/IdentityRequestRegistry.sol
  lines:
  - 156
  - 178
  has: canAddRequests(msg.sender, _client, false)
  says: addRequest creates a request for the caller, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: add-signed
  source: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  file: browser/IdentityRequestRegistry.sol
  lines:
  - 220
  - 240
  has: canAddRequests(msgSender, _client, false)
  says: addRequestFeeless creates the same request for the signer
  for:
  - evidence-3
- id: add-direct
  call: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  fn: addRequest(address,bytes8,bytes32,bytes32)(uint256)
  args:
  - '0x7a80b1cddddcda511848921f3bb37ba868e79189'
  - '0xb676000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xe24ae4c68db8bce1680d11316336aec48c93f16c'
  is: 32
  says: a direct addRequest from a registered data consumer succeeds at the block with no payment and would create
    request 32
  for:
  - action
  - evidence-3
  - justification
  - what
- id: preauth
  source: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  file: browser/IdentityRequestRegistry.sol
  lines:
  - 188
  - 210
  has: canAddRequests(msg.sender, _client, true)
  says: addPreauthorisedRequest creates a preauthorised request for the caller, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: preauth-signed
  source: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  file: browser/IdentityRequestRegistry.sol
  lines:
  - 249
  - 269
  has: canAddRequests(msgSender, _client, true)
  says: addPreauthorisedRequestFeeless does the same for the signer
  for:
  - evidence-3
- id: client-only
  source: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  file: browser/IdentityRequestRegistry.sol
  lines:
  - 372
  - 375
  has: requests[_id].client == _sender
  says: the answer must come from the client the request names
  for:
  - notes
- id: tax-link
  call: '0xba96ca0cf4ff5149f3ff5da492dce55bc998344c'
  fn: identityRequestRegistry()(address)
  is: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  says: the fee contract of this system still points at this registry
  for:
  - notes
- id: tax
  call: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  fn: taxRegistryAddress()(address)
  is: '0xba96ca0cf4ff5149f3ff5da492dce55bc998344c'
  says: the fee contract this registry uses
  for:
  - notes
- id: owner
  call: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  fn: owner()(address)
  is: '0x8286eeb2eceb15f780d219bb8961d58e0a803386'
  says: the owner at the block
  for:
  - notes
- id: team
  source: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  file: browser/Feeless.sol
  line: 39
  has: Only the certSign owner can call this function.
  says: the verified source names certSign as the owner
  for:
  - project
  - what
- id: self-delegatecall
  source: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  file: browser/Feeless.sol
  lines:
  - 48
  - 51
  has: address(this) == target
  says: the only delegate call runs this contract's own code
  for:
  - upgradeable
- id: no-fee
  source: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  file: browser/Feeless.sol
  lines:
  - 41
  - 67
  has: (bool _success, bytes memory _payload) = target.delegatecall(data);
  says: performFeelessTransaction only delegate-calls the signed call; it pays the sender nothing
  for:
  - what
  - justification
- id: feeless-nonpayable
  source: '0x5ef6501044f39cc5b55575ec0d6216817de137d5'
  file: browser/IdentityRequestRegistry.sol
  lines:
  - 220
  - 298
  has: 'external whenNotPaused feeless() {'
  says: the feeless functions declare no payable modifier, so a successful signed call carries no payment
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5ef65010, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: certSign''s identity request registry: a user signs a gas-free call, only the manager, the owner
    or a validator sends it, and each act has a direct call: PQ-19, INFORMATIONAL, liveness, no-vouch for users
    who are not such senders. The refuter agreed. Mine: two source checks quote one line''s words now, so that they
    re-run.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. certSign's identity request registry: a user signs a gas-free call, only the manager, the owner or a validator sends it, and each act has a direct call"
  claims: "e537d285f812e708c96d80de0707549c1bfd68543c01d1b4db48dd48e549ecf1"
- who: "skylenet:T-01a2a614-a12c-70ee-b0bf-f97cb2d9384f, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if a user moves its account to real code; the manager, owner or validator sends and earns nothing.; checks re-ran on the node at the block"
  claims: "b4cdedbedd79c9259a188770d73d470432c5588fb2f7963ed4d637cf507791b2"
related: []
---

## What happens

certSign's registry records requests for identity data and clients' answers. Users can sign these calls; the manager, the owner or a validator sends them and earns nothing. A user whose account takes real code loses this open path and cannot vouch in it. Direct calls remain.

## Evidence

- [performFeelessTransaction](https://etherscan.io/address/0x5ef6501044f39cc5b55575ec0d6216817de137d5#code) recovers the signer with ECDSA, requires it to be the named user, and accepts only the manager, the owner or a validator as sender.
- [A validator's transaction](https://etherscan.io/tx/0x374a0f5ae347cc1ac2506e40fb2db99919988a30f9b05016fbaf4c1ab2d02d7c) carried a client's signed answer to a request, and it succeeded.
- [grantPermission, addRequest and addPreauthorisedRequest](https://etherscan.io/address/0x5ef6501044f39cc5b55575ec0d6216817de137d5#code) do the same acts for the caller, with no signature.

## Reviewer notes

### Mechanism

performFeelessTransaction (Feeless.sol, lines 41-67) recovers the signer of (target, data, nonce) with ecrecover (CertECRecovery.sol, line 50), requires it to equal the sender argument, checks and raises the signer's nonce, then delegate-calls this contract's own code with msgSender set to the signer. Three functions act for msgSender: addRequestFeeless, addPreauthorisedRequestFeeless and grantPermissionFeeless. Each has a direct twin that acts for msg.sender: addRequest, addPreauthorisedRequest and grantPermission. Under EIP-8151 a user whose account has real code no longer recovers, so the signed call reverts with Unexpected sender; an EIP-7702 delegation keeps working. The modifier (lines 69-78) lets the dapp manager, the owner or a validator send the call, so a client that is none of these cannot run its own code first to vouch. A user that is itself a validator can send its own signed call and vouch in it. The signed path is open at the block: the registry is not paused and a validator passes the sender gate. The two direct add functions are payable and forward any payment as a fee; the direct addRequest succeeds at the block with no payment. The manager, owner or validator sends the call and earns nothing: performFeelessTransaction only delegate-calls the signed call (check no-fee) and the feeless functions declare no payable modifier (check feeless-nonpayable); under the owner's sender ruling the sender loses nothing if the check fails, so no-vouch stays.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: the recovery (CertECRecovery.sol, lines 16-52) only calls ecrecover.
- Ruled out: only way out or in: every function that acts for the signer has a direct twin; direct grantPermission and addRequest succeed at the block. A direct addPreauthorisedRequest was read in the source; the one data consumer tried is not marked trusted, so it was not simulated to success.
- Ruled out: signature rechecked after others relied on it: the signature is checked in the same call that records the act.
- Ruled out: a retired copy: the fee contract at this registry's taxRegistryAddress still names this registry, and a direct request succeeds at the block. The latest activity seen in the leads is from January 2021.
- Ruled out: a fixed gas amount: the recovery is Solidity's own ecrecover, which forwards the gas left.
- Ruled out: an upgrade: the code is not a proxy, and its delegate call accepts only its own address as target.
- Sender ruling: the manager, owner or validator sends and earns nothing (checks no-fee, feeless-nonpayable); a user that is none of these does not send it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the manager, owner or validator sends and earns nothing; stays no-vouch.
