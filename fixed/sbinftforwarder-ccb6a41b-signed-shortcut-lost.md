---
id: sbinftforwarder-ccb6a41b-signed-shortcut-lost
format: 2
title: SBINFT forwarder stops relaying for users whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a user who moves its account to real code; it then loses relayed calls here.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xccb6a41b93a6c326a91652ca816be6a9faeac1b9'
  name: SBINFTForwarder
  project: sbinft
  code: verified
  code_url: https://etherscan.io/address/0x2564c8ac021fa8cddf83c5e9e63a8edaf37c907d#code
  proxy_of: '0x2564c8ac021fa8cddf83c5e9e63a8edaf37c907d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5deb791729e8b1ff6a4299a58ffc464bffe01e83'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users that relayed requests stop once their account takes real code; an EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x2564c8ac021fa8cddf83c5e9e63a8edaf37c907d'
  file: contracts/sbinft/meta-tx/v1/SBINFTForwarder.sol
  lines:
  - 65
  - 77
  has: ).recover(signature);
  says: verify recovers the signer of the EIP-712 ForwardRequest hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2564c8ac021fa8cddf83c5e9e63a8edaf37c907d'
  file: contracts/sbinft/meta-tx/v1/SBINFTForwarder.sol
  line: 78
  has: return recoverdAddress == req.from;
  says: verify is true only when the recovered address equals the request's from
  for:
  - action
  - evidence-1
  - justification
  - what
- id: require
  source: '0x2564c8ac021fa8cddf83c5e9e63a8edaf37c907d'
  file: contracts/sbinft/meta-tx/v1/SBINFTForwarder.sol
  lines:
  - 92
  - 95
  has: verify(req, signature),
  says: execute reverts unless verify accepts the signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: forward
  source: '0x2564c8ac021fa8cddf83c5e9e63a8edaf37c907d'
  file: contracts/sbinft/meta-tx/v1/SBINFTForwarder.sol
  lines:
  - 99
  - 102
  has: '}(abi.encodePacked(req.data, req.from));'
  says: execute calls the target with the request data and the signer's address appended
  for:
  - what
- id: ecrecover
  source: '0x2564c8ac021fa8cddf83c5e9e63a8edaf37c907d'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile
  for:
  - action
  - justification
  - what
- id: invalid
  source: '0x2564c8ac021fa8cddf83c5e9e63a8edaf37c907d'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 158
  - 159
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero result from ecrecover is an invalid signature, which recover turns into a revert
  for:
  - what
- id: attempt
  call: '0xccb6a41b93a6c326a91652ca816be6a9faeac1b9'
  data: '0x47153f82000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417d5c11dbec128ffc461b449d0afe8f5c10816a53f4cd007c09525bc8fb01b979472893fb58564e562ce87704bdc04e6351cf06b849ed32bf111afd24197b96761c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'SBINFTForwarder: signature does not match request'
  says: execute through the proxy with a signature by another key reverts with the mismatch reason
  for:
  - evidence-1
  - justification
  - what
- id: execute-fn
  selector: '0x2564c8ac021fa8cddf83c5e9e63a8edaf37c907d'
  fn: execute((address,address,uint256,uint256,uint256,bytes),bytes)
  says: the implementation has the execute function
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x2564c8ac021fa8cddf83c5e9e63a8edaf37c907d'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - action
  - what
- id: no-1271-legacy
  bytecode: '0x2564c8ac021fa8cddf83c5e9e63a8edaf37c907d'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - action
  - what
- id: team
  source: '0x2564c8ac021fa8cddf83c5e9e63a8edaf37c907d'
  file: contracts/sbinft/meta-tx/v1/SBINFTForwarder.sol
  line: 33
  has: __EIP712_init("SBINFTForwarder", "1.0");
  says: the verified source names its EIP-712 domain SBINFTForwarder
  for:
  - project
- id: impl
  storage: '0xccb6a41b93a6c326a91652ca816be6a9faeac1b9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002564c8ac021fa8cddf83c5e9e63a8edaf37c907d'
  says: the proxy's EIP-1967 implementation slot names the SBINFTForwarder implementation
  for:
  - notes
- id: init
  storage: '0xccb6a41b93a6c326a91652ca816be6a9faeac1b9'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized
  for:
  - notes
