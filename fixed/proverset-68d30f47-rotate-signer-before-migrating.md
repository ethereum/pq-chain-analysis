---
id: proverset-68d30f47-rotate-signer-before-migrating
format: 2
title: Prover set refuses prover keys whose accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a prover moves its account to real code; the admin multisig can enable a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x68d30f47f19c07bccef4ac7fae2dc12fca3e0dc9'
  name: ProverSet
  code: verified
  code_url: https://etherscan.io/address/0xb8826b144eb895efe2923b61b3b117b1298a9526#code
  proxy_of: '0xb8826b144eb895efe2923b61b3b117b1298a9526'
  copies: 4
  family: 4c3aa0af937e81d619249a47bcbaa682
  upgradeable: 'yes'
  admin: '0x0f026a3efe44e0fe34b87375efe69b16c05d0438'
value:
  usd: 161
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Enable a new prover key with enableProver from the admin multisig before a prover's account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb8826b144eb895efe2923b61b3b117b1298a9526'
  file: contracts/layer1/provers/ProverSetBase.sol
  line: 121
  has: ECDSA.tryRecover(_hash, _signature)
  says: isValidSignature recovers the signer of the hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb8826b144eb895efe2923b61b3b117b1298a9526'
  file: contracts/layer1/provers/ProverSetBase.sol
  lines:
  - 122
  - 123
  has: isProver[recovered]
  says: the ERC-1271 magic value is returned only when the recovered address is on the prover list
  for:
  - evidence-1
  - what
- id: enable
  source: '0xb8826b144eb895efe2923b61b3b117b1298a9526'
  file: contracts/layer1/provers/ProverSetBase.sol
  lines:
  - 79
  - 81
  has: isProver[_prover] = _isProver;
  says: enableProver adds or removes a prover key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: authorized
  source: '0xb8826b144eb895efe2923b61b3b117b1298a9526'
  file: contracts/layer1/provers/ProverSetBase.sol
  line: 40
  has: msg.sender == admin ||
  says: onlyAuthorized lets the admin call enableProver
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw-eth
  source: '0xb8826b144eb895efe2923b61b3b117b1298a9526'
  file: contracts/layer1/provers/ProverSetBase.sol
  lines:
  - 92
  - 93
  has: LibAddress.sendEtherAndVerify(admin, _amount);
  says: the ETH it holds is withdrawn to its admin, the operator
  for:
  - whose
- id: admin
  call: '0x68d30f47f19c07bccef4ac7fae2dc12fca3e0dc9'
  fn: admin()(address)
  is: '0x9cbee534b5d8a6280e01a14844ee8af350399c7f'
  says: the admin that can enable provers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe-threshold
  call: '0x9cbee534b5d8a6280e01a14844ee8af350399c7f'
  fn: getThreshold()(uint256)
  is: 4
  says: the admin is a Safe that needs 4 owner signatures
  for:
  - evidence-2
  - justification
- id: safe-nonce
  call: '0x9cbee534b5d8a6280e01a14844ee8af350399c7f'
  fn: nonce()(uint256)
  is: 150
  says: the admin Safe has executed 150 transactions, so it is live
  for:
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x68d30f47f19c07bccef4ac7fae2dc12fca3e0dc9'
  is: 1607619400233548
  says: the contract holds about 0.0016 ETH
  for:
  - whose
- id: inbox
  call: '0x68d30f47f19c07bccef4ac7fae2dc12fca3e0dc9'
  fn: inbox()(address)
  is: '0x06a9ab27c7e2255df1815e6cc0168d7755feb19a'
  says: the inbox this prover set is wired to
  for:
  - what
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
- id: only-prover
  source: '0xb8826b144eb895efe2923b61b3b117b1298a9526'
  file: contracts/layer1/provers/ProverSetBase.sol
  line: 47
  has: require(isProver[msg.sender], PERMISSION_DENIED());
  says: prover calls are gated on msg.sender, not a signature
  for:
  - what
- id: prove-direct
  source: '0xb8826b144eb895efe2923b61b3b117b1298a9526'
  file: contracts/layer1/provers/ProverSet.sol
  line: 41
  has: function proveBatches(bytes calldata _params, bytes calldata _proof) external onlyProver
  says: proving is a direct call by a listed prover
  for:
  - notes
- id: entry-impl
  storage: '0x9f9d2fc7abe74c79f86f0d1212107692430eef72'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000052d6fc6f6db9e370c336f64f61ff3c29568d1859'
  says: the entrypoint runs implementation 0x52d6fc6f…
  for:
  - what
- id: entry-no1271
  bytecode: '0x52d6fc6f6db9e370c336f64f61ff3c29568d1859'
  has: 1626ba7e
  absent: true
  says: the entrypoint's code holds no ERC-1271 selector
  for:
  - what
