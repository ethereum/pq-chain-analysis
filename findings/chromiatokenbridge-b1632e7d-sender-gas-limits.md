---
id: chromiatokenbridge-b1632e7d-sender-gas-limits
format: 2
title: Withdrawal requests with tight gas limits can run out of gas after EIP-8151
status: candidate
severity: LOW
justification: A real request with 11 signatures left 11,507 gas; EIP-8151 adds up to 3,100 per recovery. Its sender
  sets the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  name: ChromiaTokenBridge
  project: chromia
  code: verified
  code_url: https://etherscan.io/address/0xf4cffc5c815f6890ecac5d6f62bbb6e11f5791b5#code
  proxy_of: '0xf4cffc5c815f6890ecac5d6f62bbb6e11f5791b5'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6e8187435d5140214552ef3989ddb1457f4a663a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limit of withdrawRequest transactions under EIP-8151 wherever it is set; the bridge's
  code fixes no gas amount.
evidence_level: onchain
checks:
- id: tx
  tx: '0x1ab9e2871e42b72672855f672c1f92826e71e3b55276b36c22219dea04a8173d'
  to: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  ok: true
  says: a real withdrawRequest sent to this bridge with 11 signatures and gas limit 410,093 used 398,586 and succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: impl
  storage: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f4cffc5c815f6890ecac5d6f62bbb6e11f5791b5'
  says: this proxy runs the implementation 0xf4cffc5c
  for:
  - evidence-2
  - what
- id: name
  source: '0xf4cffc5c815f6890ecac5d6f62bbb6e11f5791b5'
  file: contracts/ChromiaTokenBridge.sol
  line: 29
  has: contract ChromiaTokenBridge is TokenBridge {
  says: the verified implementation is named ChromiaTokenBridge, which names Chromia
  for:
  - project
  - what
- id: proxygas
  source: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  file: '@openzeppelin/contracts/proxy/Proxy.sol'
  line: 31
  has: let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
  says: the proxy passes all remaining gas to its implementation
  for:
  - action
  - what
- id: entry
  source: '0xf4cffc5c815f6890ecac5d6f62bbb6e11f5791b5'
  file: contracts/TokenBridge.sol
  lines:
  - 226
  - 235
  has: ) external whenNotPaused nonReentrant { (uint height, bytes32 blockRid) = _withdrawRequest(eventProof, blockHeader,
    sigs, signers, extraProof);
  says: withdrawRequest, open to any caller while not paused, runs the signature check before it records the request
  for:
  - evidence-2
  - what
- id: vcall
  source: '0xf4cffc5c815f6890ecac5d6f62bbb6e11f5791b5'
  file: contracts/TokenBridge.sol
  line: 254
  has: 'if (!validator.isValidSignatures(blockRid, sigs, signers)) revert("TokenBridge: block signature is invalid");'
  says: a request has the validator contract check the block signatures, a plain call with no gas amount
  for:
  - action
  - evidence-2
  - what
- id: fwd
  bytecode: '0xf4cffc5c815f6890ecac5d6f62bbb6e11f5791b5'
  has: 638e1dbab8906119bb9085908c908c906004016135d0565b602060405180830381865afa
  says: the call to isValidSignatures (selector 8e1dbab8) is a STATICCALL that passes all remaining gas
  for:
  - action
  - evidence-2
  - justification
  - what
- id: validator
  call: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  fn: validator()(address)
  is: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  says: the bridge's validator contract is 0x58d384e2
  for:
  - evidence-3
  - what
- id: loop
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  lines:
  - 92
  - 99
  has: 'for (uint i = 0; i < signatures.length; i++) { require(isValidator(signers[i]), "Validator: signer is not
    validator"); if (_isValidSignature(hash, signatures[i], signers[i])) { _actualSignature++; require(signers[i]
    > _lastSigner, "Validator: duplicate signature or signers is out of order"); _lastSigner = signers[i]; } }'
  says: the validator contract checks every signature it is given; the loop has no early exit
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 111
  has: return (prefixedProof.recover(signature) == signer || hash.recover(signature) == signer);
  says: each signature is recovered on the prefixed hash and, if that does not match, on the plain hash
  for:
  - evidence-1
  - evidence-3
  - what
- id: ecdsa
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/utils/cryptography/ECDSA.sol
  line: 60
  has: address signer = ecrecover(hash, v, r, s);
  says: each recovery uses Solidity's ecrecover
  for:
  - evidence-3
