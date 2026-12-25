---
id: liability-570205e1-fixed-signer
format: 2
title: 'Robonomics liability: promisor must sign the result before taking real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a promisor with real code; the provider who sends it is paid in XRT, so it calls that wallet first.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x570205e1972e919eb27a14421f0a4bcabf8903c2'
  name: Liability
  project: robonomics
  code: verified
  code_url: https://etherscan.io/address/0x2d6173edbdc4260f61389b9a191dfa9a275c7853#code
  proxy_of: '0x2d6173edbdc4260f61389b9a191dfa9a275c7853'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Sign the result and have the lighthouse finalize this liability before moving the promisor account to real
  code.
evidence_level: source
checks:
- id: fwd-code
  code: '0x570205e1972e919eb27a14421f0a4bcabf8903c2'
  is: contract
  bytes: 49
  says: this address is a 49-byte forwarder contract
  for:
  - upgradeable
- id: fwd
  bytecode: '0x570205e1972e919eb27a14421f0a4bcabf8903c2'
  has: 732d6173edbdc4260f61389b9a191dfa9a275c78535af4
  says: every call is delegated to the Liability code at 0x2d6173ed
  for:
  - proxy_of
  - upgradeable
- id: impl
  call: '0x7e384ad1fe06747594a6102ee5b377b273dc1225'
  fn: liabilityCode()(address)
  is: '0x2d6173edbdc4260f61389b9a191dfa9a275c7853'
  says: the factory's liability template is 0x2d6173ed, the code the forwarder delegates to
  for:
  - proxy_of
