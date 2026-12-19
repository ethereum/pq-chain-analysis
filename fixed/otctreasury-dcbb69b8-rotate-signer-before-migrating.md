---
id: otctreasury-dcbb69b8-rotate-signer-before-migrating
format: 2
title: Claim signer must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop if the verifier's account takes real code; the owner can set a new verifier first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdcbb69b85d174d466dec98da93ab30fba160708b'
  name: OtcTreasury
  code: verified
  code_url: https://etherscan.io/address/0xdcbb69b85d174d466dec98da93ab30fba160708b#code
  copies: 12
  family: fadfeead5236f4194006cb00f11b3449
  upgradeable: 'no'
  admin: '0x2e817052fcfbb2c875957f20d36b6432989e7664'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new verifier with setVerifier before moving the verifier's account to real code.
evidence_level: source
checks:
- id: rec
  source: '0xdcbb69b85d174d466dec98da93ab30fba160708b'
  file: contracts/standard/Contract.sol
  line: 157
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xdcbb69b85d174d466dec98da93ab30fba160708b'
  file: contracts/standard/Contract.sol
  line: 149
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: the recovered address must equal the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: wd
  source: '0xdcbb69b85d174d466dec98da93ab30fba160708b'
  file: contracts/standard/Contract.sol
  lines:
  - 183
  - 186
  has: verify(verifier, msg.sender, _amount, _message, _nonce, _signature)
  says: withdraw requires a signature of the stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: mark
  source: '0xdcbb69b85d174d466dec98da93ab30fba160708b'
  file: contracts/standard/Contract.sol
  lines:
  - 193
  - 198
  has: claimed[messageHash] = true;
  says: after the check withdraw only marks the hash claimed and emits Withdraw; no transfer follows
  for:
  - what
