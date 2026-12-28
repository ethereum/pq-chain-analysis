---
id: contract-9e2e9873-fixed-signer
format: 2
title: Noerra's starts and recoveries stop if the fixed KMS root takes real code
status: candidate
severity: INFORMATIONAL
justification: The fixed KMS root signs each certificate; if its account takes real code, callers cannot make it
  vouch and starts fail.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9e2e9873f1e07a1b31ead11558cb8a17d2bcc194'
  project: noerra
  code: bytecode
  code_url: https://etherscan.io/address/0x9e2e9873f1e07a1b31ead11558cb8a17d2bcc194#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Ask the KMS root's holder to keep its account free of real code, and deploy a new verifier with a new root
  before it does.
evidence_level: bytecode
checks:
- id: account-owner
  call: "0x9354726d1faa1f88748ee6ae1e9a67a02800ac43"
  fn: "human()(address)"
  is: "0x39b19fbb7284ed27b19d4b745905b9efea6fe8b9"
  says: "the agent account's owner is the account that deployed this verifier"
  for:
  - notes
- id: account-empty
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x9354726d1faa1f88748ee6ae1e9a67a02800ac43"
  is: 0
  says: "the agent account holds no USDC"
  for:
  - notes
- id: project-ref
  ref: https://github.com/withNoerra/noerra/blob/8fa960739f6e93927070cc6ea9a638ff8dfbaf2e/src/agents/NoerraKmsRecoveryVerifier.sol
  says: Noerra's own repository holds the KMS verifier source with the same certificate domain and checks
  for:
  - project
  - what
- id: kms-root
  call: '0x9e2e9873f1e07a1b31ead11558cb8a17d2bcc194'
  fn: kmsRoot()(address)
  is: '0xc5aa209912c571474d5c3cab9dd8ee8cc6e00ff5'
  says: kmsRoot() returns 0xc5aa209912c571474d5c3cab9dd8ee8cc6e00ff5 at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: kms-const
  bytecode: '0x9e2e9873f1e07a1b31ead11558cb8a17d2bcc194'
  has: 000000000000000000000000c5aa209912c571474d5c3cab9dd8ee8cc6e00ff5
  says: the KMS root address is a constant in the runtime code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: kms-check
  bytecode: '0x9e2e9873f1e07a1b31ead11558cb8a17d2bcc194'
  has: 7f000000000000000000000000c5aa209912c571474d5c3cab9dd8ee8cc6e00ff56001600160a01b03166140388a5f015160601b8360405160200161401892919061547a565b604051602081830303815290604052805190602001208b60800151614510565b6001600160a01b0316146140805760405162461bcd60e51b815260206004820152600f60248201526e4b4d5320636572746966696361746560881b6044820152606401610ad656
  says: the code compares the recovered signer with 0xc5aa...0ff5 and reverts KMS certificate
  for:
  - evidence-1
  - justification
  - what
- id: kms-string
  bytecode: '0x9e2e9873f1e07a1b31ead11558cb8a17d2bcc194'
  has: 4b4d53206365727469666963617465
  says: the runtime code carries the KMS certificate revert string
  for:
  - evidence-1
  - what
- id: ecrecover-call
  bytecode: '0x9e2e9873f1e07a1b31ead11558cb8a17d2bcc194'
  has: 60019060a0016020604051602081039080840390855afa
  says: the certificate recovery calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: kms-cert
  call: '0x9e2e9873f1e07a1b31ead11558cb8a17d2bcc194'
  fn: registerPaid(bytes,bytes32,uint256,bytes32)(bytes32)
  args:
  - '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000052293d8fda06b54940fea6b3521ca4d3476312c500000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000000000000000004104e52482278e3fac2749d9a248d8ee26554da9255ec02e2e158f01c442cbf3e2b3e47a29be3fc3446982b0ee3aa2a49a916a5372a73b80ddb0217d9a658eee2cc1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041044b092161d15f0c1dc70428cd406eaab5ec0d35f1c3cbacb25c419a4f849b4c0e7c0f97f68b58d1276cd197cd6b572457783ae136112074f80c1da0b3b2e4f53300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004140c78df1423c25f3d2e4f2488d6dbbf650fc4c6cff42545de9f9acb7bd32eb603ef6d697d28cd51c2ac4e3a346410644b0b5c1ba554de926e2723e6f9baadff61b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041abd9b8c4dc87da6d59adb665228ee853b2ed41b182e4595b68e3de320974cd8e3ee3c317a20fb6ec63794d5e6d3ee90bf46303e3385385d461b26ddda1e78d281b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041fbfd208f27320c7424a9053a4522f758b94b23c01fab13a65e9ff3f6cdfb261b5b3895f92ba9add1839cfb2fbd9de217e30b3df7de7c124638ade09bbc79b0221b00000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 26438998
  - '0xd744e74105e5b91ddbf2d177b155376dc1d3f0d2df377a9c95056e9b1a2fedba'
  reverts_with: KMS certificate
  says: a certificate that passes the app and derived-key checks reverts at the KMS certificate check
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: root-code
  code: '0xc5aa209912c571474d5c3cab9dd8ee8cc6e00ff5'
  is: empty
  says: the KMS root address has no code at the block
  for:
  - action
  - what
