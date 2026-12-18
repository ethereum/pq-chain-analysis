---
id: omniaccount-12734000-rotate-signer-before-migrating
format: 2
title: Omni account's listing signer must rotate before taking real code
status: candidate
severity: INFORMATIONAL
justification: Works until the oracle signer's account takes real code without ERC-1271; the owner can replace that
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12734000ad54caa03fbaddb1bb32171a8647de62'
  name: OmniAccount
  code: verified
  code_url: https://etherscan.io/address/0x12734000ad54caa03fbaddb1bb32171a8647de62#code
  copies: 2
  family: 578221cf59d1c3d036954a539b1848f1
  admin: '0x978a59bd2fb0b3f3d3ee635d1c7adf125893386f'
value:
  usd: 32
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the oracle signer with setOmniOracleSigner, or give its new code ERC-1271, before moving that key's
  account to real code.
evidence_level: source
checks:
- id: ora
  source: '0x12734000ad54caa03fbaddb1bb32171a8647de62'
  file: src/v1/CrossPostAccount.sol
  lines:
  - 84
  - 91
  has: OMNI_ORACLE_SIGNER, // Omni Oracle Signer
  says: isValidSignature accepts a signature of the stored oracle signer and returns the ERC-1271 magic value
  for:
  - evidence-1
  - justification
  - what
- id: own
  source: '0x12734000ad54caa03fbaddb1bb32171a8647de62'
  file: src/v1/CrossPostAccount.sol
  line: 89
  has: SignatureChecker.isValidSignatureNow(owner(), hash, signature)
  says: isValidSignature also accepts a signature of the owner
  for:
  - evidence-1
  - what
- id: pauseguard
  source: '0x12734000ad54caa03fbaddb1bb32171a8647de62'
  file: src/v1/CrossPostAccount.sol
  line: 81
  has: whenNotPaused
  says: isValidSignature works only while the contract is not paused
  for:
  - evidence-2
- id: market
  source: '0x12734000ad54caa03fbaddb1bb32171a8647de62'
  file: src/v1/CrossPostAccount.sol
  line: 39
  has: collection.setApprovalForAll(operator, approve);
  says: the account approves marketplace operators for its NFT collections
  for:
  - notes
- id: rotate
  source: '0x12734000ad54caa03fbaddb1bb32171a8647de62'
  file: src/v1/CrossPostAccount.sol
  lines:
  - 74
  - 76
  has: function setOmniOracleSigner(address newSigner) public onlyOwner
  says: the owner replaces the oracle signer
  for:
  - action
  - evidence-2
  - justification
- id: libver
  source: '0x12734000ad54caa03fbaddb1bb32171a8647de62'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  line: 2
  has: last updated v4.5.0
  says: the signature checker is OpenZeppelin 4.5.0
  for:
  - evidence-1
  - what
- id: ecdsafirst
  source: '0x12734000ad54caa03fbaddb1bb32171a8647de62'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 30
  - 33
  has: ECDSA.tryRecover(hash, signature)
  says: the checker tries ECDSA recovery first and accepts a match
  for:
  - evidence-1
  - justification
  - what
- id: fallback1271
  source: '0x12734000ad54caa03fbaddb1bb32171a8647de62'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 35
  - 40
  has: abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)
  says: when ECDSA does not match, the checker asks the signer through ERC-1271 with the full signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x12734000ad54caa03fbaddb1bb32171a8647de62'
  fn: OMNI_ORACLE_SIGNER()(address)
  is: '0x7199948a9e45c272e143b3aa87eeb44da1a4f994'
  says: the oracle signer is set
  for:
  - what
- id: signercode
  code: '0x7199948a9e45c272e143b3aa87eeb44da1a4f994'
  is: empty
  says: the oracle signer's account has no code
  for:
  - notes
- id: owner
  call: '0x12734000ad54caa03fbaddb1bb32171a8647de62'
  fn: owner()(address)
  is: '0x978a59bd2fb0b3f3d3ee635d1c7adf125893386f'
  says: the owner who can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x978a59bd2fb0b3f3d3ee635d1c7adf125893386f'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x978a59bd2fb0b3f3d3ee635d1c7adf125893386f'
  is: 50
  says: the owner has sent 50 transactions
  for:
  - notes
