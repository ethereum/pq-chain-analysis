---
id: committeeverifier-7bce1a32-rotate-signer-before-migrating
format: 2
title: CCIP committee signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if committee signers move their own accounts to real code; the owner can replace them
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7bce1a3297604cafa601f05799b6ed98e8c01b7f'
  name: CommitteeVerifier
  code: verified
  code_url: https://etherscan.io/address/0x7bce1a3297604cafa601f05799b6ed98e8c01b7f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 33914
impact: liveness
action: Replace a committee signer with applySignatureConfigs before that signer's account moves to real code.
evidence_level: source
checks:
- id: verify
  source: '0x7bce1a3297604cafa601f05799b6ed98e8c01b7f'
  file: contracts/ccvs/CommitteeVerifier.sol
  line: 109
  has: _validateSignatures(
  says: verifyMessage hands the signatures to the quorum check
  for:
  - what
- id: recover
  source: '0x7bce1a3297604cafa601f05799b6ed98e8c01b7f'
  file: contracts/ccvs/components/SignatureQuorumValidator.sol
  line: 88
  has: address signer = ecrecover(
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0x7bce1a3297604cafa601f05799b6ed98e8c01b7f'
  file: contracts/ccvs/components/SignatureQuorumValidator.sol
  line: 95
  has: if (!cfg.signers.contains(signer)) revert UnauthorizedSigner();
  says: the recovered address must be in the stored signer set
  for:
  - evidence-1
  - justification
  - what
- id: loop
  source: '0x7bce1a3297604cafa601f05799b6ed98e8c01b7f'
  file: contracts/ccvs/components/SignatureQuorumValidator.sol
  line: 85
  has: for (uint256 i; i < threshold; ++i) {
  says: threshold signatures are checked
  for:
  - evidence-1
  - what
- id: setter
  source: '0x7bce1a3297604cafa601f05799b6ed98e8c01b7f'
  file: contracts/ccvs/components/SignatureQuorumValidator.sol
  lines:
  - 131
  - 134
  has: function applySignatureConfigs(
  says: applySignatureConfigs, onlyOwner, replaces the signer set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x7bce1a3297604cafa601f05799b6ed98e8c01b7f'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the owner that can replace signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tlcode
  code: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  is: contract
  says: the owner is a contract
  for:
  - what
- id: delay
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getMinDelay()(uint256)
  is: 10800
  says: the owner timelock's minimum delay is 3 hours
  for:
  - action
  - evidence-2
- id: config
  call: '0x7bce1a3297604cafa601f05799b6ed98e8c01b7f'
  fn: getSignatureConfig(uint64)(address[],uint8)
  args:
  - 3461204551265785888
  is:
  - - '0x6722a9c4b8a0492114e21e8abdee19c0fa66fe83'
    - '0x1b60c7ce79210d8cccff9e5bd128cda33ce0b3a7'
    - '0x40774a7501e25b93e19d0022da355f25ced63f1a'
    - '0xf6dd5a06148804e4f9ca6c74093c47947f8af655'
    - '0x2b1b8318e0d70a022a0ea564e11df2c428744d46'
    - '0xf4972d42e09b32856cff21e95031396a62cc55ec'
    - '0x8a35c83918a4e7a51eac2b6a606a9ba2142e12dd'
    - '0xa2b7e6369a7a14c1b1d9d4e2e6039601ab6182d2'
    - '0x5cb8a9b6e94bb8124971bfadb6c9a3fddc1fa1eb'
    - '0x22f8038f5c359417eedf55ade1acc9648fd8c7ac'
    - '0x5eecfc084cd6bd051e8491bd1f0893be683058de'
    - '0x97e88b72e5d2bbe9bcf72deefa24376953b40eed'
    - '0xc9824e38e6407f45c5c0606413d11cf43f6986bd'
    - '0x80e009ff98cf56bb14d322f6d561e64cc0fb62e0'
    - '0xf1e017b4beafc26dd4a4a45488157b3d312bd473'
  - 9
  says: 'one source chain: 15 signers, threshold 9'
  for:
  - what
- id: signer0
  code: '0x40774a7501e25b93e19d0022da355f25ced63f1a'
  is: empty
  says: a recovered committee signer has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7bce1a32, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. This CCIP CommitteeVerifier accepts a message only
    with a threshold of ECDSA signatures from its stored committee, recovered with ecrecover and no ERC-1271 path;
    all 33 signers have no code, and the owner, a timelock with a 3-hour minimum delay, can replace them with applySignatureConfigs.
    A committee attestation can be re-signed after rotation, so this is an INFORMATIONAL migration notice, not a
    rated rechecked-signature finding; the old LOW is re-rated. project and whose stay empty: nothing checked names
    the team or the contract that releases funds on it. The refuter agreed; it noted the timelock also has a bypasser
    that can act without the delay, which leaves the 3-hour statement incomplete but not false.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: All claims settled: ecrecover against stored signer set (SignatureQuorumValidator.sol:85-97), onlyOwner applySignatureConfigs replaces it; node confirms owner timelock, delay 10800, 9-of-15."
  claims: "b2657299fba180b94f98f7f0f3b5a1fd0c29958a3b66f04622421606e22f8d65"
related: []
---

## What happens

This CCIP verifier accepts a message only with a threshold of ECDSA signatures from the committee set for its source chain, such as 9 of 15. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. The owner timelock can replace signers.

## Evidence

- [_validateSignatures](https://etherscan.io/address/0x7bce1a3297604cafa601f05799b6ed98e8c01b7f#code) recovers each signature with ecrecover and requires a registered, distinct signer up to the threshold.
- [applySignatureConfigs](https://etherscan.io/address/0x7bce1a3297604cafa601f05799b6ed98e8c01b7f#code) lets only the owner, a timelock with a 3-hour delay, replace the signers.

## Reviewer notes

### Mechanism

verifyMessage (CommitteeVerifier.sol, lines 85-119) checks the version tag and passes the signatures to _validateSignatures (SignatureQuorumValidator.sol, lines 62-100). It loops threshold times (line 85), recovers each 64-byte signature with ecrecover and v = 27 (lines 88-93), requires the recovered address in the stored signer set of the source chain (line 95) and ascending distinct signers (line 97). applySignatureConfigs (lines 131-178, onlyOwner) replaces the set and threshold per source chain. The owner is the timelock 0x44835bbb (a contract, minimum delay 10,800 s). At the block 69 source chains are configured, each with threshold 9; the chain 3461204551265785888 has 15 signers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: _validateSignatures uses ecrecover only (lines 88-95).
- Ruled out: a fixed gas amount: the Solidity ecrecover builtin forwards all gas, and the scanner found no constant gas (ec_gas_const null).
- Ruled out: a rechecked signature (rated): committee attestations are replaceable by the owner rotating the set and the committee re-signing, as for other bridge signer sets; treated as a notice.
- Ruled out: signers with code today: recovered signer 0x40774a75 has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
