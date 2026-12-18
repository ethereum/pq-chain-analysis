---
id: rightsdeclarationforwarder-9d36b47a-signed-shortcut-lost
format: 2
title: Users whose accounts take real code lose this forwarder's relayed path
status: candidate
severity: INFORMATIONAL
justification: Only a user whose account takes real code loses relaying; an EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d36b47adb53820e187576e63cafd94a609186c3'
  name: RightsDeclarationForwarder
  code: verified
  code_url: https://etherscan.io/address/0x9d36b47adb53820e187576e63cafd94a609186c3#code
  copies: 5
  family: fe023ebed2e1ebde9fbf01a2b1687bde
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users that relayed requests stop once their account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x9d36b47adb53820e187576e63cafd94a609186c3'
  file: contracts/rights/RightsDeclarationForwarder.sol
  lines:
  - 37
  - 42
  has: ).recover(signature);
  says: verify recovers the request's signer with ECDSA over the EIP-712 typed hash
  for:
  - evidence-1
  - what
- id: match
  source: '0x9d36b47adb53820e187576e63cafd94a609186c3'
  file: contracts/rights/RightsDeclarationForwarder.sol
  line: 41
  has: return _nonces[req.from] == req.nonce && signer == req.from;
  says: the recovered signer must equal the request's from address and the nonce must match
  for:
  - evidence-1
  - justification
  - what
- id: execute-require
  source: '0x9d36b47adb53820e187576e63cafd94a609186c3'
  file: contracts/rights/RightsDeclarationForwarder.sol
  line: 49
  has: 'require(verify(req, signature), "RightsDeclarationForwarder: signature does not match request");'
  says: execute requires the signature check to pass
  for:
  - evidence-2
  - evidence-3
- id: forward
  source: '0x9d36b47adb53820e187576e63cafd94a609186c3'
  file: contracts/rights/RightsDeclarationForwarder.sol
  lines:
  - 52
  - 54
  has: 'req.to.call{gas: req.gas, value: req.value}('
  says: execute makes an ordinary call to the request's target with the request's gas and value
  for:
  - action
  - evidence-2
  - justification
  - what
- id: append
  source: '0x9d36b47adb53820e187576e63cafd94a609186c3'
  file: contracts/rights/RightsDeclarationForwarder.sol
  line: 53
  has: abi.encodePacked(req.data, req.from)
  says: the forwarded call data is the request's data with the from address appended
  for:
  - evidence-2
- id: nonce
  source: '0x9d36b47adb53820e187576e63cafd94a609186c3'
  file: contracts/rights/RightsDeclarationForwarder.sol
  line: 50
  has: _nonces[req.from] = req.nonce + 1;
  says: execute increments the signer's nonce after a request
  for:
  - notes
- id: ecrecover
  source: '0x9d36b47adb53820e187576e63cafd94a609186c3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile
  for:
  - justification
  - what
- id: ecdsa-empty
  source: '0x9d36b47adb53820e187576e63cafd94a609186c3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 153
  - 154
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns no address is reported as an invalid signature
  for:
  - justification
  - what
- id: ecdsa-revert
  source: '0x9d36b47adb53820e187576e63cafd94a609186c3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature
  for:
  - what
- id: no-1271
  bytecode: '0x9d36b47adb53820e187576e63cafd94a609186c3'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9d36b47adb53820e187576e63cafd94a609186c3'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: eip-ref
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the change''s text: a recovery answers only for an account with no code or a 7702 delegation'
  for:
  - action
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9d36b47adb53820e187576e63cafd94a609186c3'
  is: '0'
  says: the forwarder holds no ETH at the block
  for:
  - notes
- id: is-code
  code: '0x9d36b47adb53820e187576e63cafd94a609186c3'
  is: contract
  bytes: 4708
  says: this address runs contract code, not an EIP-7702 delegation
  for:
  - notes
- id: no-owner
  selector: '0x9d36b47adb53820e187576e63cafd94a609186c3'
  fn: owner()
  absent: true
  says: the runtime code has no owner function
  for:
  - evidence-3
- id: no-pause
  selector: '0x9d36b47adb53820e187576e63cafd94a609186c3'
  fn: pause()
  absent: true
  says: the runtime code has no pause function
  for:
  - evidence-3
