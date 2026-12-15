---
id: bcug-14da7b27-fixed-signer
format: 2
title: BCUG board actions stop if four of its fixed signers take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if four of the five fixed signers move to real code; keeping two plain keys avoids it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14da7b27b2e0fedefe0a664118b0c9bc68e2e9af'
  name: BCUG
  label: 'Blockchain Cuties: BCUG Token'
  code: verified
  code_url: https://etherscan.io/address/0x14da7b27b2e0fedefe0a664118b0c9bc68e2e9af#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 42
impact: liveness
action: 'Keep at least two board signer keys without real code: the signer set cannot be changed.'
evidence_level: source
checks:
- id: ecrecover
  source: '0x14da7b27b2e0fedefe0a664118b0c9bc68e2e9af'
  file: BCUG.sol
  line: 729
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with the ecrecover precompile and has no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: recover
  source: '0x14da7b27b2e0fedefe0a664118b0c9bc68e2e9af'
  file: BCUG.sol
  line: 1211
  has: address addr = operationHash.recover(signatures[i]);
  says: _verifySignatures recovers each co-signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: issigner
  source: '0x14da7b27b2e0fedefe0a664118b0c9bc68e2e9af'
  file: BCUG.sol
  line: 1212
  has: 'require(isSigner(addr), "AccessControl: recovered address is not signer");'
  says: each recovered address must be a stored signer
  for:
  - evidence-1
  - what
- id: twosigs
  source: '0x14da7b27b2e0fedefe0a664118b0c9bc68e2e9af'
  file: BCUG.sol
  line: 1204
  has: 'require(signatures.length >= 2, "AccessControl: not enough confirmations");'
  says: at least two co-signatures are required
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x14da7b27b2e0fedefe0a664118b0c9bc68e2e9af'
  file: BCUG.sol
  line: 1207
  has: recovered[0] = msg.sender;
  says: the sender counts as the first confirmation, and co-signers must differ from it (lines 1214-1216)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlysigner
  source: '0x14da7b27b2e0fedefe0a664118b0c9bc68e2e9af'
  file: BCUG.sol
  line: 786
  has: 'require(signers[msg.sender], "AccessControl: Access denied");'
  says: the sender of a board act must itself be a signer
  for:
  - what
- id: five
  source: '0x14da7b27b2e0fedefe0a664118b0c9bc68e2e9af'
  file: BCUG.sol
  line: 773
  has: 'require(allowedSigners.length == 5, "AccessControl: Invalid number of signers");'
  says: the constructor takes exactly five signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setonce
  source: '0x14da7b27b2e0fedefe0a664118b0c9bc68e2e9af'
  file: BCUG.sol
  line: 778
  has: signers[allowedSigners[i]] = true;
  says: the only write to the signer mapping, inside the constructor (lines 772-780)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: distinct
  source: '0x14da7b27b2e0fedefe0a664118b0c9bc68e2e9af'
  file: BCUG.sol
  line: 777
  has: 'require(!signers[allowedSigners[i]], "AccessControl: Signer address duplication");'
  says: the five signers are distinct, so three others besides any two co-signers can send
  for:
  - what
