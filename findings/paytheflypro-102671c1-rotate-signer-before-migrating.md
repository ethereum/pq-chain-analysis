---
id: paytheflypro-102671c1-rotate-signer-before-migrating
format: 2
title: Payments and withdrawals stop if the signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code, and it can replace its own key first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x102671c157c4f7d12a90857291001519aa1fea73'
  name: PayTheFlyPro
  code: verified
  code_url: https://etherscan.io/address/0xb647e98e40855c9df7fc76281837c3ed0c6b22ef#code
  proxy_of: '0xb647e98e40855c9df7fc76281837c3ed0c6b22ef'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6e92b74c5951bd38474b44ee59b7885b9e8f61f8'
value:
  usd: 3
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the signer key through a SetSigner proposal before moving the signer's account to real code; the
  signer is the sole admin.
evidence_level: source
checks:
- id: beacon-slot
  storage: '0x102671c157c4f7d12a90857291001519aa1fea73'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0xc2fb47b16b9751b621e60abb3c77a74322ac40c4'
  says: the EIP-1967 beacon slot of the proxy holds beacon 0xc2fb…40c4
  for:
  - notes
- id: beacon-impl
  call: '0xc2fb47b16b9751b621e60abb3c77a74322ac40c4'
  fn: implementation()(address)
  is: '0xb647e98e40855c9df7fc76281837c3ed0c6b22ef'
  says: the beacon returns the implementation 0xb647…22ef
  for:
  - notes
- id: beacon-owner
  call: '0xc2fb47b16b9751b621e60abb3c77a74322ac40c4'
  fn: owner()(address)
  is: '0x6e92b74c5951bd38474b44ee59b7885b9e8f61f8'
  says: the beacon owner is 0x6e92…61f8, which can upgrade the implementation
  for:
  - notes
- id: signer-slot
  storage: '0x102671c157c4f7d12a90857291001519aa1fea73'
  slot: '0x4'
  is: '0x4e79492eae0a41fe13da2cf4e35ea8874fc4ee88'
  says: storage slot 4 holds the signer 0x4e79…eE88
  for:
  - what
- id: project-info
  call: '0x102671c157c4f7d12a90857291001519aa1fea73'
  fn: getProjectInfo()((string,string,address,address,bool,address[],uint256,uint256))
  is:
  - 5f445be7-df7b-4424-b541-9df675766919
  - TD Router
  - '0x4e79492eae0a41fe13da2cf4e35ea8874fc4ee88'
  - '0x4e79492eae0a41fe13da2cf4e35ea8874fc4ee88'
  - false
  - - '0x4e79492eae0a41fe13da2cf4e35ea8874fc4ee88'
  - 1
  - 0
  says: the signer is the only admin, threshold 1, and the project is not paused
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x4e79492eae0a41fe13da2cf4e35ea8874fc4ee88'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0x4e79492eae0a41fe13da2cf4e35ea8874fc4ee88'
  is: 1
  says: the signer account has sent one transaction
  for:
  - notes
- id: verify-signature
  source: '0xb647e98e40855c9df7fc76281837c3ed0c6b22ef'
  file: contracts/PayTheFlyPro.sol
  lines:
  - 522
  - 526
  has: if (recoveredSigner != _signer) revert InvalidSignature();
  says: each signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: pay-verify
  source: '0xb647e98e40855c9df7fc76281837c3ed0c6b22ef'
  file: contracts/PayTheFlyPro.sol
  line: 287
  has: _verifySignature(structHash, signature);
  says: pay checks the signer's signature before taking the payment
  for:
  - evidence-1
  - what
- id: withdraw-verify
  source: '0xb647e98e40855c9df7fc76281837c3ed0c6b22ef'
  file: contracts/PayTheFlyPro.sol
  line: 350
  has: _verifySignature(structHash, signature);
  says: withdraw checks the signer's signature before paying out
  for:
  - evidence-1
  - what
- id: pay-caller
  source: '0xb647e98e40855c9df7fc76281837c3ed0c6b22ef'
  file: contracts/PayTheFlyPro.sol
  line: 300
  has: SafeERC20Universal.safeTransferFrom(IERC20(request.token), msg.sender, address(this), request.amount);
  says: pay pulls the payment from msg.sender, the payer, not the signer
  for:
  - notes
- id: withdraw-user
  source: '0xb647e98e40855c9df7fc76281837c3ed0c6b22ef'
  file: contracts/PayTheFlyPro.sol
  line: 330
  has: if (request.user != msg.sender) revert InvalidAddress();
  says: withdraw requires the named user to be the caller, not the signer
  for:
  - notes
