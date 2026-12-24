---
id: gelatorelayforwarder-5ca448e5-signed-shortcut-lost
format: 2
title: Gelato's relay refuses sponsors whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; Gelato's side earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ca448e53e77499222741dcb6b3c959fa829daf2'
  name: GelatoRelayForwarder
  code: verified
  code_url: https://etherscan.io/address/0xc9c71ad5b81d09d7574e8235c01a4aef2354d687#code
  proxy_of: '0xc9c71ad5b81d09d7574e8235c01a4aef2354d687'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6a0a93cd6d6fb7a36bf6234ef4650bf9474e7682'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sponsors to call targets themselves once their accounts take real code, or upgrade the relay to ask
  them through ERC-1271.
evidence_level: source
checks:
- id: impl
  storage: '0x5ca448e53e77499222741dcb6b3c959fa829daf2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c9c71ad5b81d09d7574e8235c01a4aef2354d687'
  says: the proxy runs this implementation at the block
  for:
  - what
- id: recover
  source: '0xc9c71ad5b81d09d7574e8235c01a4aef2354d687'
  file: contracts/base/GelatoRelayForwarderBase.sol
  lines:
  - 51
  - 58
  has: error == ECDSA.RecoverError.NoError && recovered == _expectedSigner
  says: the signature is recovered with ECDSA and must equal the expected signer, else the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sponsor
  source: '0xc9c71ad5b81d09d7574e8235c01a4aef2354d687'
  file: contracts/GelatoRelayForwarder.sol
  lines:
  - 178
  - 182
  has: _req.sponsor
  says: the expected signer is the sponsor named in the request (the same at lines 159-163 and 168-172)
  for:
  - evidence-1
  - justification
  - what
- id: payer
  source: '0xc9c71ad5b81d09d7574e8235c01a4aef2354d687'
  file: contracts/structs/RequestTypes.sol
  line: 23
  has: Only sponsor signature is verified in order to ensure integrity of fee payments
  says: the sponsor signs because it pays the relay fee; no user signature is checked
  for:
  - what
- id: forward
  source: '0xc9c71ad5b81d09d7574e8235c01a4aef2354d687'
  file: contracts/GelatoRelayForwarder.sol
  line: 186
  has: GelatoCallUtils.safeExternalCall(_req.target, _req.data, _req.gas);
  says: after the check the relay calls the target with the request data alone
  for:
  - action
  - evidence-1
  - justification
  - what
- id: plain-call
  source: '0xc9c71ad5b81d09d7574e8235c01a4aef2354d687'
  file: contracts/gelato/GelatoCallUtils.sol
  line: 15
  has: '_dest.call{gas: _gas}(_data)'
  says: 'the target gets the data unchanged: the sponsor address is not appended'
  for:
  - action
  - evidence-1
  - justification
- id: gate
  source: '0xc9c71ad5b81d09d7574e8235c01a4aef2354d687'
  file: contracts/GelatoRelayForwarder.sol
  lines:
  - 130
  - 135
  has: external onlyGelato
  says: the signed request function accepts one sender only
  for:
  - evidence-2
  - what
  - justification

- id: gate-rule
  source: '0xc9c71ad5b81d09d7574e8235c01a4aef2354d687'
  file: contracts/GelatoRelayForwarder.sol
  line: 59
  has: require(msg.sender == gelato, "Only callable by gelato");
  says: that sender is the stored gelato address
  for:
  - evidence-2
  - what
- id: gelato
  call: '0x5ca448e53e77499222741dcb6b3c959fa829daf2'
  fn: gelato()(address)
  args: []
  is: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  says: the only allowed sender is Gelato's contract
  for:
  - evidence-2
  - what
  - justification

- id: sponsor-refused
  call: '0x5ca448e53e77499222741dcb6b3c959fa829daf2'
  data: '0xadd78af10000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000016aaa06ce56cc6251a8b813c0c9208223fd460e00000000000000000000000000000000000000000000000000000000000000180000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b676560ed69010e86805ca738783dab45143e36a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb676560ed69010e86805ca738783dab45143e36a'
  reverts_with: Only callable by gelato
  says: a sponsor that sends the signed request itself is refused
  for:
  - evidence-2
  - what
- id: checkers
  call: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  fn: checkerSigners()(address[])
  args: []
  is: []
  says: Gelato's contract has no checker signer at the block
  for:
  - what
- id: executors
  call: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  fn: executorSigners()(address[])
  args: []
  is: []
  says: Gelato's contract has no executor signer at the block
  for:
  - what
