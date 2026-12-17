---
id: lendingnft-04c9a12b-rotate-signer-before-migrating
format: 2
title: Order payment and claims need a stored verifier's ECDSA signature
status: candidate
severity: INFORMATIONAL
justification: The verifier is matched by its recovered address; setAddressVerify carries onlyOperator.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04c9a12b3c52b492cdcba678b14ae8ae94065e1a'
  name: LendingNFT
  code: verified
  code_url: https://etherscan.io/address/0x04c9a12b3c52b492cdcba678b14ae8ae94065e1a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have an account holding the OPERATOR role call setAddressVerify with a new verifier before the current one
  takes real code.
evidence_level: source
checks:
- id: name
  source: '0x04c9a12b3c52b492cdcba678b14ae8ae94065e1a'
  file: contracts/LendingNFT.sol
  line: 17
  has: contract LendingNFT is
  says: the contract is named LendingNFT
  for:
  - name
- id: pay-head
  source: '0x04c9a12b3c52b492cdcba678b14ae8ae94065e1a'
  file: contracts/LendingNFT.sol
  line: 117
  has: function paymentOrder(
  says: paymentOrder is declared here
  for:
  - notes
- id: rew-head
  source: '0x04c9a12b3c52b492cdcba678b14ae8ae94065e1a'
  file: contracts/LendingNFT.sol
  line: 153
  has: function lenderRewardClaim(
  says: lenderRewardClaim is declared here
  for:
  - notes
- id: nft-head
  source: '0x04c9a12b3c52b492cdcba678b14ae8ae94065e1a'
  file: contracts/LendingNFT.sol
  line: 182
  has: function lenderClaimNFT(
  says: lenderClaimNFT is declared here
  for:
  - notes
- id: pay-call
  source: '0x04c9a12b3c52b492cdcba678b14ae8ae94065e1a'
  file: contracts/LendingNFT.sol
  line: 134
  has: require(verifySignature(_nftId, _nftType, _signature, _orderUUid, info.adminVerify,
  says: paymentOrder requires verifySignature with info.adminVerify
  for:
  - what
- id: rew-call
  source: '0x04c9a12b3c52b492cdcba678b14ae8ae94065e1a'
  file: contracts/LendingNFT.sol
  line: 167
  has: require(verifySignature(_nftId, _nftType, _signature, _orderUUid, info.adminVerify,
  says: lenderRewardClaim requires verifySignature with info.adminVerify
  for:
  - what
- id: nft-call
  source: '0x04c9a12b3c52b492cdcba678b14ae8ae94065e1a'
  file: contracts/LendingNFT.sol
  line: 196
  has: require(verifySignature(_nftId, _nftType, _signature, _orderUUid, info.adminVerify,
  says: lenderClaimNFT requires verifySignature with info.adminVerify
  for:
  - what
- id: vs-head
  source: '0x04c9a12b3c52b492cdcba678b14ae8ae94065e1a'
  file: contracts/LendingNFT.sol
  line: 219
  has: function verifySignature(
  says: verifySignature is declared here
  for:
  - what
- id: vs-whole
  source: '0x04c9a12b3c52b492cdcba678b14ae8ae94065e1a'
  file: contracts/LendingNFT.sol
  lines:
  - 219
  - 231
  has: return recover == verifier;
  says: the whole body of verifySignature
  for:
  - notes
- id: recover
  source: '0x04c9a12b3c52b492cdcba678b14ae8ae94065e1a'
  file: contracts/LendingNFT.sol
  line: 229
  has: address recover = hashValue.toEthSignedMessageHash().recover(signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x04c9a12b3c52b492cdcba678b14ae8ae94065e1a'
  file: contracts/LendingNFT.sol
  line: 230
  has: return recover == verifier;
  says: the recovered address is compared with the verifier argument
  for:
  - evidence-1
  - justification
  - what
- id: getinfo
  source: '0x04c9a12b3c52b492cdcba678b14ae8ae94065e1a'
  file: contracts/LendingNFT.sol
  line: 125
  has: LendingStorage.StorageInfor memory info = _storageAddress.getInfor();
  says: paymentOrder reads info from the storage contract
  for:
  - what
- id: slot2
  storage: '0x04c9a12b3c52b492cdcba678b14ae8ae94065e1a'
  slot: '0x2'
  is: '0x0000000000000085bb70ed5834d7a7aca610a47ed0242e157fa43d0000003c00'
  says: slot 2 packs the storage contract address 0x85bb70ed5834d7a7aca610a47ed0242e157fa43d with timeADay and the
    paused flag
  for:
  - what
- id: info-ver
  source: '0x85bb70ed5834d7a7aca610a47ed0242e157fa43d'
  file: contracts/LendingStorage.sol
  line: 220
  has: 'adminVerify: _verifier,'
  says: getInfor returns _verifier as adminVerify
  for:
  - what
- id: ver-decl
  source: '0x85bb70ed5834d7a7aca610a47ed0242e157fa43d'
  file: contracts/LendingStorage.sol
  line: 54
  has: address public _verifier;
  says: _verifier is a public address
  for:
  - notes
- id: set
  source: '0x85bb70ed5834d7a7aca610a47ed0242e157fa43d'
  file: contracts/LendingStorage.sol
  line: 129
  has: function setAddressVerify(address _address) external onlyOperator
  says: setAddressVerify carries onlyOperator
  for:
  - action
  - justification
- id: op-mod
  source: '0x85bb70ed5834d7a7aca610a47ed0242e157fa43d'
  file: contracts/LendingStorage.sol
  line: 75
  has: require(hasRole(OPERATOR, msg.sender), "Restricted to OPERATOR.");
  says: onlyOperator requires the OPERATOR role
  for:
  - action
  - justification
- id: ver
  call: '0x85bb70ed5834d7a7aca610a47ed0242e157fa43d'
  fn: _verifier()(address)
  is: '0x99050DC5C48BC8A9188Bc82F77d3A002E318D8Eb'
  says: _verifier reads this address
  for:
  - evidence-2
  - what
- id: ver-code
  code: '0x99050dc5c48bc8a9188bc82f77d3a002e318d8eb'
  is: empty
  says: the verifier has no code
  for:
  - evidence-2
  - what
- id: ver-nonce
  nonce: '0x99050dc5c48bc8a9188bc82f77d3a002e318d8eb'
  is: 0
  says: the verifier has sent no transaction
  for:
  - evidence-2
  - what
- id: pause-n
  call: '0x04c9a12b3c52b492cdcba678b14ae8ae94065e1a'
  fn: paused()(bool)
  is: false
  says: paused() reads false on the market contract
  for:
  - what
- id: pause-s
  call: '0x85bb70ed5834d7a7aca610a47ed0242e157fa43d'
  fn: paused()(bool)
  is: false
  says: paused() reads false on the storage contract
  for:
  - what
- id: market
  call: '0x85bb70ed5834d7a7aca610a47ed0242e157fa43d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x23acc66832ff38a7ce3c1caf89922410f4374ba8fd897ffa98f088747997bc6d'
  - '0x04c9a12b3c52b492cdcba678b14ae8ae94065e1a'
  is: true
  says: the market contract holds the market role on the storage contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x04c9a12b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The verifier is matched by its recovered address; setAddressVerify carries
    onlyOperator. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Three verifySignature callers compare recover==verifier; verifier codeless, nonce 0, paused false, setter onlyOperator: all read."
  claims: "8a81ee65eeec657fdf6a71eac516f35684578168ee9464852f3d454810dcac3d"
related: []
---

## What happens

Three functions call verifySignature, which compares the recovered ECDSA address with the verifier held in a storage contract. That verifier is an address with no code that has sent no transaction. paused() reads false on both contracts.

## Evidence

- [verifySignature](https://etherscan.io/address/0x04c9a12b3c52b492cdcba678b14ae8ae94065e1a#code) compares the recovered address with the verifier argument.
- [The verifier](https://etherscan.io/address/0x99050dc5c48bc8a9188bc82f77d3a002e318d8eb) has no code and nonce 0.

## Reviewer notes

### Mechanism

Checks pay-head, rew-head and nft-head give the three function headers; pay-call, rew-call and nft-call give their verifySignature calls. Checks vs-head, vs-whole, recover and cmp show the recovered address compared with the verifier argument. Checks getinfo, info-ver, ver-decl and slot2 tie that argument to the storage contract's _verifier. Checks set and op-mod show the setter's guard line. Check market reads the market role true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Check vs-whole shows the whole body of verifySignature.

### Questions

- Who holds the OPERATOR role on the storage contract is not read here (role grants show only in logs).
- Whether a given call passes the order status, order id, start time and caller checks is a caller input and stored-order state, not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