- id: ecdsa-empty
  source: '0xb647e98e40855c9df7fc76281837c3ed0c6b22ef'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }
  says: ecrecover returning no address is treated as an invalid signature
  for:
  - justification
  - what
- id: ecdsa-revert
  source: '0xb647e98e40855c9df7fc76281837c3ed0c6b22ef'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: an invalid recovery reverts with ECDSAInvalidSignature
  for:
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: EIP-8151 returns empty output for real code unless the account's own code vouches
  for:
  - notes
- id: set-signer-dispatch
  source: '0xb647e98e40855c9df7fc76281837c3ed0c6b22ef'
  file: contracts/PayTheFlyPro.sol
  lines:
  - 579
  - 580
  has: _executeSetSigner(proposalId, params);
  says: a SetSigner proposal runs _executeSetSigner
  for:
  - action
  - evidence-2
  - what
- id: set-signer
  source: '0xb647e98e40855c9df7fc76281837c3ed0c6b22ef'
  file: contracts/PayTheFlyPro.sol
  lines:
  - 603
  - 611
  has: _signer = newSigner;
  says: a SetSigner proposal replaces the stored signer with a new address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: create-proposal
  source: '0xb647e98e40855c9df7fc76281837c3ed0c6b22ef'
  file: contracts/PayTheFlyPro.sol
  lines:
  - 418
  - 445
  has: 'confirmCount: 1, // Creator auto-confirms'
  says: an admin creates a proposal and is counted as its first confirmation
  for:
  - action
  - evidence-2
  - what
- id: execute-proposal
  source: '0xb647e98e40855c9df7fc76281837c3ed0c6b22ef'
  file: contracts/PayTheFlyPro.sol
  lines:
  - 494
  - 510
  has: if (_getActiveConfirmCount(proposalId) < _threshold) revert ThresholdNotReached();
  says: an admin executes a proposal once its active confirmations reach the threshold
  for:
  - action
  - evidence-2
  - what
- id: execute-dispatch
  source: '0xb647e98e40855c9df7fc76281837c3ed0c6b22ef'
  file: contracts/PayTheFlyPro.sol
  line: 507
  has: _executeOperation(proposalId, p.opType, p.params);
  says: executing a proposal runs the operation stored when it was created
  for:
  - action
  - evidence-2
  - what
- id: only-admin
  source: '0xb647e98e40855c9df7fc76281837c3ed0c6b22ef'
  file: contracts/PayTheFlyPro.sol
  lines:
  - 82
  - 85
  has: if (!_isAdmin[msg.sender]) revert NotAdmin();
  says: only an admin can create, confirm or execute a proposal
  for:
  - action
  - evidence-2
  - what
- id: payment-pool
  source: '0xb647e98e40855c9df7fc76281837c3ed0c6b22ef'
  file: contracts/PayTheFlyPro.sol
  line: 319
  has: _paymentBalances[request.token] += netAmount;
  says: payments are credited to the project's payment pool
  for:
  - evidence-3
  - whose
- id: admin-withdraw
  source: '0xb647e98e40855c9df7fc76281837c3ed0c6b22ef'
  file: contracts/PayTheFlyPro.sol
  lines:
  - 662
  - 668
  has: _paymentBalances[token] -= amount;
  says: an admin proposal pays the payment pool to a recipient the admins choose
  for:
  - whose
- id: usdt-balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x102671c157c4f7d12a90857291001519aa1fea73'
  is: 2994000
  says: the contract holds 2.994 USDT
  for:
  - evidence-3
  - whose
- id: pool-balance
  call: '0x102671c157c4f7d12a90857291001519aa1fea73'
  fn: getBalance(address)((uint256,uint256))
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is:
  - 2994000
  - 0
  says: all held USDT is in the payment pool; the withdrawal pool is empty
  for:
  - evidence-3
  - whose
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x102671c157c4f7d12a90857291001519aa1fea73'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: init-slot
  storage: '0x102671c157c4f7d12a90857291001519aa1fea73'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: the proxy is initialized once and cannot be initialized again
  for:
  - notes
- id: proposal-count
  call: '0x102671c157c4f7d12a90857291001519aa1fea73'
  fn: getProposalCount()(uint256)
  is: 0
  says: no proposal has been created yet
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-102671c1, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: the card says unfixed: third-party, but its own sentences show the signer is the sole
    admin and replaces its key through a SetSigner proposal on a direct call (createProposal/executeProposal are
    onlyAdmin, threshold 1), so the key is not fixed in code, upgrade-only or replaced by the keys'' signatures;
    the amended text covers a key that is replaced (and the $3 held is the operator''s own), so the card should
    drop unfixed and belong in fixed/. (the card was edited after this answer)'
