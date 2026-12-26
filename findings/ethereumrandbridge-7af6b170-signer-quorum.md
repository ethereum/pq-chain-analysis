---
id: ethereumrandbridge-7af6b170-signer-quorum
format: 2
title: "Bridge releases locked USDT on six of eight guardians' forgeable keys"
status: confirmed
severity: MEDIUM
justification: "Six forged keys release the USDT; the code is fixed, but guardians still sign and can move it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  name: "EthereumRandBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7af6b17047c1db6cb54347fdea45cf9179075bfa#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe49bd2571a549e8797be649229f62891fe300d0e"
value:
  usd: 2
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks post-quantum guardian signatures and release the funds to it."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  file: "src/lib/Attestation.sol"
  lines: [208, 210]
  has: "if (recovered != keys[sig.index]) revert WrongGuardian(sig.index);"
  says: "each signature is recovered with ecrecover and must equal the stored guardian key at its index"
  for: [what, evidence-1, justification, action]
- id: "quorum"
  source: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  file: "src/lib/Attestation.sol"
  lines: [172, 202]
  has: "if (sigs.length < need) revert NoQuorum(sigs.length, need);"
  says: "an attestation needs at least two thirds of the set's keys plus one signatures"
  for: [what, evidence-1, justification]
- id: "verify"
  source: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  file: "src/RandBridgeBase.sol"
  line: 401
  has: "Attestation.verifySignatures(p.digest, p.signatures, set.keys);"
  says: "_verify checks the signatures against the stored guardian set's keys"
  for: [evidence-1]
- id: "release"
  source: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  file: "src/RandBridgeBase.sol"
  lines: [277, 284]
  has: "Anyone may submit; the submitter collects the"
  says: "release takes an attestation from whichever account sends it and verifies it before paying out"
  for: [what, evidence-1]
- id: "rotate"
  source: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  file: "src/RandBridgeBase.sol"
  lines: [415, 436]
  has: "_guardianSets[g.newIndex].keys = g.keys;"
  says: "submitGuardianSetUpgrade installs a new guardian set after verifying the attestation's signatures"
  for: [notes]
- id: "rotate-current"
  source: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  file: "src/RandBridgeBase.sol"
  line: 423
  has: "if (p.guardianSetIndex != currentGuardianSetIndex) revert GuardianSetExpired();"
  says: "a rotation must be signed by the current guardian set"
  for: [notes]
- id: "custody-src"
  source: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  file: "src/RandBridgeBase.sol"
  lines: [229, 230]
  has: "custody[token] += locked;"
  says: "lock pulls the user's tokens into custody"
  for: [what, whose]
- id: "fees-src"
  source: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  file: "src/RandBridgeBase.sol"
  lines: [536, 538]
  has: "if (amount > accruedFees[token]) revert InsufficientFees();"
  says: "the admin withdraws accrued protocol fees, up to accruedFees"
  for: [notes, whose]
- id: "index"
  call: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  fn: "currentGuardianSetIndex()(uint32)"
  is: 1
  says: "the current guardian set is index 1"
  for: [what]
- id: "set1"
  call: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  fn: "guardianSet(uint32)((address[],uint256))"
  args: [1]
  is: [["0x29851d77b4b5b095cd10f85ad76ee917dcf0f0ac", "0xba56d1cec76b461b7aeb04a559350962070b5f7f", "0xc0a9fc250cfe2ae8ebfb6704777e6be4fbe3e374", "0x6f7196e8448415f667b32cf162e8689f98e6a987", "0x4dc932582668dbfeb24c03b22701f7e93ad53320", "0x6d63947627cac07bb863d36e015a714099a57359", "0x849f4e9e2420e115fa6e6715f53279af0a679c39", "0x98fffdec75284d77433404c1c0fc9f90abb58a9c"], 0]
  says: "guardian set 1 holds eight keys and has not expired"
  for: [what]
- id: "paused"
  call: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused"
  for: [notes]
- id: "usdt-bal"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7af6b17047c1db6cb54347fdea45cf9179075bfa"]
  is: 2052999
  says: "the bridge holds 2.052999 USDT"
  for: [what, whose]