- id: paused
  call: '0x12734000ad54caa03fbaddb1bb32171a8647de62'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - evidence-2
- id: sale
  tx: '0xc23e0599011c2eb27d93f329b578946b50031adefedfa97e29a910d587537fb0'
  to: '0x00000000174b0ba12b89da994258020837ad8818'
  ok: true
  says: a marketplace purchase whose Seaport order names this account as offerer went through
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-12734000, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: speaks as if listings were active; the card must state the dormancy (no signature check
    seen since block 16,647,638 in Feb 2023, no calls in the 90 days to the block). (the card was edited after this
    answer)'
- who: reader-44, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Omni account oracle signer: OZ 4.5 SignatureChecker ECDSA first, owner can rotate; PQ-17 INFORMATIONAL,
    candidate. Refuter objected that what-1 implied active listings; fixed: what-1 now only says it answers ERC-1271
    with the oracle signer''s or owner''s signature.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. Omni account oracle signer: OZ 4.5 SignatureChecker ECDSA first, owner can rotate; PQ-17 INFORMATIONAL, candidate. Refuter objected that what-1 implied active listings; fixed: what-1 now only says it answers ERC-1271 with the oracle signer's or owner's signature."
  claims: "a058cf805104875e57e92ca689e11556c56688bd817dd584cf481c9c68970741"
related: []
---

## What happens

This account answers ERC-1271 checks by accepting a signature of its stored oracle signer or its owner. If that signer's account takes real code, its signatures count only when the new code answers ERC-1271; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x12734000ad54caa03fbaddb1bb32171a8647de62#code) accepts the stored oracle signer or the owner through OpenZeppelin 4.5's SignatureChecker, ECDSA first.
- [setOmniOracleSigner](https://etherscan.io/address/0x12734000ad54caa03fbaddb1bb32171a8647de62#code) lets the owner, an account without code, replace the signer; the contract is not paused.

## Reviewer notes

### Mechanism

isValidSignature (CrossPostAccount.sol, lines 78-95, whenNotPaused) returns the ERC-1271 magic value when SignatureChecker.isValidSignatureNow accepts the signature for OMNI_ORACLE_SIGNER or for owner(). The SignatureChecker is OpenZeppelin 4.5 (line 2): it calls ECDSA.tryRecover first (line 30) and, when the recovered address does not match, calls isValidSignature(bytes32,bytes) on the signer with the full signature (lines 35-40). Under EIP-8151 the recovery returns nothing for a signer with real code, so its signature counts only if its new code answers ERC-1271. setOmniOracleSigner (lines 74-76) is onlyOwner; at the block the owner is an account without code at a nonce of 50, the stored signer 0x7199948a9e45c272e143b3aa87eeb44da1a4f994 is an account without code at a nonce of 0, and the contract is not paused. The account approves marketplace operators for its collections (setApprovalForMarketplaces, lines 32-45); a real Seaport sale in transaction 0xc23e0599011c2eb27d93f329b578946b50031adefedfa97e29a910d587537fb0 names this address as the offerer, which is how Seaport comes to ask it through ERC-1271.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: erc1271: the library is OpenZeppelin SignatureChecker 4.5.0, which tries ECDSA before ERC-1271 (lines 30-40), not a code-first check, so a signer whose new code does not answer ERC-1271 loses the path.
- Ruled out: direct-path: no function of OmniAccount, CrossPostAccount or Rescuable approves a listing without a signature; setApprovalForMarketplaces only sets marketplace approvals, and receive and fallback are empty.
- Ruled out: path-closed: the contract is not paused, the oracle signer is set, and the owner that can pause, unpause and rotate is an account without code with a nonce of 50.
- Ruled out: breaks-by-itself: SignatureChecker forwards all gas to the recovery; the dossier lists no replay and no fixed gas amount.
- Ruled out: copies: the study counts 2 addresses with this code; the dossier names no other copy, and this card is about this address only.

### Questions

- Whose is the ETH this account holds: proceeds of depositors' NFT sales owed to them, or the operator's? Seaport pays a sale's proceeds to this account as offerer (transaction 0xc23e0599011c2eb27d93f329b578946b50031adefedfa97e29a910d587537fb0), and only the owner's withdrawETH (Rescuable.sol line 16) moves ETH out; nothing on chain says to whom it is owed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