- id: name
  source: '0x2d6173edbdc4260f61389b9a191dfa9a275c7853'
  file: Liability.sol
  line: 962
  has: contract Liability is ILiability {
  says: the code that runs is the Robonomics Liability contract
  for:
  - evidence-1
  - name
- id: team
  source: '0x7e384ad1fe06747594a6102ee5b377b273dc1225'
  file: Factory.sol
  line: 1292
  has: '@title Robonomics liability factory interface'
  says: the verified source of the factory names Robonomics
  for:
  - project
- id: offer
  source: '0x2d6173edbdc4260f61389b9a191dfa9a275c7853'
  file: Liability.sol
  lines:
  - 1072
  - 1075
  has: promisor = offerHash .toEthSignedMessageHash() .recover(_signature); require(promisor == _sender);
  says: offer recovers the promisor from the offer signature, stores it and requires it to equal the sender
  for:
  - what
- id: offer-factory
  source: '0x2d6173edbdc4260f61389b9a191dfa9a275c7853'
  file: Liability.sol
  line: 1048
  has: require(msg.sender == factory);
  says: only the factory can call offer, which stores the promisor
  for:
  - what
- id: create-clone
  source: '0x7e384ad1fe06747594a6102ee5b377b273dc1225'
  file: Factory.sol
  line: 1991
  has: liability = ILiability(liabilityCode.proxy());
  says: the factory creates each liability as a proxy of the Liability code
  for:
  - what
- id: create-offer
  source: '0x7e384ad1fe06747594a6102ee5b377b273dc1225'
  file: Factory.sol
  lines:
  - 2003
  - 2005
  has: bytes4(0x413781d2), _offer
  says: the factory calls offer on the new liability, which stores the promisor
  for:
  - what
- id: finalize-gate
  source: '0x2d6173edbdc4260f61389b9a191dfa9a275c7853'
  file: Liability.sol
  line: 1087
  has: require(msg.sender == lighthouse);
  says: only the liability's lighthouse can call finalize
  for:
  - action
  - evidence-2
  - what
- id: finalize-ecdsa
  source: '0x2d6173edbdc4260f61389b9a191dfa9a275c7853'
  file: Liability.sol
  lines:
  - 1094
  - 1099
  has: require(resultSender == promisor);
  says: finalize recovers the result signer from the signature and requires it to equal the stored promisor when
    no validator is set
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x2d6173edbdc4260f61389b9a191dfa9a275c7853'
  file: Liability.sol
  line: 47
  has: return ecrecover(hash, v, r, s);
  says: the ECDSA library recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: validator
  call: '0x570205e1972e919eb27a14421f0a4bcabf8903c2'
  fn: validator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no validator is set at the block, so finalize checks the promisor's signature
  for:
  - evidence-1
  - what
- id: promisor
  call: '0x570205e1972e919eb27a14421f0a4bcabf8903c2'
  fn: promisor()(address)
  is: '0x2158c4f129f083bdec44fffb7784aa0e5802c45b'
  says: the stored promisor is 0x2158c4f129f083bdec44fffb7784aa0e5802c45b
  for:
  - action
  - evidence-3
  - what
- id: promisor-code
  code: '0x2158c4f129f083bdec44fffb7784aa0e5802c45b'
  is: empty
  says: the promisor account has no code at the block, so an ECDSA key controls it
  for:
  - evidence-3
  - justification
  - what
- id: promisee
  call: '0x570205e1972e919eb27a14421f0a4bcabf8903c2'
  fn: promisee()(address)
  is: '0xb74b190b22d8d78bdee070e2de929af5e25ad2e5'
  says: the stored promisee is 0xb74b190b22d8d78bdee070e2de929af5e25ad2e5
  for:
  - notes
- id: isfinal
  call: '0x570205e1972e919eb27a14421f0a4bcabf8903c2'
  fn: isFinalized()(bool)
  is: 'false'
  says: the liability is not finalized at the block
  for:
  - evidence-2
  - what
- id: cost
  call: '0x570205e1972e919eb27a14421f0a4bcabf8903c2'
  fn: cost()(uint256)
  is: '0'
  says: the cost is zero
  for:
  - evidence-2
  - what
- id: token
  call: '0x570205e1972e919eb27a14421f0a4bcabf8903c2'
  fn: token()(address)
  is: '0x7de91b204c1c737bcee6f000aaa6569cf7061cb7'
  says: the payment token is XRT at 0x7de91b204c1c737bcee6f000aaa6569cf7061cb7
  for:
  - notes
- id: xrt
  call: '0x7de91b204c1c737bcee6f000aaa6569cf7061cb7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x570205e1972e919eb27a14421f0a4bcabf8903c2'
  is: '0'
  says: the liability holds no XRT
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x570205e1972e919eb27a14421f0a4bcabf8903c2'
  is: '0'
  says: the liability holds no ETH
  for:
  - evidence-2
- id: pay
  source: '0x2d6173edbdc4260f61389b9a191dfa9a275c7853'
  file: Liability.sol
  lines:
  - 1108
  - 1109
  has: 'ERC20(token).safeTransfer(isSuccess ? promisor : promisee, cost);'
  says: finalize pays the cost to the promisor or the promisee only when cost is above zero
  for:
  - what
- id: lighthouse
  call: '0x570205e1972e919eb27a14421f0a4bcabf8903c2'
  fn: lighthouse()(address)
  is: '0xd40ac7f1e5401e03d00f5aec1779d8e5af4cf9f1'
  says: the liability's lighthouse is 0xd40ac7f1e5401e03d00f5aec1779d8e5af4cf9f1
  for:
  - action
  - evidence-2
  - what
- id: factory-getter
  call: '0x570205e1972e919eb27a14421f0a4bcabf8903c2'
  fn: factory()(address)
  is: '0x7e384ad1fe06747594a6102ee5b377b273dc1225'
  says: the factory stored at the liability is 0x7e384ad1fe06747594a6102ee5b377b273dc1225
  for:
  - notes
- id: lh-fwd
  bytecode: '0xd40ac7f1e5401e03d00f5aec1779d8e5af4cf9f1'
  has: 73cbc55e9c707ca6c954179efe90292058e62d63c75af4
  says: the lighthouse at 0xd40ac7f1 delegates every call to the Lighthouse code at 0xcbc55e9c
  for:
  - notes
- id: lh-impl
  call: '0x7e384ad1fe06747594a6102ee5b377b273dc1225'
  fn: lighthouseCode()(address)
  is: '0xcbc55e9c707ca6c954179efe90292058e62d63c7'
  says: the factory's lighthouse template is 0xcbc55e9c, the code the lighthouse delegates to
  for:
  - notes
- id: lh-fin
  source: '0xcbc55e9c707ca6c954179efe90292058e62d63c7'
  file: Lighthouse.sol
  lines:
  - 1019
  - 1036
  has: require(liability.finalize(_result, _success, _signature));
  says: the lighthouse's finalizeLiability calls finalize on the liability
  for:
  - action
  - what
- id: lh-keepalive
  source: '0xcbc55e9c707ca6c954179efe90292058e62d63c7'
  file: Lighthouse.sol
  lines:
  - 944
  - 953
  has: marker = indexOf[msg.sender];
  says: after the timeout the caller's provider index sets the marker and quota
  for:
  - what
- id: lh-caller
  source: '0xcbc55e9c707ca6c954179efe90292058e62d63c7'
  file: Lighthouse.sol
  line: 972
  has: require(msg.sender == providers[marker - 1]);
  says: only the provider at the marker can call finalizeLiability
  for:
  - what
- id: lh-gas
  source: '0xcbc55e9c707ca6c954179efe90292058e62d63c7'
  file: Lighthouse.sol
  line: 1035
  has: require(factory.gasConsumedOf(_liability) > 0);
  says: finalizeLiability requires the factory to have recorded gas for the liability
  for:
  - what
- id: gas
  call: '0x7e384ad1fe06747594a6102ee5b377b273dc1225'
  fn: gasConsumedOf(address)(uint256)
  args:
  - '0x570205e1972e919eb27a14421f0a4bcabf8903c2'
  is: '795282'
  says: the factory recorded 795,282 gas for this liability
  for:
  - what
- id: islh
  call: '0x7e384ad1fe06747594a6102ee5b377b273dc1225'
  fn: isLighthouse(address)(bool)
  args:
  - '0xd40ac7f1e5401e03d00f5aec1779d8e5af4cf9f1'
  is: 'true'
  says: the factory lists the liability's lighthouse as registered
  for:
  - what
- id: providers
  call: '0xd40ac7f1e5401e03d00f5aec1779d8e5af4cf9f1'
  fn: providersLength()(uint256)
  is: '1'
  says: the lighthouse has one provider
  for:
  - what
- id: provider0
  call: '0xd40ac7f1e5401e03d00f5aec1779d8e5af4cf9f1'
  fn: providers(uint256)(address)
  args:
  - 0
  is: '0x420029e64f849aa3de300d2ad86075ad32f01680'
  says: the lighthouse's only provider is 0x420029e64f849aa3de300d2ad86075ad32f01680, which can call finalizeLiability
  for:
  - evidence-3
  - justification
  - what
- id: provider-index
  call: '0xd40ac7f1e5401e03d00f5aec1779d8e5af4cf9f1'
  fn: indexOf(address)(uint256)
  args:
  - '0x420029e64f849aa3de300d2ad86075ad32f01680'
  is: '1'
  says: the provider's index is 1
  for:
  - what
- id: provider-quota
  call: '0xd40ac7f1e5401e03d00f5aec1779d8e5af4cf9f1'
  fn: quotaOf(address)(uint256)
  args:
  - '0x420029e64f849aa3de300d2ad86075ad32f01680'
  is: '1'
  says: the provider's quota is 1
  for:
  - what
- id: marker
  call: '0xd40ac7f1e5401e03d00f5aec1779d8e5af4cf9f1'
  fn: marker()(uint256)
  is: '1'
  says: the marker is 1 at the block
  for:
  - what
- id: quota
  call: '0xd40ac7f1e5401e03d00f5aec1779d8e5af4cf9f1'
  fn: quota()(uint256)
  is: '1'
  says: the stored quota is 1 at the block
  for:
  - notes
- id: timeout
  call: '0xd40ac7f1e5401e03d00f5aec1779d8e5af4cf9f1'
  fn: timeoutInBlocks()(uint256)
  is: '50'
  says: the provider timeout is 50 blocks
  for:
  - what
- id: keepalive
  call: '0xd40ac7f1e5401e03d00f5aec1779d8e5af4cf9f1'
  fn: keepAliveBlock()(uint256)
  is: '13171593'
  says: the last provider transaction was at block 13,171,593, so the timeout has passed
  for:
  - what
- id: promisor-index
  call: '0xd40ac7f1e5401e03d00f5aec1779d8e5af4cf9f1'
  fn: indexOf(address)(uint256)
  args:
  - '0x2158c4f129f083bdec44fffb7784aa0e5802c45b'
  is: '0'
  says: the promisor is not a provider of the lighthouse
  for:
  - evidence-3
  - justification
  - what
- id: promisor-stake
  call: '0xd40ac7f1e5401e03d00f5aec1779d8e5af4cf9f1'
  fn: stakes(address)(uint256)
  args:
  - '0x2158c4f129f083bdec44fffb7784aa0e5802c45b'
  is: '0'
  says: the promisor has no stake in the lighthouse
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless its code vouched in that transaction; EIP-7702
    delegations still recover
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x2d6173edbdc4260f61389b9a191dfa9a275c7853'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-old
  bytecode: '0x2d6173edbdc4260f61389b9a191dfa9a275c7853'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature selector
  for:
  - notes
- id: setup-once
  source: '0x2d6173edbdc4260f61389b9a191dfa9a275c7853'
  file: Liability.sol
  line: 971
  has: require(factory == address(0));
  says: setup can run only once, so the factory is fixed at creation
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x2d6173edbdc4260f61389b9a191dfa9a275c7853'
  fn: upgradeTo(address)
  absent: true
  says: the Liability code has no upgradeTo function
  for:
  - upgradeable
- id: no-upgrade2
  selector: '0x2d6173edbdc4260f61389b9a191dfa9a275c7853'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the Liability code has no upgradeToAndCall function
  for:
  - upgradeable
- id: ecrecover-gas
  bytecode: '0x2d6173edbdc4260f61389b9a191dfa9a275c7853'
  has: 60019260a0808401939192601f1981019281900390910190855afa15
  says: the recovery calls precompile 1 with GAS, forwarding all remaining gas
  for:
  - notes
- id: "xrt-paid"
  logs: "0x7de91b204c1c737bcee6f000aaa6569cf7061cb7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x000000000000000000000000420029e64f849aa3de300d2ad86075ad32f01680"]
  from: 11999170
  to: 11999170
  min: 1
  says: "finalizing another liability minted XRT to this lighthouse's provider"
  for:
  - what
  - justification
