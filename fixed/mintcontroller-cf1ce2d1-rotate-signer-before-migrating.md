---
id: mintcontroller-cf1ce2d1-rotate-signer-before-migrating
format: 2
title: ENS subname mint controller stops minting if its verifier key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the verifier's account moves to real code, and the owner can add a new verifier
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf1ce2d188797e7a50a8ebb017111d2a0464a303'
  name: MintController
  code: verified
  code_url: https://etherscan.io/address/0xcf1ce2d188797e7a50a8ebb017111d2a0464a303#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb7b18611b8c51b4b3f400baf09db49e61e0af044'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new verifier with setVerifier and remove the old one with removeVerifier before the verifier key's
  account takes real code.
evidence_level: source
checks:
- id: mint-verifies
  source: '0xcf1ce2d188797e7a50a8ebb017111d2a0464a303'
  file: contracts/l1/MintController.sol
  line: 51
  has: verifySignature(ctx, sig);
  says: mint checks the signature before it mints
  for:
  - what
- id: ecdsa
  source: '0xcf1ce2d188797e7a50a8ebb017111d2a0464a303'
  file: contracts/l1/MintController.sol
  line: 117
  has: address extractedSigner = ECDSA.recover(signatureDigest, signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: verifier-check
  source: '0xcf1ce2d188797e7a50a8ebb017111d2a0464a303'
  file: contracts/l1/MintController.sol
  line: 119
  has: require(verifiers[extractedSigner], "Invalid signature");
  says: the recovered signer must be a stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0xcf1ce2d188797e7a50a8ebb017111d2a0464a303'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 143
  - 144
  has: if (signer == address(0)) {
  says: a zero recovery is reported as an invalid signature, which recover turns into a revert
  for:
  - what
- id: set-verifier
  source: '0xcf1ce2d188797e7a50a8ebb017111d2a0464a303'
  file: contracts/l1/MintController.sol
  lines:
  - 201
  - 207
  has: function setVerifier(address verifier) external onlyOwner {
  says: the owner adds verifiers with setVerifier and removes them with removeVerifier
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-path
  source: '0xcf1ce2d188797e7a50a8ebb017111d2a0464a303'
  file: contracts/l1/MintController.sol
  lines:
  - 98
  - 107
  has: INameWrapper(wrapperProxy).setSubnodeRecord(
  says: minting goes through the wrapper proxy's setSubnodeRecord
  for:
  - what
- id: owner
  call: '0xcf1ce2d188797e7a50a8ebb017111d2a0464a303'
  fn: owner()(address)
  is: '0xb7b18611b8c51b4b3f400baf09db49e61e0af044'
  says: the owner is 0xb7b1...f044
  for:
  - action
  - evidence-1
  - justification
- id: safe-threshold
  call: '0xb7b18611b8c51b4b3f400baf09db49e61e0af044'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner Safe needs 2 signatures
  for:
  - evidence-1
  - justification
- id: safe-owners
  call: '0xb7b18611b8c51b4b3f400baf09db49e61e0af044'
  fn: getOwners()(address[])
  is:
  - '0xfc03d326be058ac242f86c482d23f4dfd67b029e'
  - '0x1d84ad46f1ec91b4bb3208f645ad2fa7abec19f8'
  - '0x035ebd096afa6b98372494c7f08f3402324117d3'
  says: the owner Safe has 3 owners
  for:
  - evidence-1
- id: safe-version
  call: '0xb7b18611b8c51b4b3f400baf09db49e61e0af044'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - evidence-1
- id: owner-sets-verifier
  call: '0xcf1ce2d188797e7a50a8ebb017111d2a0464a303'
  data: '0x5437988d000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xb7b18611b8c51b4b3f400baf09db49e61e0af044'
  is: 0x
  says: the owner can add a verifier at the block
  for:
  - action
  - justification
- id: verifier-set
  storage: '0xcf1ce2d188797e7a50a8ebb017111d2a0464a303'
  slot: '0x93e21828fb6d4fea2e38ba8ca4763180ade1b67d6650256446f2c752bd9b0a75'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: verifiers[0xf4684693f4c78616c6a1391524280fc47c898dbe] (slot 4 mapping) is true
  for:
  - notes
- id: verifier-code
  code: '0xf4684693f4c78616c6a1391524280fc47c898dbe'
  is: empty
  says: that verifier has no code at the block
  for:
  - notes
- id: wrapper-slot
  storage: '0xcf1ce2d188797e7a50a8ebb017111d2a0464a303'
  slot: '0x7'
  is: '0x00000000000000000000000025adb7e69390fbfeee26f3c8053955d4d4428afd'
  says: the wrapper proxy it mints through is 0x25ad...8afd
  for:
  - evidence-2
  - what
- id: not-controller
  call: '0x25adb7e69390fbfeee26f3c8053955d4d4428afd'
  fn: controllers(address)(bool)
  args:
  - '0xcf1ce2d188797e7a50a8ebb017111d2a0464a303'
  is: false
  says: the wrapper proxy does not list this contract as a controller
  for:
  - evidence-2
  - what
- id: proxy-refuses
  call: '0x25adb7e69390fbfeee26f3c8053955d4d4428afd'
  fn: setSubnodeRecord(bytes32,string,address,address,uint64,uint32,uint64)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - test
  - '0xcf1ce2d188797e7a50a8ebb017111d2a0464a303'
  - '0x231b0ee14048e9dccd1d247744d114a4eb5e8e63'
  - '0'
  - '0'
  - '0'
  from: '0xcf1ce2d188797e7a50a8ebb017111d2a0464a303'
  reverts_with: 'Controllable: Caller is not a controller'
  says: the wrapper proxy refuses a mint call from this contract
  for:
  - evidence-2
  - what
- id: proxy-owner
  call: '0x25adb7e69390fbfeee26f3c8053955d4d4428afd'
  fn: owner()(address)
  is: '0xb7b18611b8c51b4b3f400baf09db49e61e0af044'
  says: the wrapper proxy's owner is the same Safe
  for:
  - evidence-2
- id: safe-can-restart
  call: '0x25adb7e69390fbfeee26f3c8053955d4d4428afd'
  data: '0xe0dba60f000000000000000000000000cf1ce2d188797e7a50a8ebb017111d2a0464a3030000000000000000000000000000000000000000000000000000000000000001'
  from: '0xb7b18611b8c51b4b3f400baf09db49e61e0af044'
  is: 0x
  says: the Safe can list this contract as a controller of the wrapper proxy at the block
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcf1ce2d188797e7a50a8ebb017111d2a0464a303'
  is: '0'
  says: the contract holds no ETH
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
- who: r-cf1ce2d1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MintController 0xcf1ce2d1 mints ENS subnames only on an EIP-712 ECDSA signature (OZ 5.0 ECDSA.recover)
    from a stored verifier; a zero recovery reverts, and there is no ERC-1271 path. Owner Safe 1.3.0 0xb7b1...f044
    (2 of 3) adds and removes verifiers with setVerifier and removeVerifier; verifier 0xf468...8dbe is set and has
    no code. It is dormant at block 26438999: wrapper proxy 0x25ad...8afd has controllers(this)=false, so its setSubnodeRecord
    and setFuses revert for this contract. The same Safe owns the proxy and can list the contract again with setController.
    Holds no ETH. Rated INFORMATIONAL, PQ-17 rotate-signer-before-migrating, impact liveness. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm ECDSA verifier gating, owner rotation, and a dormant mint path the Safe can reopen; no duplicate is listed."
  claims: "ac39a1f27475223ba9b8d3db5b646a02a0143ba2d38c50aedb11611fc16ab605"
related: []
---

## What happens

This contract mints ENS subnames when a verifier key its owner sets signs the mint terms with ECDSA. If that key's account moves to real code, mints fail until the owner adds another verifier. It is dormant: the wrapper proxy it mints through does not accept it as a caller, so every mint reverts.

## Evidence

- [mint](https://etherscan.io/address/0xcf1ce2d188797e7a50a8ebb017111d2a0464a303#code) recovers the signer with ECDSA and needs a stored verifier; the owner, a 2-of-3 Safe, adds and removes verifiers.
- The [wrapper proxy](https://etherscan.io/address/0x25adb7e69390fbfeee26f3c8053955d4d4428afd) refuses this contract as a caller; the same Safe owns it and can accept it again.

## Reviewer notes

### Mechanism

mint (lines 45-71) calls verifySignature (lines 110-120): it requires signatureExpiry in the future, builds an EIP-712 digest of the mint terms, recovers the signer with OpenZeppelin 5.0 ECDSA.recover and requires verifiers[signer]. A zero recovery makes ECDSA.recover revert with ECDSAInvalidSignature, so under EIP-8151 a verifier whose account has real code can no longer authorise mints; an EIP-7702 delegation still recovers. setVerifier and removeVerifier (lines 201-207) are onlyOwner; the owner is a Safe 1.3.0 with threshold 2 of 3 owners. Verifier 0xf468...8dbe (the constructor's first argument) is set in verifiers (slot 4 mapping) and has no code. mint then calls setFuses (via ensureCannotUnwrapFuseBurned) and setSubnodeRecord on the wrapper proxy 0x25ad...8afd (slot 7); both are onlyController there, and controllers(this) is false at the block, so mints revert. The proxy's owner is the same Safe, which can call setController to accept this contract again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verifier with code: verifySignature has none (lines 110-120).
- Ruled out: a gas amount fixed for the recovery: OpenZeppelin ECDSA.recover calls ecrecover with all remaining gas.
- Ruled out: a direct path that mints without a verifier signature: mint always calls verifySignature first (line 51), and no other function mints.
- Ruled out: closed for good: the Safe that owns both this contract and the wrapper proxy can list it as a controller and set verifiers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