- id: owner
  call: '0xccb6a41b93a6c326a91652ca816be6a9faeac1b9'
  fn: owner()(address)
  is: '0x5deB791729E8B1Ff6A4299A58fFC464BfFE01e83'
  says: the proxy's owner, who can upgrade it
  for:
  - notes
- id: owner-code
  code: '0x5deb791729e8b1ff6a4299a58ffc464bffe01e83'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x5deb791729e8b1ff6a4299a58ffc464bffe01e83'
  is: 121
  says: the owner has sent 121 transactions
  for:
  - notes
- id: upgrade
  source: '0x2564c8ac021fa8cddf83c5e9e63a8edaf37c907d'
  file: contracts/sbinft/meta-tx/v1/SBINFTForwarder.sol
  lines:
  - 45
  - 50
  has: onlyOwner
  says: an upgrade is authorised by the owner
  for:
  - notes
- id: impl-owner
  call: '0x2564c8ac021fa8cddf83c5e9e63a8edaf37c907d'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation itself has no owner, so it is not used on its own
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xccb6a41b93a6c326a91652ca816be6a9faeac1b9'
  is: '0'
  says: the proxy holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-ccb6a41bb, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SBINFT forwarder UUPS proxy (implementation 0x2564c8ac, initialized): execute relays only when the
    ECDSA signature recovers to req.from, no ERC-1271 path: PQ-19 INFORMATIONAL notice, a candidate while the targets
    that trust it are unknown. Refuter agreed. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute requires verify, which needs ECDSA.recover to equal req.from (SBINFTForwarder.sol:77-78, 92-95); the attempt call reaches that check at the block, so the relay path is live"
  claims: "8108ba859d40b1c9cd0210a338acde98f5fc7027a1716fc8f2d922864dfddc4c"
related: []
---

## What happens

This forwarder relays a call to a target contract for a user whose ECDSA signature it recovers; it never asks the user's account. A user whose account takes real code can no longer be relayed; an EIP-7702 delegation keeps working.

## Evidence

- [execute](https://etherscan.io/address/0x2564c8ac021fa8cddf83c5e9e63a8edaf37c907d#code) reverts unless the ECDSA signature recovers the request's from address.

## Reviewer notes

### Mechanism

The address is an EIP-1967 UUPS proxy (implementation slot names 0x2564c8ac) whose implementation is SBINFTForwarder. execute (lines 87-130) requires verify(req, signature) (lines 92-95): verify (lines 60-79) hashes the EIP-712 ForwardRequest and recovers it with OpenZeppelin's ECDSA.recover (line 77), which calls the ecrecover precompile (ECDSAUpgradeable.sol line 157) and reverts with 'ECDSA: invalid signature' when it returns zero (lines 158-159, 26-27). verify returns true only when the recovered address equals req.from (line 78). execute then requires msg.value at least req.value (line 97) and calls req.to with req.data and req.from appended (lines 99-102). Under EIP-8151 a from account with real code recovers nothing, so execute reverts. Neither isValidSignature selector is in the implementation's code. The forwarder has no pause and no owner gate on execute; the owner (an account with no code that has sent 121 transactions) can upgrade it through _authorizeUpgrade (lines 45-50).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a from account with code: neither 1626ba7e nor 20c13b0b is in the implementation's runtime code.
- Ruled out: a fixed gas amount to the precompile: ECDSA.recover uses Solidity's ecrecover, which passes all remaining gas; req.gas only limits the call to the target.
- Ruled out: an unused implementation: this proxy is initialized (slot 0 holds 1) and has an owner; the study's tables list no other address running the implementation, whose own owner is zero.
- Ruled out: a closed path: execute has no pause, owner check or cap; a call with a mismatched signature reverts with the signature-mismatch reason, so the path is reached.
- Ruled out: holdings: the proxy holds no ETH at the block; execute passes msg.value to the target.
- Ruled out: a failure under EIP-8151 with nobody migrating: the dossier lists no replays or recent transactions; a relayer's tight gas limit would be a separate rated issue.

### Questions

- Which target contracts trust this forwarder and read the appended sender, and do they also accept a user's own direct call? The forwarder emits no event, so its use needs its transactions; none are in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