- id: inbox-owner
  call: '0x06a9ab27c7e2255df1815e6cc0168d7755feb19a'
  fn: owner()(address)
  is: '0x75ba76403b13b26ad1bec70d6ee937314eeacd0a'
  says: the inbox's owner, who can upgrade it
  for:
  - what
- id: inbox-owner-code
  code: '0x75ba76403b13b26ad1bec70d6ee937314eeacd0a'
  is: contract
  says: the inbox's owner is a contract
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-68d30f47, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3 / direct-path: say plainly the signed path is dormant: neither the inbox nor the entrypoint
    asks ERC-1271 today, and proposing and proving (onlyProver on msg.sender) keep working for a migrated prover;
    what-3: name who could reopen the path: the inbox''s owner contract 0x75ba7640… by upgrading the inbox to ask
    ERC-1271 again (the card was edited after this answer)'
- who: reader-17, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Taiko ProverSet proxy (verified): isValidSignature accepts a hash signed with ECDSA by a listed
    prover; the live admin (4-of-6 Safe, nonce 150) can enable new provers without an upgrade: moved to rotate-signer-before-migrating.
    Refuter objected that the card did not say the path is dormant: corrected by the reader (neither the inbox nor
    the entrypoint asks ERC-1271; proving is a direct call gated on msg.sender; only the inbox''s owner contract
    could reopen it by upgrade), with checks added. Holds 151 USDC. Candidate. PQ-17, INFORMATIONAL.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Taiko ProverSet proxy (verified): isValidSignature accepts a hash signed with ECDSA by a listed prover; the live admin (4-of-6 Safe, nonce 150) can enable new provers without an upgrade: moved to r..."
  claims: "8680dd28e1bc44c18ac357cf24040ea3c75c70e59dd07b513dc61e8c9128ef25"
related: []
---

## What happens

It answers ERC-1271 for a hash a listed prover signed with ECDSA. A prover whose account takes real code stops counting; EIP-7702 delegation works. The admin can enable new keys. Dormant: neither inbox nor entrypoint asks ERC-1271; only the inbox's owner could reopen it by upgrade.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xb8826b144eb895efe2923b61b3b117b1298a9526#code) recovers the signer with ECDSA and accepts it only if it is on the prover list.
- [enableProver](https://etherscan.io/address/0xb8826b144eb895efe2923b61b3b117b1298a9526#code) adds or removes a prover; its [admin](https://etherscan.io/address/0x9cbee534b5d8a6280e01a14844ee8af350399c7f) is a 4-of-6 Safe.

## Reviewer notes

### Mechanism

The proxy runs ProverSet (implementation 0xb882...9526). isValidSignature (ProverSetBase.sol, lines 113-125) calls ECDSA.tryRecover on the hash and returns the ERC-1271 magic value only when the recovered address is in the isProver mapping. Under EIP-8151 a prover whose account has real code recovers to nothing, so this contract stops vouching for its signatures. The isProver mapping is written by enableProver (line 79), gated by onlyAuthorized (line 40): the caller must be admin, or the recipient() of admin. admin is 0x9cbe...9c7f, a Safe 1.4.1 with 4 of 6 owners and nonce 150, so it is live. The functions that relay proposals and proofs (proposeBatch, proveBatches and the Ontake calls) check msg.sender against isProver, not a signature, so they are not affected. The UUPS upgrade is owner-only; the owner 0x0f02...0438 is an account without code that has sent 200 transactions. At block 26,438,999 the contract is not paused and holds 151 USDC and about 0.0016 ETH, no TAIKO bond token. The Taiko inbox it is wired to (0x06a9...b19a) runs implementation 0x38dd...8187, whose code holds no ERC-1271 selector, so the inbox does not ask this check at the block; the recoveries recorded in 2024 came from an earlier proposeBlock flow that named this address as assigned prover.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: signer-upgrade-only: the prover list is not fixed; enableProver (line 79) lets the live admin Safe replace a key without an upgrade, so the root issue is rotate-signer-before-migrating.
- Ruled out: ERC-1271 for provers with code: isValidSignature uses ECDSA.tryRecover only (line 121) and never asks a prover contract.
- Ruled out: direct paths: proposeBatch, proveBatches and the other relay functions use onlyProver on msg.sender (lines 46-48), so a prover with real code still calls them directly.
- Ruled out: a rated issue: no gas amount is fixed for the recovery (OpenZeppelin ECDSA forwards all gas) and no replay is listed in the dossier for this family.

### Questions

- Which contract, if any, still asks this address's isValidSignature at block 26,438,999? The inbox's implementation holds no ERC-1271 selector; logs or traces of callers would settle whether the signed path is dormant.
- The row says 4 addresses run this code; the dossier lists none. Which copies are in use, and what does each hold?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