- id: "lighthouse-tx"
  tx: "0x4f4734f2979fb422f04d0a2a17a7fa2596231f4efd0ca918c7327b4ba4e2c836"
  ok: true
  says: "that transaction, sent through the same lighthouse, succeeded"
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-570205e1, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer: the 49-byte forwarder 0x570205e1 delegates to verified Liability code 0x2d6173ed;
    offer stores the promisor and no other function writes it, so the key is fixed. finalize requires msg.sender
    == lighthouse and recovers the result signer to equal the promisor; the lighthouse''s provider 0x420029e6 sends
    it and never calls the promisor. Cost is zero and the liability is not finalized: PQ-17 INFORMATIONAL, unfixed
    no-vouch, liveness. Author and refuter agree; no reader correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: the 49-byte forwarder delegates to verified Liability code whose finalize recovers the result signer and requires it to equal the stored promisor; only the lighthouse's provider sends it and never calls the promisor; cost is zero and the promisor has no code; unfixed no-vouch fits; no other card covers this contract."
  claims: "d1f13aa3e753e0bb47f3ce62f06ff06c95bc1075e184e46aa56b10544d201458"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the lighthouse's provider sends the call and is paid XRT for it, so it calls the promisor's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The lighthouse's provider sends the call and is paid XRT for it, so by the sender ruling it can call the promisor's wallet first: covered."
  claims: "46ca37cbd05137ccf2633ec56fe89a338b1b23a95b1ff7bac24870c9ee99152c"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: lh-caller shows the lighthouse's provider sends finalize and xrt-paid shows finalizing pays it XRT, so the sender is paid for the call: covered"
  claims: "46ca37cbd05137ccf2633ec56fe89a338b1b23a95b1ff7bac24870c9ee99152c"
