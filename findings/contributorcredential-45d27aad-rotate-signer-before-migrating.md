---
id: contributorcredential-45d27aad-rotate-signer-before-migrating
format: 2
title: Credential permits stop for a roles signer whose code answers no ERC-1271
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code that answers no ERC-1271; the root can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45d27aad24227b8d9b6089c1d2e0575e284f781b'
  name: ContributorCredential
  project: bittrees
  code: verified
  code_url: https://etherscan.io/address/0x45d27aad24227b8d9b6089c1d2e0575e284f781b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Set a new roles signer with setRolesSigner before that key's account takes real code, or give the account's
  new code an ERC-1271 answer.
evidence_level: source
checks:
- id: permit-check
  source: '0x45d27aad24227b8d9b6089c1d2e0575e284f781b'
  file: ContributorCredential.sol
  line: 76
  has: SignatureChecker.isValidSignatureNow(rolesSigner
  says: the operator permit is checked against the stored roles signer through the signature helper
  for:
  - evidence-1
  - what
- id: consent-check
  source: '0x45d27aad24227b8d9b6089c1d2e0575e284f781b'
  file: ContributorCredential.sol
  line: 115
  has: SignatureChecker.isValidSignatureNow(recipient
  says: the recipient's consent is checked against the recipient through the same helper
  for:
  - evidence-1
  - what
- id: branch
  source: '0x45d27aad24227b8d9b6089c1d2e0575e284f781b'
  file: SignatureChecker.sol
  lines:
  - 33
  - 38
  has: if (signer.code.length == 0)
  says: the helper recovers an empty-code account with ECDSA and asks an account with code through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x45d27aad24227b8d9b6089c1d2e0575e284f781b'
  file: ContributorCredential.sol
  lines:
  - 67
  - 69
  has: if(msg.sender!=rootAuthority) revert InvalidConsent()
  says: only the root can store a new roles signer, and the call bumps the epoch
  for:
  - action
  - justification
- id: root-bypass
  source: '0x45d27aad24227b8d9b6089c1d2e0575e284f781b'
  file: ContributorCredential.sol
  line: 51
  has: if(msg.sender!=rootAuthority) _checkRole(role)
  says: the root's own calls pass every role gate, so its direct actions need no signature
  for:
  - what
- id: direct-fns
  source: '0x45d27aad24227b8d9b6089c1d2e0575e284f781b'
  file: ContributorCredential.sol
  line: 118
  has: function issue(address recipient
  says: issue runs directly under the issuer role gate
  for:
  - what
- id: project
  source: '0x45d27aad24227b8d9b6089c1d2e0575e284f781b'
  file: ContributorCredential.sol
  line: 41
  has: ERC721("Bittrees Contributor Credential","BCC")
  says: the collection's own name is Bittrees Contributor Credential
  for:
  - project
- id: roles-signer
  call: '0x45d27aad24227b8d9b6089c1d2e0575e284f781b'
  fn: rolesSigner()(address)
  is: '0xb59ee6d9cc1fb532d3d1a2f590681e22e4ed6a49'
  says: the stored roles signer at the block
  for:
  - evidence-2
- id: signer-code
  code: '0xb59ee6d9cc1fb532d3d1a2f590681e22e4ed6a49'
  is: empty
  says: the roles signer's account holds no code
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0xb59ee6d9cc1fb532d3d1a2f590681e22e4ed6a49'
  is: 0
  says: the roles signer has never sent a transaction
  for:
  - evidence-2
- id: root
  call: '0x45d27aad24227b8d9b6089c1d2e0575e284f781b'
  fn: rootAuthority()(address)
  is: '0x1b6c450fadb7c77191f152473fc2f79dc515fa77'
  says: the root that can replace the roles signer
  for:
  - evidence-2
- id: safe-version
  call: '0x1b6c450fadb7c77191f152473fc2f79dc515fa77'
  fn: VERSION()(string)
  is: 1.4.1
  says: the root is a Safe 1.4.1 wallet
  for:
  - evidence-2
- id: safe-threshold
  call: '0x1b6c450fadb7c77191f152473fc2f79dc515fa77'
  fn: getThreshold()(uint256)
  is: 1
  says: one Safe owner can move the root
  for:
  - evidence-2
- id: epoch
  call: '0x45d27aad24227b8d9b6089c1d2e0575e284f781b'
  fn: authorityEpoch()(uint256)
  is: 0
  says: 'setRolesSigner was never called: the stored signer is the deployment-initial key'
  for:
  - notes
- id: issued
  call: '0x45d27aad24227b8d9b6089c1d2e0575e284f781b'
  fn: nextId()(uint256)
  is: 2
  says: one credential has been issued
  for:
  - evidence-3
- id: holder
  call: '0x45d27aad24227b8d9b6089c1d2e0575e284f781b'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xe5350d96fc3161bf5c385843ec5ee24e8b465b2f'
  says: the issued credential is held by one of the root Safe's owners
  for:
  - evidence-3
- id: latest-tx
  tx: '0x5046205ee99b711fafb4e4f2f0ed09f885a91e3699ef8e470ae99547ee519f96'
  to: '0x1b6c450fadb7c77191f152473fc2f79dc515fa77'
  ok: true
  says: the latest transaction the study traced is the root Safe's execution call and did not revert
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-45d27aad, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ContributorCredential (verified source): both signature checks - the roles signer''s operator
    permit and the recipient''s consent - run through OpenZeppelin 5.6 SignatureChecker, which asks any account
    holding code through ERC-1271 and recovers only empty-code accounts with ecrecover, so the stored roles signer
    (a codeless nonce-0 EOA, presumed live) stops verifying only if its account takes code that answers no ERC-1271,
    and the card says exactly that rather than the plain refusal shape. PQ-17, INFORMATIONAL (the row was LOW):
    unlike the sibling shape ethmerkledistributor-de20403d (a claimant with a direct unsigned claim path, rightly
    PQ-19), here the credential exists only as the signer''s signature - no unsigned alternative - so the stored-signer
    notice is the fitting issue, narrowed by the ERC-1271 branch. Corrections: the row''s old claim (the key holder
    rotates it) was wrong twice and the card fixes both - rotation is the root''s call (setRolesSigner, root-only,
    on a live 1-of-2 Safe that has never rotated, epoch 0), and plain rotation is not required while the account
    answers ERC-1271. The root Safe''s owners (2, one the credential holder) were checked by the refuter beyond
    the author''s checks. Who holds the signer key is not shown on chain; the action addresses the root. Refuter
    agreed with no objections (13 attempts, its own Safe-owner and ERC-1271 checks); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the verified source (ContributorCredential 76, 115, 67-69, 51, 118; SignatureChecker 33-39) and the brief's re-run node checks; PQ-17 fits a stored root-replaceable key; no duplicates."
  claims: "3662ed1c243f30bd1cd234339c06cc5c988878c9c36acee992c50b3a8ca4257e"
related: []
---

## What happens

Issuing, amending or replacing a credential runs on the root's direct call or a stored roles signer's permit; issuing or amending also needs the recipient's consent. Both checks ask an account with code through ERC-1271 and recover only empty accounts, so only code answering no ERC-1271 stops.

## Evidence

- The [verified source](https://etherscan.io/address/0x45d27aad24227b8d9b6089c1d2e0575e284f781b#code) checks the permit and the consent through one helper: accounts with code are asked through ERC-1271.
- At the block the stored signer holds no code and never sent a transaction, and the root is a 1-of-2 [Safe](https://etherscan.io/address/0x1b6c450fadb7c77191f152473fc2f79dc515fa77).
- One credential exists; [a Safe owner](https://etherscan.io/address/0xe5350d96fc3161bf5c385843ec5ee24e8b465b2f) holds it.

## Reviewer notes

### Mechanism

ContributorCredential, an ERC-721 of non-transferable credentials, checks two signatures through OpenZeppelin 5.6's SignatureChecker. The operator permit: _authorize (line 76) checks the stored rolesSigner against the EIP-712 action digest; the four permit wrappers (lines 84-99) call it. The recipient's consent: _consent (line 115) checks the recipient; every issuance and amendment runs it. The helper (SignatureChecker.sol 32-39) branches on signer.code.length: an empty-code account is recovered with ECDSA; an account with code is staticcalled for isValidSignature and must return the magic value. EIP-8151 flips no answer: ecrecover runs only for empty-code accounts, which the change still recovers, and accounts with code were already asked through ERC-1271. The notice covers an account that takes real code answering no ERC-1271: the permit wrappers then revert until the root calls setRolesSigner (lines 67-70, rootAuthority only); the root's direct functions (issue line 118, amend 127, setStanding 134, replace 147) need no permit, as onlyOperator (lines 50-53) lets rootAuthority through. A recipient whose code answers no ERC-1271 cannot be issued or amended; an issued credential stays, and renounce (line 140) needs none. At the block: the signer 0xb59ee6d9…6a49 has no code and nonce 0 (presumed live); the root 0x1b6c450f…fa77 is a Safe 1.4.1, threshold 1 of 2; authorityEpoch 0 (never rotated); one credential exists, held by 0xe5350d96…5b2f.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The change flips no verification answer here: the helper routes every account with code to ERC-1271 (as today) and runs ecrecover only for empty-code accounts, which the change still recovers. What remains is the notice above: code that answers no ERC-1271.
- Ruled out: A 7702 delegation is code for the helper's branch: a delegated signer is asked through ERC-1271 today as well, so the change neither helps nor hurts it.
- Ruled out: The recipient's consent check (line 115) shares the helper and is the entry-by-own-signature shape (PQ-21), a separate root issue; the change flips no answer for it either.
- Ruled out: No fixed gas: tryRecover forwards all gas to the precompile and the scan found no constant gas there, so nothing fails on activation day.
- Ruled out: Nothing is locked even if every signature check stopped: the root's direct functions need no permit, the contract holds no ETH or priced tokens, and renounce needs no signature.
- Ruled out: The credential's holder is one of the root Safe's owners; that Safe's own ECDSA owner keys are a wallet-owner-keys matter for it, not this contract.
- Ruled out: The latest transaction the study traced (0x5046205e…, block 26,215,252) is the root Safe's execution call; it did not revert.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
