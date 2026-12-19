---
id: minimalforwarder-28bbbfd8-signed-shortcut-lost
format: 2
title: This forwarder stops relaying for users whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a user who moves its account to real code loses relaying; a direct call to the target still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28bbbfd8217407f443d83227daee65e93b51ba6d'
  name: MinimalForwarder
  code: verified
  code_url: https://etherscan.io/address/0x28bbbfd8217407f443d83227daee65e93b51ba6d#code
  copies: 2
  family: 4ff3dea9382efb50af36ea7e570b7166
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users that relayed requests stop once their account takes real code; a direct call to the target still
  works.
evidence_level: source
checks:
- id: code
  code: '0x28bbbfd8217407f443d83227daee65e93b51ba6d'
  is: contract
  bytes: 2636
  says: the address holds the forwarder's 2,636 bytes of runtime code
  for:
  - notes
- id: impl-slot
  storage: '0x28bbbfd8217407f443d83227daee65e93b51ba6d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: beacon-slot
  storage: '0x28bbbfd8217407f443d83227daee65e93b51ba6d'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the beacon implementation slot is empty
  for:
  - notes
- id: recover
  source: '0x28bbbfd8217407f443d83227daee65e93b51ba6d'
  file: '@openzeppelin/contracts/metatx/MinimalForwarder.sol'
  lines:
  - 41
  - 43
  has: ).recover(signature);
  says: verify hashes the EIP-712 request and recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x28bbbfd8217407f443d83227daee65e93b51ba6d'
  file: '@openzeppelin/contracts/metatx/MinimalForwarder.sol'
  line: 44
  has: return _nonces[req.from] == req.nonce && signer == req.from;
  says: verify requires the recovered signer to equal the request's sender and the nonce to match
  for:
  - action
  - evidence-1
  - justification
  - what