- id: ecgas
  bytecode: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  has: 60019060a0016020604051602081039080840390855afa
  says: the validator's recovery is a STATICCALL to address 1 that passes all remaining gas
  for:
  - action
  - evidence-3
  - justification
  - what
- id: count
  call: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  fn: getValidatorCount()(uint256)
  is: 12
  says: the validator contract stores 12 validators at the block, so 9 valid signatures are needed
  for:
  - notes
- id: notpaused
  call: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - what
- id: noexit
  call: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  fn: isMassExit()(bool)
  is: false
  says: no mass exit is set at the block, so no height limit applies to requests
  for:
  - what
- id: rid
  storage: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  slot: '0x9'
  is: '0x15c0ca99bee60a3b23829968771c50e491bd00d2e3ae448580cd48a8d71e7bba'
  says: the bridge's blockchain RID is set, the one in the cited transaction's block header
  for:
  - what
- id: token
  call: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  fn: _allowedToken(address)(bool)
  args:
  - '0x8a2279d4a90b6fe1c4b30fa660cc9f926797baa2'
  is: true
  says: the token of the cited request is allowed at the block
  for:
  - what
- id: netid
  call: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  fn: networkId()(uint256)
  is: 1
  says: the bridge's network id is 1, the one a request's event must carry
  for:
  - what
- id: record
  call: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  fn: _withdraw(bytes32)(address,address,uint256,uint256,uint8)
  args:
  - '0xcae9a37cba2bf1ffbf1cd63f5049484de80ced6f26d01baf4b1729100486fe2e'
  is:
  - '0x8a2279d4a90b6fe1c4b30fa660cc9f926797baa2'
  - '0x918f7ada716367fef8a38968d76549cdbda9dc24'
  - 14371000000
  - 26377994
  - 1
  says: the cited request is stored here as Withdrawable, its beneficiary the transaction's sender
  for:
  - notes
- id: sender
  code: '0x918f7ada716367fef8a38968d76549cdbda9dc24'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: that transaction's sender, the request's beneficiary, is a user account (an EIP-7702 delegation at the block)
  for:
  - justification
- id: pause
  source: '0xf4cffc5c815f6890ecac5d6f62bbb6e11f5791b5'
  file: contracts/TokenBridge.sol
  lines:
  - 129
  - 135
  has: function pause() onlyValidator public { _pause(); } function unpause() public onlyOwner { _unpause(); }
  says: a validator can pause the bridge and the owner unpauses it
  for:
  - notes