- id: no-upgrade
  selector: '0x9d36b47adb53820e187576e63cafd94a609186c3'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgrade function
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: reader-121, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RightsDeclarationForwarder is an EIP-712 meta-transaction forwarder: verify recovers the signer
    with ECDSA and requires it to equal req.from (lines 40-41), execute forwards the call and appends req.from (lines
    52-54), and the code has no owner, pause or upgrade function. Under EIP-8151 a from account with real code recovers
    nothing and execute reverts; an EIP-7702 delegation still works. Migration notice, PQ-19, INFORMATIONAL (the
    study''s LOW is replaced); the card is a candidate because one question stays open: which targets receive calls
    and whether they accept a direct call. Refuter objection resolved: the author''s draft claimed the user can
    still call the target directly; no target is named or checked, so I removed that claim from What happens, the
    justification and the action, and put it in the open question (the refuter agreed the ECDSA relay mechanism
    holds). Corrections: trimmed the mechanism to fit the notes limit. The fix is a notice: relayed requests stop
    once the account takes real code.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and checks settle the stated claims: verify recovers with ECDSA and matches req.from with no ERC-1271 path, execute forwards the call, no owner or pause; the direct-call claim is an open question."
  claims: "702ab5d3cfe9329c9d3ad36a72572a5648d4b004bd7414a4920a3e95d0e29056"
related: []
---

## What happens

The forwarder relays a call when the EIP-712 signature recovers to the request's from address; it never asks the account. A user whose account takes real code can no longer be relayed through this forwarder; an EIP-7702 delegation still works.

## Evidence

- [verify](https://etherscan.io/address/0x9d36b47adb53820e187576e63cafd94a609186c3#code) recovers the signer with ECDSA and requires it to equal the request's from; no ERC-1271 check exists.
- [execute](https://etherscan.io/address/0x9d36b47adb53820e187576e63cafd94a609186c3#code) forwards an ordinary call to the request's target with its data and appends the from address.
- [The code](https://etherscan.io/address/0x9d36b47adb53820e187576e63cafd94a609186c3#code) has no owner, pause or upgrade function; anyone can call execute with a valid request.

## Reviewer notes

### Mechanism

RightsDeclarationForwarder is an EIP-712 meta-transaction forwarder (domain RightsDeclaration, version 1.0, constructor line 31). verify (lines 37-42) hashes the ForwardRequest fields from, to, value, gas, nonce and data, recovers the signer with ECDSA.recover (line 40), and returns true only when the nonce matches and the signer equals req.from (line 41). execute (lines 44-69) requires verify (line 49), increments _nonces[req.from] (line 50), then calls req.to with req.gas and req.value and data abi.encodePacked(req.data, req.from) (lines 52-54); ECDSA.recover calls ecrecover (ECDSA.sol line 152); a recovery that returns no address becomes InvalidSignature (lines 153-154) and reverts (lines 26-27). Under EIP-8151 the precompile returns no address when the recovered account has real code, so verify reverts and execute cannot relay that account's request; an EIP-7702 delegation still recovers. Neither ERC-1271 selector is in the runtime code. The contract stores only nonces, holds no ETH at the block, and its source declares only getNonce, verify and execute, with no owner, pause or upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for accounts with real code: neither isValidSignature selector is in the runtime code, and verify has no branch that asks the account (lines 37-42).
- Ruled out: a stored or fixed signer: the recovered address is compared with req.from, a request argument (line 41); the only storage is the per-address nonce mapping (line 29).
- Ruled out: a closed or retired path: the contract has no owner, pause or upgrade function and anyone can call execute with a valid request; the study's row data records 0 transactions in the 90 days to the block, so it is dormant but restartable by anyone.
- Ruled out: a fixed gas amount for the recovery: the ECDSA library uses Solidity's ecrecover, which forwards the remaining gas (ECDSA.sol line 152); the check at lines 58-66 is the relay's inner-call check, not a constant given to the precompile. No transaction of this address is on record to replay.
- Ruled out: other copies: the study's runs table lists 4 other direct deployments of this code by the same deployer and no proxy or delegate running it; this address has no owner, pause or upgrade path and anyone can use it with a signed request, so this card is about this address alone.
- Ruled out: funds held: the contract holds no ETH at the block; it stores only nonces and forwards the request's value supplied by the caller.

### Questions

- Which target contracts receive calls through this forwarder, and whether each accepts a direct call from the user? Its code names no target, and the dossier records no transaction calling it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