- who: reader-179, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PayTheFlyPro (beacon proxy, verified source, 2.994 USDT in the payment pool, the operator''s own):
    pay and withdraw recover the signature with OpenZeppelin ECDSA and require the stored signer (slot 4, 0x4e79...eE88,
    an EOA); a signer account with real code makes both revert. Moved from signer-upgrade-only to rotate-signer-before-migrating,
    PQ-17 INFORMATIONAL, impact liveness: getProjectInfo shows the signer is the sole admin with threshold 1, and
    createProposal (auto-confirms) then executeProposal reach _executeSetSigner, which sets _signer, so the signer
    can rotate its own key on a direct call before or after migrating. Refuter objected to unfixed: third-party;
    reader agreed, dropped unfixed and rewrote What happens, mechanism and ruled_out to say the key is replaceable
    by its holder, and resubmitted ACCEPTED. Covered by the amended EIP-8151: the card belongs in fixed/ (lead sweep
    or owner move).'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pay and withdraw recover with ECDSA against _signer (522-526, 287, 350); the signer is the sole admin (threshold 1) and SetSigner via createProposal/executeProposal replaces its key on a direct call, so the amended text covers it."
  claims: "cb2ad8f43332e042cd54e3a72e7b6280ba4e7b250bed49f8ad6940711ac089b4"
related: []
---

## What happens

The pay and withdraw calls need the signer's ECDSA signature. The signer is an EOA and sole admin; it can replace its key before taking real code. If the signer takes real code without replacing its key first, pay and withdraw revert until it replaces the key.

## Evidence

- The [verified source](https://etherscan.io/address/0xb647e98e40855c9df7fc76281837c3ed0c6b22ef#code) recovers each payment and withdrawal signature with ECDSA and requires the stored signer.
- A [SetSigner proposal](https://etherscan.io/address/0xb647e98e40855c9df7fc76281837c3ed0c6b22ef#code) replaces the signer; at the block the signer is the sole admin, threshold 1.
- The [contract](https://etherscan.io/address/0x102671c157c4f7d12a90857291001519aa1fea73) holds 2.994 USDT in its payment pool, and the signer is an EOA at the block.

## Reviewer notes

### Mechanism

PayTheFlyPro runs behind a beacon proxy; beacon 0xc2fb47b1… returns implementation 0xb647e98e…. pay (lines 269-322) and withdraw (lines 325-384) call _verifySignature (lines 522-526), which recovers with OpenZeppelin ECDSA.recover and reverts InvalidSignature unless the recovered address equals the stored _signer. ECDSA.recover calls ecrecover and reverts ECDSAInvalidSignature on address(0) (ECDSA.sol lines 148-151, 173). Under EIP-8151 ecrecover returns empty for an account with real code, so both revert. _signer is written in initialize (line 128) and by _executeSetSigner (lines 603-611), reached from executeProposal (lines 494-510) through _executeOperation for a SetSigner proposal (lines 579-580); createProposal (lines 418-445) auto-confirms its admin proposer and executeProposal needs _threshold confirmations. At the block the signer is the sole admin, threshold 1, not paused, so it can replace its own key. The signer is the sole admin with threshold 1, so it can create and execute a SetSigner proposal itself to replace its key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path: _verifySignature only calls ECDSA.recover (lines 522-526); no isValidSignature call in the verified source.
- Ruled out: an EIP-7702 delegation at the signer: EIP-8151 still recovers a delegation indicator, so only real code stops the signature.
- Ruled out: a signature another party relied on and checked later: pay (line 287) and withdraw (line 350) check it in the same call that pays; no voucher or channel state.
- Ruled out: a direct call for the same act: both functions call _verifySignature; admin proposals move pools only to a recipient an admin chooses.
- Ruled out: the key unset or already a contract: slot 4 holds 0x4e79…eE88; the signer account has no code at the block and nonce 1.
- Ruled out: the signed path paused or closed: paused is false; proposalCount is 0; the proxy is initialized once.
- Ruled out: the address unused or a copy: it is an initialized BeaconProxy holding 2.994 USDT; copies is 1.
- Ruled out: replaceable only by an upgrade: a SetSigner proposal replaces _signer without an upgrade; beacon owner 0x6e92…61f8 can also upgrade the implementation.
- Ruled out: funds locked: the 2.994 USDT is in the payment pool, which an admin proposal can pay to an admin-chosen recipient; the withdrawal pool is empty.
- Ruled out: a key lost for good: the signer is the sole admin and replaces its key on a direct call (createProposal/executeProposal, threshold 1), so the key can be rotated before or after migrating; the amended vouch is not needed.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all gas (ECDSA.sol line 148).

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