- id: "usdt-custody"
  call: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  fn: "custody(address)(uint256)"
  args: ["0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: 2021999
  says: "2.021999 USDT of it is custody that backs users' bridged notes"
  for: [what, whose]
- id: "recent"
  tx: "0xc112ff25f346b5225c6424fd6ffff0da900f4b908f4b471b526f298fa056290d"
  to: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  ok: true
  says: "a user's lock of 1 USDT succeeded in block 26,176,705"
  for: [evidence-2, justification, action]
- id: "usdt-fees"
  call: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  fn: "accruedFees(address)(uint256)"
  args: ["0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: 31000
  says: "0.031 USDT of it is the operator's accrued fees"
  for: [whose]
- id: "forge-release"
  call: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  data: "0x1347399b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000024a0100000001060027d372a6b53730a1bd68c714345eab07c6904b74a8a89f8385c1176771c27783599eed215bd3e841ca931ad329f310a34609db5c395808815d8a20c6d6db3271000138995df6a11af2ff504eea0e078e70e17ee0ef93a07cb2b8ff37197e1791d9571a300594d816900fff6910b27e3c7eb67bb9b0095f673e3eb1c53dd5e13aaceb00028845413f6434b72b46551155021cf586e3d8ae53cdccf368e4e93797d84eb6497c0b54cc3d5c052d3ad0efbb45698d04990e0826027c1ff3107d2767c49b939b0003a582b8c06dc00b5aefc9be33d48d8b8c350b01f9005f67a28e22d52f0f79edf54e9f728d010622886d40943eaa9a73a258c32fc48bbaa6467b2de79d5095ec4f0004963b0f42fa7a581da2b0886e18ec705507b928291dab62fc102d6e366d2b2ac81ed53334559e92bcbf20882d774395da02c34a1e114c3977a53921dac1613bcf0005f0c87de03c655e0d70e758609e711a4136bfe367a9f326a06de2e452074e53381d8b27ef910d208984ffd75a8338599a74b89929625d57bd21634e6e5294825f0000000001000010920001c02df6ba70c2457a7406780da97492a6acb57dc40751e6279f003a570559d15f00000000000010920101000000000000000000000000000000000000000000000000000000000c0d535c000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70002000000000000000000000000000000000000000000000000000000000000beef0002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0x7af6b17047c1db6cb54347fdea45cf9179075bfa": {"stateDiff": {"0x2c644dcf44e265ba93879b2da89e1b16ab48fc5eb8e31bc16b0612d6da8463f1": "0x000000000000000000000000d2431ca38735c2fd438e2caa23f094191d89675b", "0x2c644dcf44e265ba93879b2da89e1b16ab48fc5eb8e31bc16b0612d6da8463f2": "0x000000000000000000000000612b7be154a64292aae070aaa86fcd66ba218071", "0x2c644dcf44e265ba93879b2da89e1b16ab48fc5eb8e31bc16b0612d6da8463f3": "0x000000000000000000000000681ce2f439fdc80e70c1eea8b8a085dfb976d32a", "0x2c644dcf44e265ba93879b2da89e1b16ab48fc5eb8e31bc16b0612d6da8463f4": "0x0000000000000000000000002174ca3ee9ace7dd8c946c97054c72f2b384c4c2", "0x2c644dcf44e265ba93879b2da89e1b16ab48fc5eb8e31bc16b0612d6da8463f5": "0x0000000000000000000000001d694d5ad94f32132ff5c14c901d3ddbee90a550", "0x2c644dcf44e265ba93879b2da89e1b16ab48fc5eb8e31bc16b0612d6da8463f6": "0x0000000000000000000000000b6fe046e6fd8d7a7a36d5ad1ffb82d2e3e5c3bb"}}}
  is: "0x"
  says: "a release of all 2.021999 USDT of custody to another address, signed by six test keys set as guardians 0-5, goes through"
  for: [what, evidence-1, justification, notes]
- id: "forge-release-refused"
  call: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  data: "0x1347399b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000024a0100000001060027d372a6b53730a1bd68c714345eab07c6904b74a8a89f8385c1176771c27783599eed215bd3e841ca931ad329f310a34609db5c395808815d8a20c6d6db3271000138995df6a11af2ff504eea0e078e70e17ee0ef93a07cb2b8ff37197e1791d9571a300594d816900fff6910b27e3c7eb67bb9b0095f673e3eb1c53dd5e13aaceb00028845413f6434b72b46551155021cf586e3d8ae53cdccf368e4e93797d84eb6497c0b54cc3d5c052d3ad0efbb45698d04990e0826027c1ff3107d2767c49b939b0003a582b8c06dc00b5aefc9be33d48d8b8c350b01f9005f67a28e22d52f0f79edf54e9f728d010622886d40943eaa9a73a258c32fc48bbaa6467b2de79d5095ec4f0004963b0f42fa7a581da2b0886e18ec705507b928291dab62fc102d6e366d2b2ac81ed53334559e92bcbf20882d774395da02c34a1e114c3977a53921dac1613bcf0005f0c87de03c655e0d70e758609e711a4136bfe367a9f326a06de2e452074e53381d8b27ef910d208984ffd75a8338599a74b89929625d57bd21634e6e5294825f0000000001000010920001c02df6ba70c2457a7406780da97492a6acb57dc40751e6279f003a570559d15f00000000000010920101000000000000000000000000000000000000000000000000000000000c0d535c000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70002000000000000000000000000000000000000000000000000000000000000beef0002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x935ee7820000000000000000000000000000000000000000000000000000000000000000"
  says: "the same release reverts with WrongGuardian(0) while the test keys are not guardians"
  for: [what, evidence-1]
- id: "caps"
  call: "0x7af6b17047c1db6cb54347fdea45cf9179075bfa"
  fn: "tokenConfig(address)((bool,uint8,uint256,uint256,uint256,uint256))"
  args: ["0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: [true, 6, 100000000, 1000000000, 20759, 9990000]
  says: "USDT is enabled with a cap of 100 USDT a release and 1,000 USDT a day, above all the custody"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa28-c532-748a-bf58-95125984e053, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim has a passing check: forge-release pays all the USDT custody on six test guardian keys and forge-release-refused reverts otherwise; caps sit above the custody; the cited transaction is now described as the lock it is; MEDIUM by step 3."
  claims: "268e53866a812c5ce3b58116ed875bbf1d6b1757ef5ad640a35a7c752d7c6621"
related:
- ethereumrandbridge-7af6b170-rotate-signer-before-migrating
---

## What happens

This bridge holds USDT that users locked and releases it when six of its eight guardians sign with ECDSA. Any account may submit a release. A quantum attacker who derives six keys can release all the custody to any address.

## Evidence

- [release](https://etherscan.io/address/0x7af6b17047c1db6cb54347fdea45cf9179075bfa#code) recovers each signature with ecrecover, requires the stored guardian keys and pays the recipient.
- [A user locked 1 USDT](https://etherscan.io/tx/0xc112ff25f346b5225c6424fd6ffff0da900f4b908f4b471b526f298fa056290d) in it in October 2026.

## Reviewer notes

### Mechanism

release (RandBridgeBase.sol 280-338) takes its attestation from whichever account sends it; _verify (392-403) picks the attestation's guardian set and Attestation.verifySignatures (188-212) needs n*2/3+1 signatures, each recovered with ecrecover and equal to keys[index]. It pays the recipient and the submitter out of custody; the USDT caps (100 a release, 1,000 a day) are above the custody. submitGuardianSetUpgrade installs a new set on the same signatures. No proxy; the admin only pauses, sets fees and takes accrued fees. Rated MEDIUM (exposure rubric, step 3): a new contract, which the guardians can release the funds to.

### Checks

- eth_getCode at block 26,700,000: 12,276 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,700,000: 0xe49bd2571a549e8797be649229f62891fe300d0e
- Sourcify for 0x7af6b17047c1db6cb54347fdea45cf9179075bfa: verified, name EthereumRandBridge
- value at block 26,700,000: 0.00 ETH + 1 priced token = $2
- Ruled out: the admin taking custody: withdrawFees stops at the accrued fees.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; six test guardian keys release the custody; the cited October transaction is a lock, not a release, and the bullet says so.