- id: root-nonce
  nonce: '0xc5aa209912c571474d5c3cab9dd8ee8cc6e00ff5'
  is: 0
  says: the KMS root account has never sent a transaction
  for:
  - what
- id: factory
  call: '0x9e2e9873f1e07a1b31ead11558cb8a17d2bcc194'
  fn: applicationFactory()(address)
  is: '0xc3eb5cbd5f2013e8a879e2ab004663623f983348'
  says: the verifier points at application factory 0xc3eb...3348
  for:
  - notes
  - project
- id: project-source
  source: '0xc3eb5cbd5f2013e8a879e2ab004663623f983348'
  file: src/agents/NoerraKmsApplicationPolicy.sol
  line: 41
  has: contract NoerraKmsApplicationFactory {
  says: the factory's verified source is Noerra's own NoerraKmsApplicationFactory
  for:
  - project
- id: factory-hash
  call: '0x9e2e9873f1e07a1b31ead11558cb8a17d2bcc194'
  fn: factoryCodeHash()(bytes32)
  is: '0x84360d50164e4af984dd703ade8e3db17347b7dc994feda4bb0d07315ffd2592'
  says: the factory code hash it requires is 0x8436...2cf6
  for:
  - notes
- id: key-purpose
  call: '0x9e2e9873f1e07a1b31ead11558cb8a17d2bcc194'
  fn: KEY_PURPOSE()(string)
  is: noerra-recovery-proof-v1
  says: the certificate purpose is Noerra's recovery proof
  for:
  - what
- id: reg-claim
  selector: '0x9e2e9873f1e07a1b31ead11558cb8a17d2bcc194'
  fn: registerAndClaimStart(address,bytes32,uint256,uint256,bytes,uint256,bytes32)
  says: the contract has the start-claim registration function
  for:
  - what
- id: reg-fund
  selector: '0x9e2e9873f1e07a1b31ead11558cb8a17d2bcc194'
  fn: registerAndFundStart(address,bytes32,address,address,uint256,uint256,bytes,uint256,bytes32,bool,uint256)
  says: the contract has the start-funding registration function
  for:
  - what
- id: reg-complete
  selector: '0x9e2e9873f1e07a1b31ead11558cb8a17d2bcc194'
  fn: registerAndCompleteStart(address,uint256,bytes32,bytes32,bytes32,bytes,uint256,bytes32,bool)
  says: the contract has the start-completion registration function
  for:
  - what
- id: reg-recover
  selector: '0x9e2e9873f1e07a1b31ead11558cb8a17d2bcc194'
  fn: registerAndRecover(address,address,bytes,bytes32,uint256,bytes32,uint256)
  says: the contract has the recovery registration function
  for:
  - what
- id: upgrade-absent
  selector: '0x9e2e9873f1e07a1b31ead11558cb8a17d2bcc194'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo selector
  for:
  - action
  - justification
- id: erc1271-absent
  selector: '0x9e2e9873f1e07a1b31ead11558cb8a17d2bcc194'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 selector
  for:
  - notes
- id: tx1
  tx: '0x5893c137639fe1734f980aa24defd6c9f04bbe0eef1fe86ad4366eb42ca61180'
  to: '0x9e2e9873f1e07a1b31ead11558cb8a17d2bcc194'
  ok: true
  says: a real start-claim registration transaction succeeded
  for:
  - evidence-2
  - what
- id: claim-log
  logs: '0x9e2e9873f1e07a1b31ead11558cb8a17d2bcc194'
  topic: '0x4f9af6ae565018873e6912e228ba57e6d50ac0fc799baa752e22439edbb19cf9'
  from: 26206848
  to: 26206848
  min: 1
  has: 9354726d1faa1f88748ee6ae1e9a67a02800ac43
  says: the transaction recorded a start claim for account 0x9354...ac43
  for:
  - evidence-2
  - what
- id: account-verifier
  call: '0x9354726d1faa1f88748ee6ae1e9a67a02800ac43'
  fn: recoveryVerifier()(address)
  is: '0x9e2e9873f1e07a1b31ead11558cb8a17d2bcc194'
  says: the agent account names this contract as its recovery verifier at the block
  for:
  - action
  - evidence-3
  - what
- id: fence
  call: '0x9e2e9873f1e07a1b31ead11558cb8a17d2bcc194'
  fn: startFenceEnabled(address)(bool)
  args:
  - '0x9354726d1faa1f88748ee6ae1e9a67a02800ac43'
  is: true
  says: the account is fenced to its start claim on this verifier
  for:
  - evidence-3
  - what
- id: claim-current
  call: '0x9e2e9873f1e07a1b31ead11558cb8a17d2bcc194'
  fn: startClaimCurrent(address)(bool)
  args:
  - '0x9354726d1faa1f88748ee6ae1e9a67a02800ac43'
  is: false
  says: the account's old start claim has expired at the block
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: EIP-8151 rejects ecrecover for an account with real code unless its own code vouched in that transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9e2e9873, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-174, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Noerra KMS recovery verifier: the certificate check recovers the signer with ecrecover and compares
    it with the fixed KMS root 0xc5aa…0ff5 (an account with no code and nonce 0, constant in the code, no upgrade
    selector); agent account 0x9354…ac43 names this contract as its recoveryVerifier and its start claim has expired
    while the fence is on, so a new claim needs a KMS certificate that the caller submits and cannot make the root
    vouch (unfixed third-party, INFORMATIONAL as a migration notice, impact liveness). The refuter agreed, no objection;
    no corrections.'
- who: "reader-174"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the certificate check recovers the signer with ecrecover and requires the fixed KMS root 0xc5aa\u20260ff5 (no code, nonce 0, constant, no upgrade); the caller submits the certificate and cannot make the root vouch (third-party), so registrations stop."
  claims: "566a6bf320203c5c2fe70fbe3eb69fe0c143b0ac84e13db691aac9852bfe9fe6"
- who: "CPerezz:lead-01a252b1.TeamNames4199, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the certificate and KMS-root checks re-run ok, and the project claim (noerra) is now also backed by a re-run source check: the application factory's verified source is Noerra's own NoerraKmsApplicationFactory, beside the prior ref."
  claims: "c698c12d28218e0640905f9d03d9c81434ae207f927cc1fc0bf3f390d86a8608"
related: []
---

## What happens

This verifier registers KMS certificates for Noerra agent starts and recoveries. It recovers each certificate's signer and requires the fixed KMS root 0xc5aa…0ff5. If the root's account takes real code, registrations fail and callers cannot make it vouch; an EIP-7702 delegation still works.

## Evidence

- The [contract's code page](https://etherscan.io/address/0x9e2e9873f1e07a1b31ead11558cb8a17d2bcc194#code) shows the KMS certificate check against the fixed root 0xc5aa…0ff5.
- [A start-claim transaction](https://etherscan.io/tx/0x5893c137639fe1734f980aa24defd6c9f04bbe0eef1fe86ad4366eb42ca61180) registered a KMS certificate for agent account 0x9354…ac43.
- [Agent account 0x9354…ac43](https://etherscan.io/address/0x9354726d1faa1f88748ee6ae1e9a67a02800ac43#code) names this contract as its recovery verifier.

## Reviewer notes

### Mechanism

All register entry points (register, registerPaid, registerAndClaimStart, registerAndClaimPaidStart, registerAndFundStart, registerAndCompleteStart, registerAndRecover, registerAndRecoverDirectPaid, registerAndRecoverForOperator, registerAndCompletePaidRecovery) run through _register or _registerPaid and _authenticate(quote, commitment, fresh, policy, fee) before storing registrations[keccak256(quote)]. _authenticate decodes the Certificate tuple, checks applicationFactory.applications(c.app) against the policy hash for the role, then recovers three signatures with ECDSA.recover (staticcall to 0x01 with all gas): the derived-key certificate must recover the app key's address, the KMS certificate must recover kmsRoot (0xc5aa209912c571474d5c3cab9dd8ee8cc6e00ff5), and the action signature must recover the derived key. kmsRoot is an immutable returned by kmsRoot() and pushed into the runtime code; no upgrade selector exists. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so the KMS certificate check fails for every new registration once the root's account takes real code. Accounts read verify and verifyPaid, which check stored registrations only (valid for WINDOW = 128 blocks), so no new recovery, activation or start can be registered. Agent account 0x9354726d...ac43 names this contract as its recoveryVerifier at the block; its code embeds that address.

Who reads it. All code and storage to block 26,700,000 searched: 30 contracts hold this address, 29 of them agent accounts like 0x9354726d. All 29 belong to 0x39b19fbb, which deployed this verifier too, and hold no USDC. So no one else's funds wait on it (the census on #6070).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature selector in the code.
- Ruled out: Replaceable key: kmsRoot() returns the immutable 0xc5aa...0ff5, a PUSH32 constant in the runtime code; no upgradeTo selector; the dossier reads upgradeable: no and no admin.
- Ruled out: Empty-answer match: the KMS check compares the recovered address with the non-zero root; when the precompile returns nothing the check fails, so a junk signature does not pass.
- Ruled out: Another path: verify and verifyPaid read stored registrations only; the register entry points all run through _authenticate, so a quote cannot be registered without the KMS certificate.
- Ruled out: In use: a real registerAndClaimPaidStart transaction succeeded (0x5893...1180); account 0x9354...ac43 names this contract as recoveryVerifier at the block, is fenced to its start claim (startFenceEnabled true) and its old claim has expired (startClaimCurrent false).

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: project backed (#4199).
- 2026-12-28: #6070: its readers were searched and named; all belong to the account that deployed this verifier.