- id: set
  source: '0xdcbb69b85d174d466dec98da93ab30fba160708b'
  file: contracts/standard/Contract.sol
  lines:
  - 204
  - 206
  has: function setVerifier(address _verifier) external onlyOwner {
  says: the owner can replace the verifier
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xdcbb69b85d174d466dec98da93ab30fba160708b'
  fn: owner()(address)
  is: '0x2e817052fcfbb2c875957f20d36b6432989e7664'
  says: the owner that can call setVerifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: verifier
  call: '0xdcbb69b85d174d466dec98da93ab30fba160708b'
  fn: verifier()(address)
  is: '0x2e817052fcfbb2c875957f20d36b6432989e7664'
  says: the verifier is the same account as the owner
  for:
  - action
  - evidence-2
  - what
- id: ownerset
  call: '0xdcbb69b85d174d466dec98da93ab30fba160708b'
  fn: setVerifier(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x2e817052fcfbb2c875957f20d36b6432989e7664'
  is: ''
  says: a call of setVerifier from the owner succeeds at the block
  for:
  - action
  - justification
- id: badsig
  call: '0xdcbb69b85d174d466dec98da93ab30fba160708b'
  data: '0x2068e5d000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000178000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: invalid signature
  says: withdraw with a signature that does not recover the verifier reverts with invalid signature
  for:
  - evidence-1
  - what
- id: ownercode
  code: '0x2e817052fcfbb2c875957f20d36b6432989e7664'
  is: empty
  says: the owner and verifier account has no code at the block
  for:
  - evidence-2
- id: paused
  call: '0xdcbb69b85d174d466dec98da93ab30fba160708b'
  fn: paused()(bool)
  is: 'false'
  says: claims are not paused
  for:
  - evidence-2
  - what
- id: token
  call: '0xdcbb69b85d174d466dec98da93ab30fba160708b'
  fn: token()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no deposit token is set
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdcbb69b85d174d466dec98da93ab30fba160708b'
  is: '0'
  says: the contract holds no ETH
  for:
  - evidence-2
- id: impl
  storage: '0xdcbb69b85d174d466dec98da93ab30fba160708b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: beacon
  storage: '0xdcbb69b85d174d466dec98da93ab30fba160708b'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 beacon slot is empty
  for:
  - upgradeable
- id: admin1967
  storage: '0xdcbb69b85d174d466dec98da93ab30fba160708b'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is empty
  for:
  - upgradeable
- id: noup
  selector: '0xdcbb69b85d174d466dec98da93ab30fba160708b'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo selector
  for:
  - upgradeable
- id: noupcall
  selector: '0xdcbb69b85d174d466dec98da93ab30fba160708b'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall selector
  for:
  - upgradeable
- id: meta
  bytecode: '0xdcbb69b85d174d466dec98da93ab30fba160708b'
  has: 56fea264697066735822122062ccefe58dc63ff4c56383680b163c74161124dfa7559d01b91a11f05942013464736f6c63430008180033
  says: the f4 byte read as DELEGATECALL sits in the metadata hash after the code's end marker
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-dcbb69b8, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OTCTreasury, a code copy of AccessControl 0x3918bfe2 (added for #3183): withdraw records a claim
    only when ecrecover returns the stored verifier, the live owner''s own key (no code), who can replace it with
    setVerifier; claims are not paused, so the path is live. Upgradeable is no (the DELEGATECALL byte is in the
    metadata hash; EIP-1967 slots empty; no upgrade selectors). Migration notice, PQ-17, INFORMATIONAL. Refuter
    agreed; no correction.'
- who: "reader-142"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (Contract.sol:177-198) needs ecrecover to return the stored verifier and only marks claimed; setVerifier is onlyOwner and succeeds from the owner; paused false: live"
  claims: "b3305f45d0ee36afc5f3b01344147aa378d26c7270f6fe926799f1d5785e384c"
- who: "skylenet:T-01a28ea4-43d4-7439-9b45-e278ee67d594, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw's ecrecover-to-verifier check, the owner's setVerifier and the nothing-held state are what the card says; its checks re-ran ok at the block."
  claims: "5abf986181df15184fd7f5a2498fc8e659f22cba15408dacb958e3084fe24b48"
related: []
---

## What happens

This contract records a payout claim only when its stored verifier signs it with ECDSA; a claim marks the message used and emits an event, and moves no tokens. Claims are open at the block. If the verifier's account takes real code, claims are refused until the owner sets a new verifier.

## Evidence

- [withdraw](https://etherscan.io/address/0xdcbb69b85d174d466dec98da93ab30fba160708b#code) accepts a claim only if ecrecover returns the stored verifier; the owner can replace it with setVerifier.
- At the [contract](https://etherscan.io/address/0xdcbb69b85d174d466dec98da93ab30fba160708b) claims are not paused, no deposit token is set and it holds no ETH; owner and verifier are one account without code.

## Reviewer notes

### Mechanism

withdraw (lines 177-198) is whenNotPaused and calls verify with the stored verifier and msg.sender. verify (138-150) hashes to, amount, message and nonce, prefixes it as an Ethereum signed message and compares recoverSigner's result with the verifier. recoverSigner (152-158) splits a 65-byte signature and calls ecrecover with all remaining gas. On a match withdraw marks the hash claimed and emits Withdraw; it transfers nothing. A zero signature reverts with invalid signature at the block. setVerifier (204-206) is onlyOwner; the owner 0x2e817052fcfbb2c875957f20d36b6432989e7664 (no code, nonce 19) is also the verifier, and a call of setVerifier from it succeeds at the block. The owner check uses msg.sender, so that account can still call setVerifier after moving to real code. Guards on the signed path at the block: paused is false (togglePause, onlyOwner, can flip it), the verifier is set, the claimed map is per hash. So the signed path is live. Upgradeability: the EIP-1967 implementation, beacon and admin slots are empty, no upgradeTo or upgradeToAndCall selector is present, and the one 0xf4 byte the tool read as DELEGATECALL lies inside the compiler metadata hash after the 0xfe terminator, not in executable code; the code is the same as the parent card's except that metadata hash.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a verifier with code: verify compares only the ecrecover result (line 149) and splitSignature requires 65 bytes (line 163).
- Ruled out: a direct path: no function marks a claim without the verifier's signature; owner functions pause, set the verifier or token, and withdraw tokens or ETH to the owner (lines 200-218).
- Ruled out: a proxy or upgrade path: EIP-1967 slots empty, no upgrade selectors, the DELEGATECALL byte is metadata; runs.tsv.gz and copies_at_block.tsv.gz list no runner of this address.
- Ruled out: a fixed gas amount or a check that breaks by itself: ecrecover is Solidity's builtin with all remaining gas (line 157).
- Ruled out: holdings: no ETH and no deposit token set; unpriced tokens it may hold were not listed, so the card does not say it holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