- id: massexit
  source: '0xf4cffc5c815f6890ecac5d6f62bbb6e11f5791b5'
  file: contracts/TokenBridge.sol
  line: 147
  has: function triggerMassExit(uint height, bytes32 blockRid) public onlyOwner {
  says: the owner alone can trigger a mass exit
  for:
  - notes
- id: owner
  call: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  fn: owner()(address)
  is: '0x734eedad58606eff1aaf6ff3699fa4ae4f36e8c1'
  says: the bridge's owner at the block is 0x734eedad
  for:
  - notes
- id: ownercode
  code: '0x734eedad58606eff1aaf6ff3699fa4ae4f36e8c1'
  is: contract
  bytes: 171
  says: the owner is a contract at the block
  for:
  - notes
- id: minter
  call: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  fn: tokenMinter()(address)
  is: '0xfea65e5437b00da910fd97b2771255006208aa01'
  says: the bridge's token minter is 0xfea65e54
  for:
  - notes
- id: mint
  source: '0xf4cffc5c815f6890ecac5d6f62bbb6e11f5791b5'
  file: contracts/ChromiaTokenBridge.sol
  lines:
  - 39
  - 46
  has: tokenMinter.mint(beneficiary, value);
  says: deposits go to the token minter and are burned; a withdrawal is minted to its beneficiary
  for:
  - notes
- id: chrbal
  call: '0x8a2279d4a90b6fe1c4b30fa660cc9f926797baa2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  is: 0
  says: the bridge holds none of the cited request's token at the block
  for:
  - notes
- id: otherbal
  call: '0x2b591e99afe9f32eaa6214f7b7629768c40eeb39'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  is: 100000000
  says: the bridge holds 100,000,000 units of token 0x2b591e99 at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code; a successful recovery costs 3,100 more cold, 200 warm
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b1632e7d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: ChromiaTokenBridge proxy: withdrawRequest records a request once the validator 0x58d384e2 accepts
    the block''s signatures; not paused at the block. Placement: neither the proxy, the bridge nor the validator
    fixes a gas amount, all pass on all gas, so the limit that runs out is the transaction''s own and the card sits
    on the contract the transaction is sent to (the ruling on the lane''s task, 2026-12-11). A real request (0x1ab9e287,
    11 signatures) used 398,586 of its 410,093 gas, 11,507 to spare, against up to 3,100 more per recovery. PQ-18
    LOW, a candidate: the row''s dossier lists no replay, and the card asks for the runs. Fix: senders re-estimate
    their gas limit. The team name rests on the verified contract name. No correction by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawRequest has the validator check signatures with no gas amount set; tx 0x1ab9e287 used 398,586 of 410,093 with 11 signatures; bridge stated not paused; candidate, replay asked for"
  claims: "b602c0ee2ce1b4c3b0c02547eab4f77a2ba36425819fb23f9d85a8899a3060bf"
related: [managedvalidator-58d384e2-rotate-signer-before-migrating]
---

## What happens

This bridge records a withdrawal request once its validator contract accepts the block's signatures; it sets no gas amount for that check. A real request with 11 signatures used 398,586 of its 410,093 gas limit; EIP-8151 adds up to 3,100 per recovery. The bridge is not paused at the block.

## Evidence

- [A real withdrawal request](https://etherscan.io/tx/0x1ab9e2871e42b72672855f672c1f92826e71e3b55276b36c22219dea04a8173d) used 398,586 of its 410,093 gas limit, 11,507 to spare; EIP-8151 adds up to 3,100 for each recovery of its 11 signatures.
- [withdrawRequest](https://etherscan.io/address/0xf4cffc5c815f6890ecac5d6f62bbb6e11f5791b5#code) has the bridge's validator contract check the block signatures in a plain call that sets no gas amount.
- [The validator contract](https://etherscan.io/address/0x58d384e2b43779b85c70b4c15a36b7051384149e#code) recovers each signature with all remaining gas, on the prefixed hash and, if that does not match, on the plain one.

## Reviewer notes

### Mechanism

The proxy 0xb1632e7d delegates to ChromiaTokenBridge 0xf4cffc5c with gas() (Proxy.sol line 31). withdrawRequest (TokenBridge.sol lines 226-236, whenNotPaused) calls validator.isValidSignatures on 0x58d384e2 at line 254: a plain call, compiled to a STATICCALL that passes all remaining gas. So this contract's code fixes no gas amount and forwards all gas to the validator. The validator's code fixes none either: it checks every signature (BaseManagedValidator.sol lines 92-99), recovering on the prefixed hash and, if that does not match, on the plain one (line 111), each time by a STATICCALL to address 1 with all remaining gas. The limit that runs out is the transaction's own, set by its sender. Tx 0x1ab9e287 (block 26,351,994, empty access list) was sent to this proxy by 0x918f7ada, the request's beneficiary, with limit 410,093; it used 398,586 and left 11,507. Its calldata has 11 signatures and 11 distinct signers, none the sender or this bridge: 11 to 22 recoveries, each up to 3,100 dearer; 11,507 covers three such surcharges, not four. No replay is on record, so that it fails as sent is not shown. At the block: not paused, RID set (slot 9), no mass exit, the cited token allowed, networkId 1, 12 validators (9 needed): the path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in this contract or in the validator: both calls pass GAS.
- Ruled out: A closed or dormant path: the guards above. A validator can pause (line 129); the owner 0x734eedad, a contract at the block, unpauses (line 133) and alone can trigger a mass exit (line 147).
- Ruled out: Code not in use here: the cited transaction is sent to this proxy, and its request is stored here as Withdrawable at the block.
- Ruled out: Another signed step in tx 0x1ab9e287: a direct withdrawRequest call (selector 0xe7547ae2); only the validators' signatures are checked, and its sender is none of the signers.
- Ruled out: Holdings: 0 of the cited token and 100,000,000 units of token 0x2b591e99 at the block; deposits are burned and withdrawals minted through tokenMinter 0xfea65e54. The card does not claim it holds nothing; whose money stays empty.
- Ruled out: The validators' migration notice (a validator whose account takes real code stops counting): a separate issue, not folded in.

### Questions

- No replay is in this row's dossier. Please add the today, eip8151 and eip8151_more_gas runs of tx 0x1ab9e2871e42b72672855f672c1f92826e71e3b55276b36c22219dea04a8173d, to show that it fails as sent and succeeds with more gas, and the extra gas it used. Until then the card rests on the transaction's own figures and on the code forwarding all gas.
- How many of its 11 signatures match only on the plain hash? A replay or trace shows it, and sets its recoveries between 11 and 22.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
