---
id: afroxtoken-08130635-signer-upgrade-only
format: 2
title: AfroX token's relayed calls stop if its trusted signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, holders lose the gasless call and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x08130635368aa28b217a4dfb68e1bf8dc525621c'
  name: AfroXToken
  code: verified
  code_url: https://etherscan.io/address/0x30715f7679b3e5574fb2cc9cb4c9e5994109ed8c#code
  proxy_of: '0x30715f7679b3e5574fb2cc9cb4c9e5994109ed8c'
  copies: 2
  family: 1301338da2dd836252b0e1d4320efbb6
  upgradeable: 'yes'
  admin: '0x797b448b2b0e6f7125711634632dc737b09708d6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 18
impact: liveness
unfixed: third-party
action: Before the trusted signer's account takes real code, upgrade the token so that it trusts a new signer key.
evidence_level: source
checks:
- id: recover
  source: '0x30715f7679b3e5574fb2cc9cb4c9e5994109ed8c'
  file: AfroXToken.sol
  line: 1476
  has: if (keccak256(blob).toEthSignedMessageHash().recover(approvalData) == _trustedSigner) {
  says: a relayed call is approved only when the ECDSA signer of the request equals the stored trusted signer
  for:
  - evidence-1
  - justification
  - what
- id: signer-set
  source: '0x30715f7679b3e5574fb2cc9cb4c9e5994109ed8c'
  file: AfroXToken.sol
  lines:
  - 1440
  - 1442
  has: _trustedSigner = trustedSigner;
  says: the trusted signer is written in an initializer
  for:
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0x08130635368aa28b217a4dfb68e1bf8dc525621c'
  slot: 259
  is: '0x0000000000000000000000008be2d3052ec38fc53521c951a09c755cf670f77a'
  says: the stored trusted signer is 0x8be2d3052ec38fc53521c951a09c755cf670f77a
  for:
  - what
- id: signer-code
  code: '0x8be2d3052ec38fc53521c951a09c755cf670f77a'
  is: empty
  says: the trusted signer has no code today
  for:
  - notes
- id: init-done
  storage: '0x08130635368aa28b217a4dfb68e1bf8dc525621c'
  slot: 0
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized, so the initializers that set the signer cannot run again
  for:
  - evidence-1
  - justification
  - what
- id: init-mod
  source: '0x30715f7679b3e5574fb2cc9cb4c9e5994109ed8c'
  file: AfroXToken.sol
  line: 35
  has: require(initializing || isConstructor() || !initialized, "Contract instance has already been initialized");
  says: an initializer refuses to run once initialized
  for:
  - notes
- id: msgsender
  source: '0x30715f7679b3e5574fb2cc9cb4c9e5994109ed8c'
  file: AfroXToken.sol
  lines:
  - 1188
  - 1190
  has: return msg.sender;
  says: a call not from the hub acts for its own sender, without a signature
  for:
  - what
- id: proxy-admin
  storage: '0x08130635368aa28b217a4dfb68e1bf8dc525621c'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000797b448b2b0e6f7125711634632dc737b09708d6'
  says: the proxy's admin is 0x797b448b2b0e6f7125711634632dc737b09708d6
  for:
  - action
  - evidence-2
- id: pa-upgrade
  source: '0x797b448b2b0e6f7125711634632dc737b09708d6'
  file: ProxyAdmin.sol
  lines:
  - 479
  - 480
  has: proxy.upgradeTo(implementation);
  says: the proxy admin's owner can upgrade the proxy to new code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pa-owner
  call: '0x797b448b2b0e6f7125711634632dc737b09708d6'
  fn: owner()(address)
  is: '0x617c69250F678215f39aB00328eA9D06d77aB778'
  says: the proxy admin's owner
  for:
  - action
  - evidence-2
  - justification
- id: pa-owner-eoa
  nonce: '0x617c69250f678215f39ab00328ea9d06d77ab778'
  is: 219
  says: the owner is an account that has sent 219 transactions
  for:
  - evidence-2
- id: hub-slot
  storage: '0x08130635368aa28b217a4dfb68e1bf8dc525621c'
  slot: 258
  is: '0x000000000000000000000000d216153c06e857cd7f72665e0af1d7d82172f494'
  says: the token trusts relay hub 0xd216153c06e857cd7f72665e0af1d7d82172f494
  for:
  - what
- id: hub-bal
  call: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  fn: balanceOf(address)(uint256)
  args:
  - '0x08130635368aa28b217a4dfb68e1bf8dc525621c'
  is: 0
  says: the token has no deposit at the relay hub
  for:
  - what
- id: hub-require
  source: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  file: RelayHub.sol
  line: 1597
  has: require(maxPossibleCharge(gasLimit, gasPrice, transactionFee) <= balances[recipient], "Recipient balance
    too low");
  says: the hub relays a call only when the recipient's deposit covers its maximum charge
  for:
  - what
- id: hub-deposit
  source: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  file: RelayHub.sol
  lines:
  - 1461
  - 1465
  has: function depositFor(address target) public payable {
  says: anyone can deposit for a recipient
  for:
  - what
- id: "who-sends"
  source: "0x30715f7679b3e5574fb2cc9cb4c9e5994109ed8c"
  file: "AfroXToken.sol"
  line: 1476
  has: "if (keccak256(blob).toEthSignedMessageHash().recover(approvalData) == _trustedSigner) {"
  says: "a relayed holder's request is approved only on the trusted signer's signature, which the relay hub passes on"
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
reviews:
- who: r-08130635, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL (issue signer-upgrade-only): AfroX relayed calls need _trustedSigner, set
    only by initialize, replaceable only by a proxy upgrade; dormant (no hub deposit, anyone can depositFor); refuter
    agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: AfroX token's relayed calls stop if its trusted signer moves to real code: all 15 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card cove"
  claims: "4247cb643247b5f58bb446f1f2a9b8ce65eaff6ed10762b7fa2d1920a2ff2b85"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Trusted signer read from storage, codeless, set only in an initializer; only the ProxyAdmin owner's upgrade replaces it; gasless calls only, no hub deposit; INFORMATIONAL and third-party hold"
  claims: "4135a97b00bbb79465da08414a83d2288ae09376be113953564c67b05c0dd415"
related: []
---

## What happens

The AfroX token accepts a gasless call only when one stored signer signs it with ECDSA. If that account takes real code, gasless calls stop until an upgrade and holders can't make it vouch; direct calls keep working. The token has no deposit at the relay hub now.

## Evidence

- [acceptRelayedCall](https://etherscan.io/address/0x30715f7679b3e5574fb2cc9cb4c9e5994109ed8c#code) approves a relayed call only when the ECDSA signer equals the stored trusted signer, set once by initialize.
- The token's [proxy admin](https://etherscan.io/address/0x797b448b2b0e6f7125711634632dc737b09708d6#code), owned by 0x617c69250f678215f39ab00328ea9d06d77ab778, can upgrade the token to trust a new signer.

## Reviewer notes

### Mechanism

The relay hub 0xd216153c06e857cd7f72665e0af1d7d82172f494 (slot 258) calls acceptRelayedCall before relaying; it hashes the relay request and recovers approvalData with ECDSA (line 1476, ecrecover at line 1397) and accepts only if the result equals _trustedSigner (slot 259 = 0x8be2d3052ec38fc53521c951a09c755cf670f77a, an account with no code and nonce 0, presumed live). _trustedSigner is written only in GSNRecipientSignature.initialize (line 1442), behind the initializer modifier; slot 0 shows the proxy is initialized, so no function can rewrite it. The key can change only through an upgrade: the proxy admin 0x797b448b (a ProxyAdmin) has upgrade and upgradeAndCall for its owner, the EOA 0x617c69250f678215f39ab00328ea9d06d77ab778 (nonce 219), which is also the token's owner. Direct calls use msg.sender (_msgSender, lines 1188-1194), so only the relayed path depends on the key. The hub requires the recipient's deposit to cover the maximum charge (RelayHub line 1597); the token's deposit is 0, so the path is dormant, and anyone can reopen it with depositFor (line 1461). Amended text: holders need the key's signature and lose the gasless call when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a setter for the trusted signer: _trustedSigner is private and written only at line 1442 inside an initializer; slot 0 = 1 (initialized), so every initialize reverts.
- Ruled out: an ERC-1271 path for a signer with code: acceptRelayedCall compares the ECDSA result only (line 1476).
- Ruled out: a fixed gas amount below 6,100: the token's recovery uses the ecrecover builtin with all remaining gas; the hub gives acceptRelayedCall 50,000 gas (RelayHub line 1354), not a precompile amount.
- Ruled out: the old placement on the owner key: the recovered address is compared with _trustedSigner (slot 259), not with owner() (slot 51 = 0x617c…b778).
- Ruled out: another relay hub: setDefaultRelayHub only sets the same default hub and _upgradeRelayHub is internal and unused elsewhere.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