- id: exec-sigs
  source: '0x1480408655562b64cbca6e677ce7e6f810dcb682'
  file: contracts/facets/ExecWithSigsFacet.sol
  lines:
  - 161
  - 193
  has: _requireCheckerSignerSignature(
  says: execWithSigs requires a checker signer's signature before it calls a service
  for:
  - what
- id: exec-member
  source: '0x1480408655562b64cbca6e677ce7e6f810dcb682'
  file: contracts/facets/base/ExecWithSigsBase.sol
  line: 107
  has: _isCheckerSigner(checkerSigner)
  says: the recovered checker must be a registered one
  for:
  - what
- id: execwithsig
  call: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  data: '0x09c5643100000000000000000000000000000000000000000000000000000000000000000000000000000000000000005ca448e53e77499222741dcb6b3c959fa829daf200000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb676560ed69010e86805ca738783dab45143e36a'
  reverts_with: isCheckerSigner
  says: execWithSig refuses a signature that is not from a registered checker signer
  for:
  - what
- id: execwithsigfeecollector
  call: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  data: '0xe0a5e97e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000005ca448e53e77499222741dcb6b3c959fa829daf200000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000016aaa06ce56cc6251a8b813c0c9208223fd460e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb676560ed69010e86805ca738783dab45143e36a'
  reverts_with: isCheckerSigner
  says: execWithSigFeeCollector refuses a signature that is not from a registered checker signer
  for:
  - what
- id: execwithsigrelaycontext
  call: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  data: '0x0904ad7500000000000000000000000000000000000000000000000000000000000000000000000000000000000000005ca448e53e77499222741dcb6b3c959fa829daf200000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000016aaa06ce56cc6251a8b813c0c9208223fd460e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb676560ed69010e86805ca738783dab45143e36a'
  reverts_with: isCheckerSigner
  says: execWithSigRelayContext refuses a signature that is not from a registered checker signer
  for:
  - what
- id: execwithsigtrackfee
  call: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  data: '0x6193205200000000000000000000000000000000000000000000000000000000000000000000000000000000000000005ca448e53e77499222741dcb6b3c959fa829daf200000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000016aaa06ce56cc6251a8b813c0c9208223fd460e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb676560ed69010e86805ca738783dab45143e36a'
  reverts_with: isCheckerSigner
  says: execWithSigTrackFee refuses a signature that is not from a registered checker signer
  for:
  - what
- id: simulate-src
  source: '0x1480408655562b64cbca6e677ce7e6f810dcb682'
  file: contracts/facets/ExecWithSigsFacet.sol
  lines:
  - 396
  - 411
  has: if (tx.origin != address(0) || !success)
  says: the unsigned simulate function reverts for any real sender
  for:
  - notes
- id: simulate-call
  call: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  data: '0xe02651d700000000000000000000000016aaa06ce56cc6251a8b813c0c9208223fd460e0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000244b327067000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb676560ed69010e86805ca738783dab45143e36a'
  reverts: true
  says: the other facet's simulateExecWithSig reverts for a real sender, for a target call that succeeds on its
    own
  for:
  - notes
- id: facets
  call: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  fn: facetAddresses()(address[])
  args: []
  is:
  - '0xe3cfb4d857b2e9be6e58146d8ba41231bf910a7e'
  - '0x48eb9522051b107b2014a7b65f328c9cb39e0f03'
  - '0x28fc8f0c47cbd403a43f7bcf476a55a6405d613e'
  - '0x5e1adfc15b76edfb760691df1f8a9d797f27cca7'
  - '0xe0fe6d808d98799c4d4b16b6a0a163a37a7a515b'
  - '0x1480408655562b64cbca6e677ce7e6f810dcb682'
  - '0x1c410b318a26c0d6223e8f79ce8c5fd099c529d4'
  says: the seven facets of Gelato's contract; the last two hold its execution functions
  for:
  - what
- id: old-exec
  call: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xb87b0b4c'
  is: '0x0000000000000000000000000000000000000000'
  says: the function that relayed the recorded transaction is no longer served by Gelato's contract
  for:
  - what
- id: add-signer
  source: '0x5e1adfc15b76edfb760691df1f8a9d797f27cca7'
  file: contracts/facets/SignerFacet.sol
  lines:
  - 69
  - 71
  has: onlyOwner
  says: only the owner of Gelato's contract can add checker signers
  for:
  - what
- id: gelato-owner
  call: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  fn: owner()(address)
  args: []
  is: '0xed5cf41b0fd6a3c564c17ee34d9d26eafc30619b'
  says: Gelato's contract has a live owner
  for:
  - what
- id: tx
  tx: '0x1a7a4f61ff8ba40c64114b0ce142d9024dcba31210e0eefa2acc713752e20ab0'
  to: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  ok: true
  says: a signed request was relayed through Gelato's contract
  for:
  - evidence-3
- id: tx-log
  logs: '0x5ca448e53e77499222741dcb6b3c959fa829daf2'
  topic: '0x65896ccac284fcb1ee73c45d950853d73d66cd1c55f61ba945159377d1406773'
  from: 15434945
  to: 15434945
  topics:
  - '0x000000000000000000000000b676560ed69010e86805ca738783dab45143e36a'
  min: 1
  says: that block holds one forwarded request of this sponsor, logged by this relay
  for:
  - evidence-3
- id: direct
  call: '0x16aaa06ce56cc6251a8b813c0c9208223fd460e0'
  data: '0x4b327067000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeaeeeeeeeeeeeeeee'
  from: '0xb676560ed69010e86805ca738783dab45143e36a'
  is: 0x
  says: the same sponsor's direct call with the same data as in that transaction succeeds at the block
  for:
  - action
  - evidence-3
  - justification
- id: upgrade
  source: '0x5ca448e53e77499222741dcb6b3c959fa829daf2'
  file: solc_0.8/proxy/EIP173Proxy.sol
  lines:
  - 61
  - 63
  has: function upgradeTo(address newImplementation) external onlyOwner
  says: the proxy owner can replace the code
  for:
  - action
- id: owner
  call: '0x5ca448e53e77499222741dcb6b3c959fa829daf2'
  fn: owner()(address)
  args: []
  is: '0x6a0a93cd6d6fb7a36bf6234ef4650bf9474e7682'
  says: the proxy has a live owner
  for:
  - action
- id: no-1271
  bytecode: '0xc9c71ad5b81d09d7574e8235c01a4aef2354d687'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271 isValidSignature
  for:
  - action
  - what
- id: gelato-fee
  source: '0xc9c71ad5b81d09d7574e8235c01a4aef2354d687'
  file: contracts/GelatoRelayForwarder.sol
  line: 143
  has: require(_gelatoFee <= _req.maxFee, "Gelato executor over-charged");
  says: the signed request charges Gelato's relay fee up to the sponsor maxFee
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
- who: r-5ca448e5, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-188, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved to PQ-19 (signed-shortcut-lost): GelatoRelayForwarder (proxy, implementation 0xc9c71ad5) checks
    the paying sponsor''s ECDSA signature, and only Gelato''s contract 0x3caca7b4 can send that call, so a sponsor
    whose account takes real code cannot vouch in it: unfixed no-vouch under the lead''s interim rule (2026-12-21,
    15:00 UTC on #209). The sponsor can still call the target directly, so nothing is locked: INFORMATIONAL, liveness.
    Dormant at the block: Gelato''s contract has no signer set and its owner can add one. The refuter agrees; no
    corrections.'
- who: "reader-188"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. moved to PQ-19 (signed-shortcut-lost): GelatoRelayForwarder (proxy, implementation 0xc9c71ad5) checks the paying sponsor's ECDSA signature, and only Ge"
  claims: "7f44acadbf7bb344b301c314349825ae50dbd7611d18d0852a95bf4ef38503c8"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: Gelato's contract sends the request and earns the relay fee, so it can call the sponsor's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; Gelato's side earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "5780847aded23c0a07a28e615fbe1046b6013ec9aff9e0b700f1b1cb701b4cc9"

related: []
---

## What happens

Gelato's relay calls a target once the paying sponsor's ECDSA signature matches. Sponsors with real code are refused; EIP-7702 delegations still work. Gelato's contract earns the fee and can call the signer's wallet first. That contract has no signers now, so relaying is dormant.

## Evidence

- [forwardRequestGasTankFee](https://etherscan.io/address/0xc9c71ad5b81d09d7574e8235c01a4aef2354d687#code) requires the ECDSA signer to equal the sponsor, then passes the target only the request data.
- [The relay](https://etherscan.io/address/0x5ca448e53e77499222741dcb6b3c959fa829daf2#readProxyContract) names Gelato's contract as its sender and reverts when a sponsor sends the request itself.
- [A past transaction](https://etherscan.io/tx/0x1a7a4f61ff8ba40c64114b0ce142d9024dcba31210e0eefa2acc713752e20ab0) relayed a sponsor's signed request; the same call sent directly by that sponsor also succeeds.

## Reviewer notes

### Mechanism

The address is an EIP-173 proxy whose implementation is GelatoRelayForwarder. forwardRequestGasTankFee (130-209) is onlyGelato (58-61; immutable gelato, Gelato's diamond 0x3caca7b4). All three branches call _verifyForwardRequestSignature with _req.sponsor as the expected signer; it uses ECDSA.tryRecover and reverts unless the result equals the sponsor (base 51-58). The relay then calls the target with the data unchanged and logs the fee for the sponsor. A sponsor with real code recovers nothing and is refused. Gelato's contract sends the call and its side earns the relay fee it charges (the signed request charges _gelatoFee up to the sponsor maxFee (check gelato-fee)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. The sponsor can call the target itself and pay the gas. The path is dormant at the block: every execution function of the diamond needs a registered checker signer and the list is empty. The diamond's owner can add one, so the path is not closed. forwardCallSyncFee (102-127), also onlyGelato, relays without any signature when the target pays the fee.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for sponsors with code: tryRecover only, and the selector is absent from the implementation.
- Ruled out: Entry or registration (the old root issue): the signature authorises one relayed call and its fee and registers nobody; the same target call is open without it.
- Ruled out: A target that accepts only this relay as its caller has no direct path for the sponsor. The code neither requires nor names such a target; the target of the recorded transaction accepts a direct call.
- Ruled out: A path closed for good: the owner of Gelato's contract can add signers, and this proxy's owner can upgrade it.
- Ruled out: Unsigned execution through the diamond's simulate functions: in one facet the source reverts for any real sender, and the other facet's simulateExecWithSig reverts when called by one.
- Ruled out: A rated issue: the recovery has no fixed gas amount, and the signature is checked in the call that uses it.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