related: []
---

## What happens

This Robonomics liability is finalized only on its stored promisor's ECDSA signature. Its cost is zero. The lighthouse's provider sends the call and is paid XRT for it, so it loses if the signature fails and can call the promisor's wallet first, which vouches.

## Evidence

- [The Liability code](https://etherscan.io/address/0x2d6173edbdc4260f61389b9a191dfa9a275c7853#code) finalize recovers the result signer with ECDSA and requires it to equal the stored promisor.
- [This liability](https://etherscan.io/address/0x570205e1972e919eb27a14421f0a4bcabf8903c2) is not finalized, its cost is zero, and it holds no ETH or XRT; only its lighthouse can call finalize.
- [The promisor](https://etherscan.io/address/0x2158C4f129f083bdec44fFFb7784AA0E5802c45B) has no code at the block; the lighthouse's provider, not the promisor, sends the check.

## Reviewer notes

### Mechanism

This address is a 49-byte forwarder: every call is delegated to the Robonomics Liability code at 0x2d6173ed. The factory creates each liability as this proxy and calls offer, which requires msg.sender == factory and stores the recovered signer as promisor; no other function writes promisor (besides getters: setup, demand, offer, finalize; setup runs once). finalize requires msg.sender == lighthouse and !isFinalized, recovers the signer of (this, result, success) with ECDSA and, with validator zero, requires it to equal promisor; it pays cost when above zero. At the block: promisor 0x2158c4f1 (no code, nonce 0), lighthouse 0xd40ac7f1 (a Lighthouse clone to 0xcbc55e9c), validator zero, isFinalized false, cost 0, XRT balance 0, ETH 0. The lighthouse's finalizeLiability runs keepAliveTransaction and quotedTransaction, so only its provider at the marker can call it; providersLength is 1, providers[0] = 0x420029e6 (index 1, quota 1), the timeout has passed, and the factory recorded gas, so the provider can call finalize with a valid result signature. The path provider -> Lighthouse.finalizeLiability -> Liability.finalize never calls the promisor. The lighthouse's provider sends the call and is paid XRT for it, so it loses by a failure and can call the promisor's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signature-rechecked: the promisor signs the result it hands to the lighthouse and can already withhold it; cost is zero and nothing is escrowed.
- Ruled out: an ERC-1271 path for a promisor with real code: neither isValidSignature selector is in the code, and finalize compares only the ecrecover result (lines 1094-1099).
- Ruled out: a function that replaces the stored promisor: the code has only setup, demand, offer, finalize and getters; promisor is written only in offer (line 1072), which requires msg.sender == factory (line 1048), and the factory calls offer only at creation (Factory.sol lines 1991-2005); setup runs once (line 971).
- Ruled out: a fixed gas amount below the new price: the recovery calls precompile 1 with GAS (bytecode 6001...5afa15), and the dossier lists no replay for this address.
- Ruled out: a closed path: isFinalized is false, the lighthouse is registered, the factory recorded gas, and the lighthouse has one provider with quota 1, so finalize can still be called with the promisor's result signature.
- Ruled out: the promisor account already having code: it has no code at the block (nonce 0); an EIP-7702 delegation would still recover.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
