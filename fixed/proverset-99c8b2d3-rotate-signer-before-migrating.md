---
id: proverset-99c8b2d3-rotate-signer-before-migrating
format: 2
title: Prover set refuses prover keys whose accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a prover moves its account to real code; the admin can enable a new prover key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99c8b2d32707e6c9aae8ccd3040b7778d110173a'
  name: ProverSet
  project: taiko
  code: verified
  code_url: https://etherscan.io/address/0x0f50ed907e000b66ea1df8a98d4911dca13162c9#code
  proxy_of: '0x0f50ed907e000b66ea1df8a98d4911dca13162c9'
  copies: 1
  upgradeable: 'yes'
  admin: '0x856a2227db8fe6c204770e2fd2ccf7c753c86676'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Enable a new prover key with enableProver from the admin account before a prover's account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0f50ed907e000b66ea1df8a98d4911dca13162c9'
  file: contracts/team/proving/ProverSet.sol
  line: 123
  has: ECDSA.tryRecover(_hash, _signature)
  says: isValidSignature recovers the signer of the hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0f50ed907e000b66ea1df8a98d4911dca13162c9'
  file: contracts/team/proving/ProverSet.sol
  lines:
  - 124
  - 125
  has: isProver[recovered]
  says: the ERC-1271 magic value is returned only when the recovered address is on the prover list
  for:
  - evidence-1
  - justification
  - what
- id: oz-version
  source: '0x0f50ed907e000b66ea1df8a98d4911dca13162c9'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 2
  has: last updated v4.9.0
  says: the ECDSA library is OpenZeppelin 4.9
  for:
  - evidence-1
- id: enable
  source: '0x0f50ed907e000b66ea1df8a98d4911dca13162c9'
  file: contracts/team/proving/ProverSet.sol
  lines:
  - 68
  - 70
  has: isProver[_prover] = _isProver;
  says: enableProver adds or removes a prover key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: authorized
  source: '0x0f50ed907e000b66ea1df8a98d4911dca13162c9'
  file: contracts/team/proving/ProverSet.sol
  line: 34
  has: msg.sender != admin
  says: onlyAuthorized lets the admin call enableProver
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-read
  call: '0x99c8b2d32707e6c9aae8ccd3040b7778d110173a'
  fn: admin()(address)
  is: '0x5c2e6b2397bc889d703a09d6738b77060f676a3b'
  says: the admin that can enable provers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-code
  code: '0x5c2e6b2397bc889d703a09d6738b77060f676a3b'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-2
- id: admin-nonce
  nonce: '0x5c2e6b2397bc889d703a09d6738b77060f676a3b'
  is: 163
  says: the admin account has a nonce of 163, so it is live
  for:
  - action
  - evidence-2
  - justification
- id: withdraw-tko
  source: '0x0f50ed907e000b66ea1df8a98d4911dca13162c9'
  file: contracts/team/proving/ProverSet.sol
  lines:
  - 76
  - 77
  has: IERC20(tkoToken()).transfer(admin, _amount);
  says: the TAIKO it holds is withdrawn to its admin, the operator
  for:
  - whose
- id: tko-balance
  call: '0x10dea67478c5f8c5e2d90e5e9b26dbe60c54d800'
  fn: balanceOf(address)(uint256)
  args:
  - '0x99c8b2d32707e6c9aae8ccd3040b7778d110173a'
  is: '1000000000000000000'
  says: the contract holds 1 TAIKO
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x99c8b2d32707e6c9aae8ccd3040b7778d110173a'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: resolve-taiko
  call: '0x579f40d0be111b823962043702cabe6aaa290780'
  fn: getAddress(uint64,bytes32)(address)
  args:
  - '1'
  - '0x7461696b6f000000000000000000000000000000000000000000000000000000'
  is: '0x06a9ab27c7e2255df1815e6cc0168d7755feb19a'
  says: the address manager resolves 'taiko' to the inbox 0x06a9...b19a
  for:
  - what
- id: am-read
  call: '0x99c8b2d32707e6c9aae8ccd3040b7778d110173a'
  fn: addressManager()(address)
  is: '0x579f40d0be111b823962043702cabe6aaa290780'
  says: this prover set resolves names through 0x579f...0780
  for:
  - notes
- id: inbox-impl
  storage: '0x06a9ab27c7e2255df1815e6cc0168d7755feb19a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000038dd73fed93f8051e7a0ddd6fb3b9e7c25668187'
  says: the inbox runs implementation 0x38dd...8187
  for:
  - what
- id: inbox-no1271
  bytecode: '0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187'
  has: 1626ba7e
  absent: true
  says: the inbox's code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: inbox-no-propose
  bytecode: '0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187'
  has: ef16e845
  absent: true
  says: the inbox's code holds no proposeBlock(bytes,bytes) selector
  for:
  - notes
