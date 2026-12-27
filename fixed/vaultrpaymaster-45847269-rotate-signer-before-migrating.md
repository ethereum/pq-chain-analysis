---
id: vaultrpaymaster-45847269-rotate-signer-before-migrating
format: 2
title: Paymaster stops sponsoring if its signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner, the same key, can install a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x458472697cda6d584901b324d917d6b93da22f69'
  name: VaultrPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x458472697cda6d584901b324d917d6b93da22f69#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7336976bb59b044bd3e4079d7361f329efb8d50a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Install a new signer with setVerifyingSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x458472697cda6d584901b324d917d6b93da22f69'
  file: contracts/VaultrPaymaster.sol
  line: 64
  has: if (verifyingSigner != ECDSA.recover(hash, signature)) {
  says: the recovered ECDSA signer must equal the stored verifyingSigner
  for:
  - evidence-1
  - justification
  - what
- id: reject
  source: '0x458472697cda6d584901b324d917d6b93da22f69'
  file: contracts/VaultrPaymaster.sol
  line: 65
  has: return ("", _packValidationData(true, validUntil, validAfter));
  says: on a mismatch the paymaster returns validation data marked failed
  for:
  - evidence-1
  - what
- id: ecrec
  source: '0x458472697cda6d584901b324d917d6b93da22f69'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile
  for:
  - what
- id: entry
  source: '0x458472697cda6d584901b324d917d6b93da22f69'
  file: '@account-abstraction/contracts/core/BasePaymaster.sol'
  lines:
  - 26
  - 30
  has: _requireFromEntryPoint();
  says: validation runs when the EntryPoint asks the paymaster to sponsor an operation
  for:
  - what
- id: setter
  source: '0x458472697cda6d584901b324d917d6b93da22f69'
  file: contracts/VaultrPaymaster.sol
  lines:
  - 107
  - 111
  has: verifyingSigner = _signer;
  says: setVerifyingSigner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  source: '0x458472697cda6d584901b324d917d6b93da22f69'
  file: contracts/VaultrPaymaster.sol
  line: 107
  has: function setVerifyingSigner(address _signer) external onlyOwner {
  says: only the owner can call setVerifyingSigner
  for:
  - action
  - evidence-2
- id: signer
  call: '0x458472697cda6d584901b324d917d6b93da22f69'
  fn: verifyingSigner()(address)
  is: '0x7336976bb59b044bd3e4079d7361f329efb8d50a'
  says: the stored signer at the block
  for:
  - evidence-2
  - justification
- id: owner
  call: '0x458472697cda6d584901b324d917d6b93da22f69'
  fn: owner()(address)
  is: '0x7336976bb59b044bd3e4079d7361f329efb8d50a'
  says: the owner at the block is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
- id: keycode
  code: '0x7336976bb59b044bd3e4079d7361f329efb8d50a'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - action
  - evidence-2
- id: keynonce
  nonce: '0x7336976bb59b044bd3e4079d7361f329efb8d50a'
  is: 2
  says: the signer and owner account has sent transactions
  for:
  - notes
- id: deposit
  call: '0x458472697cda6d584901b324d917d6b93da22f69'
  fn: getDeposit()(uint256)
  is: 0
  says: the paymaster's deposit at its EntryPoint is zero at the block
  for:
  - what
- id: depsrc
  source: '0x458472697cda6d584901b324d917d6b93da22f69'
  file: '@account-abstraction/contracts/core/BasePaymaster.sol'
  line: 88
  has: return entryPoint.balanceOf(address(this));
  says: getDeposit reads the paymaster's balance at the EntryPoint
  for:
  - what
- id: entrypoint
  call: '0x458472697cda6d584901b324d917d6b93da22f69'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the EntryPoint this paymaster serves
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x458472697cda6d584901b324d917d6b93da22f69'
  is: 0
  says: the paymaster holds no ETH
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: signer-setter-owner
  call: '0x458472697cda6d584901b324d917d6b93da22f69'
  fn: setVerifyingSigner(address)()
  args: &id001
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x7336976bb59b044bd3e4079d7361f329efb8d50a'
  is: []
  says: the owner can replace the signer with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0x458472697cda6d584901b324d917d6b93da22f69'
  fn: setVerifyingSigner(address)()
  args: *id001
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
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
- who: r-45847269, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VaultrPaymaster (ERC-4337): sponsors only with an ECDSA signature from verifyingSigner (same
    code-less key as owner); owner can rotate with setVerifyingSigner; dormant (no deposit) but anyone can fund
    it. Migration notice, INFORMATIONAL (was LOW). Refuter agrees.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: VaultrPaymaster.sol:64-65 requires ECDSA.recover == verifyingSigner (no isValidSignature); setVerifyingSigner (107) is onlyOwner; signer=owner, no code; deposit 0 and dormant state stated."
  claims: "dde4d5b50c5ef02f517884d8e92b902fd2048f2800db3eadce5785dc6bca2701"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "c66cdae8566d738f9fcdf8a1e951837f260016f22c1a13e51d156b4506e479a0"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Covered: setVerifyingSigner is onlyOwner (source 107-111) and the live owner replaces the signer by a direct call; owner call returns empty, a stranger reverts with the Ownable text (new checks ok)."
  claims: "719455464114cab28558c4e7cda8d6b7dded073bf12f61e60d2fd8f78cb76d16"
related: []
---

## What happens

This paymaster sponsors an operation only if its stored signer signs it with ECDSA; its deposit is empty at the block. If that signer's account moves to real code, it sponsors nothing: the recovery runs before any code of the signer. An EIP-7702 delegation keeps working.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0x458472697cda6d584901b324d917d6b93da22f69#code) compares the ECDSA signer with verifyingSigner and fails validation otherwise.
- [setVerifyingSigner](https://etherscan.io/address/0x458472697cda6d584901b324d917d6b93da22f69#code) lets the owner replace the signer; owner and signer are one account without code.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (BasePaymaster, lines 26-30) requires the EntryPoint 0x5ff137d4...2789 as caller and calls _validatePaymasterUserOp (VaultrPaymaster.sol, lines 45-84). It hashes sender, nonce, callData hash, maxCost, chain id, this address and the validity window, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover, ECDSA.sol line 139) and, when it differs from verifyingSigner, returns validation data marked failed (line 65). Then it applies a per-op cap and a per-sender daily cap. setVerifyingSigner (lines 107-111, onlyOwner) replaces the signer. At the block, verifyingSigner and owner() are both 0x7336976b...d50a, an account without code and with nonce 2. getDeposit() is 0 and the contract holds no ETH: it cannot pay for operations until someone calls deposit() (public, BasePaymaster lines 63-65). If the owner's own account moves to real code it can still call setVerifyingSigner, because onlyOwner checks the caller, not a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a second path for a signer with code: the signed check (line 64) is the only way validation succeeds; there is no isValidSignature call.
- Ruled out: A fixed gas amount: OpenZeppelin ECDSA.recover calls ecrecover with all gas, no constant.
- Ruled out: Closed path: the deposit is 0, but deposit() is public and the owner key is live (nonce 2, no code), so the path can reopen; dormant, not closed.
- Ruled out: Unset key: verifyingSigner is set (0x7336976b...d50a) and the constructor and setter refuse the zero address.
- Ruled out: No copies or dependents in the dossier; no use in the 90 days to the block in the dossier's leads.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: #5704 ruling (AGENTS.md ruling 1 of 2026-12-23): the live owner replaces the signer by a direct call behind onlyOwner, so the card is covered; unfixed dropped.