- id: execute
  source: '0x28bbbfd8217407f443d83227daee65e93b51ba6d'
  file: '@openzeppelin/contracts/metatx/MinimalForwarder.sol'
  lines:
  - 47
  - 53
  has: require(verify(req, signature),
  says: execute reverts unless verify accepts the signature, then advances the sender's nonce
  for:
  - what
- id: append
  source: '0x28bbbfd8217407f443d83227daee65e93b51ba6d'
  file: '@openzeppelin/contracts/metatx/MinimalForwarder.sol'
  lines:
  - 55
  - 57
  has: abi.encodePacked(req.data, req.from)
  says: execute calls the target with the request's data and appends the sender's address
  for:
  - action
  - justification
  - what
- id: comment
  source: '0x28bbbfd8217407f443d83227daee65e93b51ba6d'
  file: '@openzeppelin/contracts/metatx/MinimalForwarder.sol'
  line: 10
  has: to be used together with an ERC2771 compatible contract
  says: the forwarder is meant for ERC-2771 compatible target contracts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: construct
  source: '0x28bbbfd8217407f443d83227daee65e93b51ba6d'
  file: '@openzeppelin/contracts/metatx/MinimalForwarder.sol'
  line: 34
  has: constructor() EIP712("MinimalForwarder", "0.0.1") {}
  says: the constructor only sets the EIP-712 domain; there is no initialization step
  for:
  - notes
- id: base
  source: '0x28bbbfd8217407f443d83227daee65e93b51ba6d'
  file: '@openzeppelin/contracts/metatx/MinimalForwarder.sol'
  line: 17
  has: contract MinimalForwarder is EIP712 {
  says: the contract inherits only EIP712, with no owner, pause or upgrade logic
  for:
  - evidence-3
- id: ecr
  source: '0x28bbbfd8217407f443d83227daee65e93b51ba6d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - what
- id: empty
  source: '0x28bbbfd8217407f443d83227daee65e93b51ba6d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 152
  - 155
  has: if (signer == address(0)) {
  says: a recovery that returns no address is reported as an invalid signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: throw
  source: '0x28bbbfd8217407f443d83227daee65e93b51ba6d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid or empty recovery reverts the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x28bbbfd8217407f443d83227daee65e93b51ba6d'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no1271-old
  bytecode: '0x28bbbfd8217407f443d83227daee65e93b51ba6d'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - evidence-2
  - what
- id: noowner
  selector: '0x28bbbfd8217407f443d83227daee65e93b51ba6d'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - evidence-3
- id: noupgrade
  selector: '0x28bbbfd8217407f443d83227daee65e93b51ba6d'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - evidence-3
- id: nopause
  selector: '0x28bbbfd8217407f443d83227daee65e93b51ba6d'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - evidence-3
- id: direct
  ref: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/49c0e4370d0cc50ea6090709e3835a3091e33ee2/contracts/metatx/ERC2771Context.sol
  says: OpenZeppelin's ERC-2771 context returns the caller itself for a caller other than the trusted forwarder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x28bbbfd8217407f443d83227daee65e93b51ba6d'
  is: 0
  says: the forwarder holds no ETH at the block
  for:
  - evidence-3
- id: getnonce
  call: '0x28bbbfd8217407f443d83227daee65e93b51ba6d'
  fn: getNonce(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  is: 0
  says: a sender's nonce starts at 0, so a new request is open
  for:
  - notes
- id: verify-call
  call: '0x28bbbfd8217407f443d83227daee65e93b51ba6d'
  fn: verify((address,address,uint256,uint256,uint256,bytes),bytes)(bool)
  args:
  - - '0x32de53e8cc6ecf59e7764531aa0ba5207e651898'
    - '0xca11bde05977b3631167028862be2a173976ca11'
    - 0
    - 100000
    - 0
    - '0x4d2301cc00000000000000000000000032de53e8cc6ecf59e7764531aa0ba5207e651898'
  - '0xa65965374ba5657f84f1b67294f0f839d5a97fc77903e53b6d9efe806f3960f3684d14bb6dccee4ea79e286ec87b4e04472b13bdcdb98e67a8077818bc9e0fbe1b'
  is: true
  says: a valid ECDSA request from an account without code verifies true at the block
  for:
  - what
- id: execute-call
  call: '0x28bbbfd8217407f443d83227daee65e93b51ba6d'
  fn: execute((address,address,uint256,uint256,uint256,bytes),bytes)(bool,bytes)
  args:
  - - '0x32de53e8cc6ecf59e7764531aa0ba5207e651898'
    - '0xca11bde05977b3631167028862be2a173976ca11'
    - 0
    - 100000
    - 0
    - '0x4d2301cc00000000000000000000000032de53e8cc6ecf59e7764531aa0ba5207e651898'
  - '0xa65965374ba5657f84f1b67294f0f839d5a97fc77903e53b6d9efe806f3960f3684d14bb6dccee4ea79e286ec87b4e04472b13bdcdb98e67a8077818bc9e0fbe1b'
  from: '0x000000000000000000000000000000000000dead'
  is:
  - true
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: execute relays the call to the target and returns the target's answer at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-28bbbfd8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MinimalForwarder at 0x28bbbfd8217407f443d83227daee65e93b51ba6d: standalone OpenZeppelin 4.8.0
    MinimalForwarder (2,636 bytes, no proxy, no owner/pause/upgrade). verify recovers the EIP-712 ForwardRequest
    signer with ECDSA/ecrecover and requires signer == req.from (MinimalForwarder.sol lines 41-44); execute requires
    verify and relays req.to.call with req.from appended (lines 52-57). No ERC-1271 selector exists, and the recovery
    forwards all gas. A sender whose account takes real code loses the relayed path; an EIP-7702 delegation keeps
    working, and a direct call to the target is attributed to the sender. LOW -> INFORMATIONAL PQ-19, liveness.
    The address holds 0 ETH and has no owner or upgrade path. Open question: which contracts trust this forwarder
    as their ERC-2771 forwarder, and whether it has ever been called (needs logs; the dossier has no scan or use
    leads), so the card stays a candidate. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: verify recovers the EIP-712 signer with ECDSA and requires signer == req.from and matching nonce, execute relays the call, no ERC-1271 selector exists, and the forwarder holds no ETH with no owner/pause/upgrade. The open question keeps the card a candidate."
  claims: "e274de3aba6ea9d7df9d789f62dbe2408fa2e893842a0ef5bb8c2c965db9eb3d"
related: []
---

## What happens

The forwarder relays a signed request to a target; it recovers the signer with ECDSA, requires it to equal the sender, and has no ERC-1271 check. A sender whose account takes real code can no longer be relayed; an EIP-7702 delegation keeps working. The sender can still call the target directly.

## Evidence

- The [forwarder](https://etherscan.io/address/0x28bbbfd8217407f443d83227daee65e93b51ba6d#code) recovers the request's signer with ECDSA, requires it to equal the sender, and rejects an empty recovery.
- The [forwarder](https://etherscan.io/address/0x28bbbfd8217407f443d83227daee65e93b51ba6d#code) has no ERC-1271 path, and an [ERC-2771 target](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/49c0e4370d0cc50ea6090709e3835a3091e33ee2/contracts/metatx/ERC2771Context.sol) treats a direct caller as the sender.
- The [forwarder](https://etherscan.io/address/0x28bbbfd8217407f443d83227daee65e93b51ba6d) holds no ETH and has no owner, pause or upgrade function.

## Reviewer notes

### Mechanism

MinimalForwarder is a standalone ERC-2771 forwarder (OpenZeppelin 4.8.0) with no owner, pause or upgrade. verify (MinimalForwarder.sol 40-45) hashes the EIP-712 request and calls ECDSA.recover (ECDSA.sol 88-92), which calls ecrecover (line 152) and treats a zero address as invalid, reverting with "ECDSA: invalid signature" (lines 26-27, 153-154); it returns true only when _nonces[req.from] == req.nonce and the recovered signer equals req.from. execute (47-72) requires verify, advances the nonce, and calls req.to with req.data and req.from appended (55-57). Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA.recover reverts and the request is not relayed; a 7702 delegation still recovers. Neither isValidSignature selector is in the code. The forwarder holds no funds and keeps only nonces; ERC2771Context._msgSender (OpenZeppelin 49c0e437) returns the caller itself for any caller other than the trusted forwarder, so the user keeps the same act by calling the target directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code; verify only calls ECDSA.recover.
- Ruled out: Unused implementation: EIP-1967 implementation and beacon slots are empty; the code is not a clone, has no delegatecall or upgrade, and needs no initialization.
- Ruled out: Key state: the recovered address is compared with req.from, the sender in the request, not a stored key.
- Ruled out: Setter: owner(), pause() and upgradeTo(address) are absent; the contract inherits only EIP712.
- Ruled out: Closed path: execute is public and payable with only the verify require; a nonce starts at 0, and a signed verify and execute call pass at the block.
- Ruled out: Direct call: the forwarder only relays and appends the sender's address for an ERC-2771 target; ERC2771Context returns the caller itself for other callers.
- Ruled out: Rechecked later: verify runs in the same call that forwards the request, so this is a notice, not a later re-check.
- Ruled out: Breaks by itself: ECDSA.recover calls ecrecover with all remaining gas; the dossier records no replay.
- Ruled out: Wrong code: the verified MinimalForwarder code has only getNonce, verify and execute.
- Ruled out: Funds: the forwarder holds 0 ETH and no priced tokens; execute forwards req.value and keeps no user balance.
- Ruled out: Copies: the row lists a second address running the same code; this card reads this address alone.

### Questions

- Which contracts trust this forwarder as their ERC-2771 forwarder, and has it ever been called? The forwarder emits no event and the row's dossier holds no scan or use leads, so a transaction or log read over its life is needed; the code itself is callable by anyone and needs no initialization.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
