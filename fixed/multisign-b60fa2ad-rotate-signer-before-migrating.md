---
id: multisign-b60fa2ad-rotate-signer-before-migrating
format: 2
title: Ripple multisig stalls if two of its three signers move to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until signers move to real code; the signers can replace a key first through setSigners.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb60fa2ad48959c016fb7545d045aeb60086aca2a'
  name: MultiSign
  project: ripple
  label: 'deployed by Ripple: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0xb60fa2ad48959c016fb7545d045aeb60086aca2a#code
  copies: 34
  family: 7d5e2ccb86db47cfc8cdc144cceb7e60
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a signer's key through setSigners, signed by two current signers, before that signer's account takes
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb60fa2ad48959c016fb7545d045aeb60086aca2a'
  file: src/contracts/MultiSign.sol
  line: 174
  has: address recovered = ECDSA.recover(digest, sigV[i], sigR[i], sigS[i]);
  says: execute recovers each signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0xb60fa2ad48959c016fb7545d045aeb60086aca2a'
  file: src/contracts/MultiSign.sol
  line: 176
  has: require(isSigner[recovered], "Address recovered from signature is not a signer.");
  says: each recovered address must be a stored signer
  for:
  - evidence-1
  - what
- id: sum
  source: '0xb60fa2ad48959c016fb7545d045aeb60086aca2a'
  file: src/contracts/MultiSign.sol
  line: 180
  has: require(signatureWeights >= quorum
  says: the signers' weights must reach the quorum
  for:
  - evidence-1
  - what
- id: ozrec
  source: '0xb60fa2ad48959c016fb7545d045aeb60086aca2a'
  file: lib/aave-address-book/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with plain ecrecover and asks no contract
  for:
  - what
- id: self
  source: '0xb60fa2ad48959c016fb7545d045aeb60086aca2a'
  file: src/contracts/MultiSign.sol
  line: 139
  has: require(msg.sender == address(this), "Only this contract can set signers after signature verification");
  says: setSigners can be called only by the contract itself, through execute
  for:
  - action
  - justification
  - what
- id: setter
  source: '0xb60fa2ad48959c016fb7545d045aeb60086aca2a'
  file: src/contracts/MultiSign.sol
  lines:
  - 138
  - 142
  has: setSigners_(_signers, _weights, _quorum);
  says: setSigners installs a new signer set, weights and quorum
  for:
  - action
  - justification
  - what
- id: signers
  call: '0xb60fa2ad48959c016fb7545d045aeb60086aca2a'
  fn: signers()(address[])
  is:
  - '0x46eb68d9ea5f69cd56b062898ae0b393fc4ccaf6'
  - '0x7458967dbbd70d5fa643f088340bd4326974e955'
  - '0xd1cff9fdf62d95c8a21dfb68885024797127a37d'
  says: three signers at the block
  for:
  - evidence-2
  - what
- id: quorum
  call: '0xb60fa2ad48959c016fb7545d045aeb60086aca2a'
  fn: quorum()(uint256)
  is: '2'
  says: the quorum is 2
  for:
  - action
  - what
- id: w1
  call: '0xb60fa2ad48959c016fb7545d045aeb60086aca2a'
  fn: signerWeight(address)(uint8)
  args:
  - '0x46Eb68d9Ea5f69Cd56B062898aE0b393Fc4CCAf6'
  is: '1'
  says: first signer has weight 1
  for:
  - action
  - what
- id: w2
  call: '0xb60fa2ad48959c016fb7545d045aeb60086aca2a'
  fn: signerWeight(address)(uint8)
  args:
  - '0x7458967DBBd70d5Fa643f088340bd4326974e955'
  is: '1'
  says: second signer has weight 1
  for:
  - action
  - what
- id: w3
  call: '0xb60fa2ad48959c016fb7545d045aeb60086aca2a'
  fn: signerWeight(address)(uint8)
  args:
  - '0xD1cff9fdf62D95c8A21DFb68885024797127A37D'
  is: '1'
  says: third signer has weight 1
  for:
  - action
  - what
- id: lasttx
  tx: '0x2807bee387315bb37aceeb54257c5e018783ad3794b740486a60c210267898a4'
  to: '0xb60fa2ad48959c016fb7545d045aeb60086aca2a'
  ok: true
  says: a call to execute that succeeded
  for:
  - evidence-2
- id: lastlog
  logs: '0xb60fa2ad48959c016fb7545d045aeb60086aca2a'
  topic: '0xe2c7cc05d6a250c8fb4d739ae5f31172a68a7d6c959f49711fee51c7099c8015'
  from: 24392285
  to: 24392285
  count: 1
  has: d1cff9fdf62d95c8a21dfb68885024797127a37d
  says: SignersChanged in that block installs the current signers
  for:
  - evidence-2
- id: team
  source: '0xb60fa2ad48959c016fb7545d045aeb60086aca2a'
  file: src/contracts/MultiSign.sol
  line: 12
  has: '@custom:security-contact bugs@ripple.com'
  says: the verified source names Ripple's security contact
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b60fa2ad, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ripple MultiSign: three signers of weight 1, quorum 2, ECDSA only; signers are replaced only
    through a quorum-signed execute, last done by tx 0x2807..98a4. PQ-17 notice, INFORMATIONAL from LOW: if two
    signers move to real code first, nothing can run again. Holds nothing. Team ripple from the verified source''s
    security contact, with a source check. Refuter agrees.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute recovers ECDSA signers with weights and quorum 2; setSigners only through execute; security contact names ripple"
  claims: "5e4aca50b655294330ff2b87d7bbf991ea6671b61fdb496c13777f134a23004e"
related: []
---

## What happens

This multisig runs a call only when signers reaching its quorum sign it with ECDSA; it has three signers of weight 1 and a quorum of 2. A signer whose account takes real code stops counting. If two do, nothing runs, not even a signer change.

## Evidence

- [execute](https://etherscan.io/address/0xb60fa2ad48959c016fb7545d045aeb60086aca2a#code) recovers each signature with ECDSA, requires a stored signer and sums the weights to the quorum.
- [The last signer change](https://etherscan.io/tx/0x2807bee387315bb37aceeb54257c5e018783ad3794b740486a60c210267898a4) installed today's three signers through execute and setSigners.

## Reviewer notes

### Mechanism

execute (MultiSign.sol, lines 149-191) builds an EIP-712 digest, recovers each signature with OpenZeppelin ECDSA.recover (plain ecrecover, ECDSA.sol line 148), requires each recovered address to be a stored signer in ascending order, sums their weights and requires the sum to reach quorum, then calls the destination. setSigners (lines 138-142) requires msg.sender to be the contract itself, so a new signer set is installed only through execute with a quorum of the current signers. At block 26,438,999 the set is three EOAs with no code, weight 1 each, quorum 2, nonce 5. If one signer moves to real code the other two can still rotate; if two move, execute and with it setSigners can never pass again. The contract holds no ETH and no RLUSD; it is not upgradeable and has no owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 34 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for signers with code: execute has none (lines 173-179), and ECDSA.recover calls only ecrecover (ECDSA.sol line 148).
- Ruled out: a direct path without signatures: setSigners accepts only the contract itself as caller (line 139); there is no owner or admin function.
- Ruled out: a break under EIP-8151 alone: ECDSA.recover forwards all gas to the precompile. The family's two replays that run out of gas under EIP-8151 are transactions of a copy at another address, not of this one, and belong to that copy's own row.
- Ruled out: RLUSD roles: hasRole on the RLUSD token returns false for this address for the admin, minter, burner, pauser, upgrader and clawbacker roles.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