- id: not-paused
  call: '0x99c8b2d32707e6c9aae8ccd3040b7778d110173a'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - notes
- id: owner-nonce
  nonce: '0x856a2227db8fe6c204770e2fd2ccf7c753c86676'
  is: 94
  says: the owner who can upgrade has a nonce of 94
  for:
  - notes
- id: team
  source: '0x0f50ed907e000b66ea1df8a98d4911dca13162c9'
  file: contracts/team/proving/ProverSet.sol
  line: 19
  has: security@taiko.xyz
  says: the verified source names Taiko's security contact
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-99c8b2d3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Taiko ProverSet proxy: OZ 4.9 ECDSA against the prover list, admin can enable a new key; PQ-17
    INFORMATIONAL, dormant, a candidate with two open questions. Refuter agreed.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ProverSet isValidSignature uses OZ 4.9 tryRecover against isProver with no code-first path; the live admin can enableProver a new key, so it is a PQ-17 INFORMATIONAL notice. It is dormant because the resolved inbox has no ERC-1271 call; the open questions keep it a candidate."
  claims: "a09c2f261ff3edc492548644d5e6eba18c9a8532dee9983f6d4d0f6cbdba9902"
related: []
---

## What happens

It answers ERC-1271 for a hash a listed prover signed with ECDSA; a prover whose account takes real code stops counting, an EIP-7702 delegation keeps working. The admin can enable new keys. Dormant: the Taiko inbox it is wired to does not ask ERC-1271.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x0f50ed907e000b66ea1df8a98d4911dca13162c9#code) recovers the signer with OpenZeppelin 4.9 ECDSA and accepts it only if it is on the prover list.
- [enableProver](https://etherscan.io/address/0x0f50ed907e000b66ea1df8a98d4911dca13162c9#code) adds or removes a prover; its [admin](https://etherscan.io/address/0x5c2e6b2397bc889d703a09d6738b77060f676a3b) is an account without code with a nonce of 163.

## Reviewer notes

### Mechanism

The proxy runs ProverSet (implementation 0x0f50...62c9). isValidSignature (ProverSet.sol, lines 115-127) calls OpenZeppelin 4.9 ECDSA.tryRecover on the hash and returns the ERC-1271 magic value only when the recovered address is in isProver. Under EIP-8151 a prover whose account has real code recovers to nothing, so this contract stops vouching for its signatures. isProver is written by enableProver (lines 68-73), gated by onlyAuthorized (lines 33-38): the caller must be admin or admin's recipient(). admin is 0x5c2e...6a3b, an account without code with a nonce of 163. The UUPS upgrade is owner-only (EssentialContract.sol, line 150); the owner 0x856a...6676 is an account without code with a nonce of 94. The contract is not paused. It holds 1 TAIKO and no ETH; withdrawToAdmin sends the TAIKO to admin. Its addressManager 0x579f...0780 resolves 'taiko' to the inbox 0x06a9...b19a, whose implementation 0x38dd...8187 holds neither the ERC-1271 selector nor proposeBlock or proveBlock, which this implementation relays; so nothing in the Taiko inbox asks this check at the block. The path is dormant, not closed: the owner can upgrade this proxy, the addressManager can be repointed, and the inbox's owner, a contract, can upgrade the inbox.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-first path for provers with code: isValidSignature uses OpenZeppelin 4.9 ECDSA.tryRecover only (line 123), which tries ECDSA and never asks the prover's code; it is not OpenZeppelin 5.1+ SignatureChecker.
- Ruled out: a direct path for the same act (PQ-19, step 3): the act is this contract vouching for a message as signed by the prover set, and no function here approves a hash without a signature; proposeBlock and proveBlock (onlyProver on msg.sender, lines 40-43) relay other acts and the inbox's code has neither selector.
- Ruled out: signer-upgrade-only: the prover list is not fixed; enableProver lets the live admin account replace a key without an upgrade.
- Ruled out: a rated issue: no gas amount is fixed for the recovery (OpenZeppelin ECDSA uses a plain ecrecover with all gas) and the dossier lists no replay for this address.
- Ruled out: the copy at 0x68d30f47f19c07bccef4ac7fae2dc12fca3e0dc9 runs another ProverSet implementation (0xb882...9526) with its own admin and has its own card; this card covers this address only.

### Questions

- Which contract, if any, calls this address's isValidSignature at block 26,438,999? The Taiko inbox it resolves to does not; another caller would make the signed path live.
- Which provers are enabled at the block? Only ProverEnabled logs of this address show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