- id: mint
  source: '0x14da7b27b2e0fedefe0a664118b0c9bc68e2e9af'
  file: BCUG.sol
  line: 1065
  has: function mint(address target, uint256 amount, bytes[] memory signatures) external onlySigner {
  says: minting is a signed board act
  for:
  - what
- id: freeze
  source: '0x14da7b27b2e0fedefe0a664118b0c9bc68e2e9af'
  file: BCUG.sol
  line: 1089
  has: function freeze(address target, bytes[] memory signatures) external onlySigner {
  says: freezing an account is a signed board act
  for:
  - what
- id: burnfrozen
  source: '0x14da7b27b2e0fedefe0a664118b0c9bc68e2e9af'
  file: BCUG.sol
  line: 1131
  has: function burnFrozenTokens(address target, bytes[] memory signatures) external onlySigner {
  says: burning a frozen account's balance is a signed board act
  for:
  - what
- id: unpause
  source: '0x14da7b27b2e0fedefe0a664118b0c9bc68e2e9af'
  file: BCUG.sol
  line: 1166
  has: function unpause(bytes[] memory signatures) external onlySigner {
  says: unpausing is a signed board act
  for:
  - what
- id: pausegate
  source: '0x14da7b27b2e0fedefe0a664118b0c9bc68e2e9af'
  file: BCUG.sol
  line: 1195
  has: 'require(!paused(), "GovernanceToken: token transfer while paused");'
  says: mint, burn and every transfer require the token not to be paused
  for:
  - notes
- id: paused
  call: '0x14da7b27b2e0fedefe0a664118b0c9bc68e2e9af'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: signer-ff0d
  call: '0x14da7b27b2e0fedefe0a664118b0c9bc68e2e9af'
  fn: isSigner(address)(bool)
  args:
  - '0xff0d75a60a66b8e15da951945c23db34b45ae354'
  is: true
  says: 0xff0d…e354 is a signer
  for:
  - evidence-2
- id: signer-7290
  call: '0x14da7b27b2e0fedefe0a664118b0c9bc68e2e9af'
  fn: isSigner(address)(bool)
  args:
  - '0x7290490bc88a0fefc2a2976ea411750836e5d169'
  is: true
  says: 0x7290…d169 is a signer
  for:
  - evidence-2
- id: code-ff0d
  code: '0xff0d75a60a66b8e15da951945c23db34b45ae354'
  is: empty
  says: signer 0xff0d…e354 holds no real code
  for:
  - evidence-2
- id: code-7290
  code: '0x7290490bc88a0fefc2a2976ea411750836e5d169'
  is: empty
  says: signer 0x7290…d169 holds no real code
  for:
  - evidence-2
- id: capline
  source: '0x14da7b27b2e0fedefe0a664118b0c9bc68e2e9af'
  file: BCUG.sol
  line: 922
  has: 'require(totalSupply() + amount <= cap(), "ERC20Capped: cap exceeded");'
  says: minting stops at the cap
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-14da7b27, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from rotate-signer-before-migrating (LOW) to fixed-signer, INFORMATIONAL PQ-17 (confirmed):
    BCUG board actions stop if four of its fixed signers take real code. No function replaces BCUG''s five signers.
    The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignatures (BCUG.sol:1203-1225) needs 2 ecrecover'd signers besides an onlySigner sender; 5 signers set only in the constructor (773-778); paused() false; two signers codeless"
  claims: "566db663da511abab2ff81e3606cc57c6de51db9f20bc64c4e3a01367d18776b"
related: []
---

## What happens

Board acts on this token (mint, freeze, burn frozen funds, pause, unpause) need one signer to send and two others to sign with ECDSA. Not paused at the block; the five signers are fixed at deployment, so if four take real code these acts stop for good.

## Evidence

- [_verifySignatures](https://etherscan.io/address/0x14da7b27b2e0fedefe0a664118b0c9bc68e2e9af#code) recovers each signature with ECDSA, accepts only stored signers and needs two besides the sender.
- The [constructor](https://etherscan.io/address/0x14da7b27b2e0fedefe0a664118b0c9bc68e2e9af#code) sets exactly five signers and nothing changes them; two of them hold no real code at the block.

## Reviewer notes

### Mechanism

mint, mintBulk, freeze, unfreeze, freezeBulk, unfreezeBulk, burnFrozenTokens, freezeAndBurnTokens, pause and unpause are onlySigner (line 786) and call _verifySignatures (lines 1203-1225): at least two signatures, each recovered with the inlined ECDSA library (ecrecover, line 729), each required to be a stored signer (line 1212) and distinct from the sender and each other; then nonce++. Mint and burn pass _beforeTokenTransfer, which requires not paused (line 1195) and, for mint, the cap (line 922). The signer mapping is written only in the constructor (line 778), which takes exactly five signers (line 773). A signer with real code can still send, so the acts need two signers without real code. The contract is not upgradeable; the signer set and the cap have no setter.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: ECDSA.recover (lines 715-733) calls ecrecover only, and the source has no isValidSignature.
- Ruled out: a direct twin of the signed acts: every mint, freeze, burn, pause and unpause function calls _verifySignatures; the single-signer functions (withdrawERC20, approveERC721, approveERC1155, withdrawEth, withdrawTokenFromBalance) only move assets the contract holds, a different act.
- Ruled out: a proxy or implementation: the signers and cap are set in a constructor and the token runs at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
