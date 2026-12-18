---
id: missionsmanager-61747a74-rotate-signer-before-migrating
format: 2
title: 'MissionsManager: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Signed mints are shut: the minter does not accept this manager. The owner can add it, then a coded signer breaks them.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x61747a74dcb3bd56be1c151212e54c27a90b5e3a'
  name: MissionsManager
  code: verified
  code_url: https://etherscan.io/address/0x61747a74dcb3bd56be1c151212e54c27a90b5e3a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4777030cb7db2de2b67d5cdebfa0a4dce2678950'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x61747a74dcb3bd56be1c151212e54c27a90b5e3a'
  file: contracts/MissionsManager.sol
  line: 165
  has: if (ECDSA.recover(_hash, _signature) != signer) return false;
  says: verifySigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x61747a74dcb3bd56be1c151212e54c27a90b5e3a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x61747a74dcb3bd56be1c151212e54c27a90b5e3a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x61747a74dcb3bd56be1c151212e54c27a90b5e3a'
  file: contracts/MissionsManager.sol
  line: 120
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x61747a74dcb3bd56be1c151212e54c27a90b5e3a'
  fn: signer()(address)
  is: '0x0543c6621820d6f8776c609255d0243d72f187c3'
  says: The signer it keeps in storage is 0x0543c6621820d6f8776c609255d0243d72f187c3 at the block
  for:
  - action
  - notes
  - justification
  - what
- id: signer-code
  code: '0x0543c6621820d6f8776c609255d0243d72f187c3'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - notes
  - justification
  - what
- id: mint-call-burn
  source: '0x61747a74dcb3bd56be1c151212e54c27a90b5e3a'
  file: contracts/MissionsManager.sol
  line: 202
  has: uint256[] memory tokenIds = minterContract.mint(msg.sender, 1);
  says: claimBurnPass mints through the minter contract
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: mint-call-eth
  source: '0x61747a74dcb3bd56be1c151212e54c27a90b5e3a'
  file: contracts/MissionsManager.sol
  line: 230
  has: uint256[] memory tokenIds = minterContract.mint(msg.sender, _amount);
  says: purchasePackETH mints through the minter contract
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: mint-call-sc
  source: '0x61747a74dcb3bd56be1c151212e54c27a90b5e3a'
  file: contracts/MissionsManager.sol
  line: 255
  has: uint256[] memory tokenIds = minterContract.mint(msg.sender, _amount);
  says: purchasePackSC mints through the minter contract
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: minter-address
  storage: '0x61747a74dcb3bd56be1c151212e54c27a90b5e3a'
  slot: 3
  is: '0x2f5b22a068fa534c520c94be3f199091b2d1cd97'
  says: minterContract (slot 3) is 0x2f5b…cd97 at the block
  for:
  - what
  - notes
- id: manager-condition
  source: '0x2f5b22a068fa534c520c94be3f199091b2d1cd97'
  file: contracts/Minter.sol
  line: 81
  has: if (!managers[msg.sender] && msg.sender != owner()) revert AddressNotManager();
  says: the minter's mint reverts unless the caller is a manager or its owner
  for:
  - what
  - justification
  - notes
- id: manager-off
  call: '0x2f5b22a068fa534c520c94be3f199091b2d1cd97'
  fn: managers(address)(bool)
  args:
  - '0x61747a74dcb3bd56be1c151212e54c27a90b5e3a'
  is: false
  says: this contract is not a manager of the minter at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: sibling-manager
  call: '0x2f5b22a068fa534c520c94be3f199091b2d1cd97'
  fn: managers(address)(bool)
  args:
  - '0xdba96658a6d4511b975aee2b83c99c3321200d5f'
  is: true
  says: the sibling manager 0xdba9…200d is a manager
  for:
  - notes
- id: manager-setter
  source: '0x2f5b22a068fa534c520c94be3f199091b2d1cd97'
  file: contracts/Minter.sol
  lines:
  - 94
  - 95
  has: function toggleManager(address wallet) external onlyOwner { managers[wallet] = !managers[wallet];
  says: the minter's owner can make this contract a manager
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: minter-setter
  source: '0x61747a74dcb3bd56be1c151212e54c27a90b5e3a'
  file: contracts/MissionsManager.sol
  lines:
  - 138
  - 139
  has: function setMinter(address _contract) public onlyOwner { minterContract = MinterContract(_contract);
  says: this contract's owner can point it at another minter
  for:
  - notes
- id: minter-owner
  call: '0x2f5b22a068fa534c520c94be3f199091b2d1cd97'
  fn: owner()(address)
  is: '0x4777030cb7db2de2b67d5cdebfa0a4dce2678950'
  says: the minter's owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner
  call: '0x61747a74dcb3bd56be1c151212e54c27a90b5e3a'
  fn: owner()(address)
  is: '0x4777030cb7db2de2b67d5cdebfa0a4dce2678950'
  says: the same account owns this contract
  for:
  - what
  - evidence-3
  - notes
- id: owner-code
  code: '0x4777030cb7db2de2b67d5cdebfa0a4dce2678950'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x4777030cb7db2de2b67d5cdebfa0a4dce2678950'
  min: 1
  says: the owner's account has sent transactions, so it can add the manager
  for:
  - what
  - action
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySigner (MissionsManager.sol:165) compares ECDSA.recover with the stored signer, which has no code. Neither 1271 selector is in the code, and the owner can call setSigner (line 120)."
  claims: "499e450f5bffd5d39586879259393e76147823f9a4292c967851f9285ad9b3c1"
- who: "skylenet:T-01a25b90-a716-7080-a89e-66f95bdc85da, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: All checks ok at block 26438999: verifySigner recovers ECDSA against the stored signer (MissionsManager.sol:165), setSigner rotates it, no 1271 selector; PQ-17 fits"
  claims: "99b0254d1db7807959c43735f908659c851294a1fd56cacffc46af05146ff62e"
related: []
---

## What happens

MissionsManager checks the stored signer's ECDSA signature for pack and pass mints, but each ends in a minter that does not list this manager. The owner of both can add it; then a signer with real code breaks those mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [purchasePackETH, purchasePackSC and claimBurnPass](https://etherscan.io/address/0x61747a74dcb3bd56be1c151212e54c27a90b5e3a#code) recover the signature with ECDSA against the stored signer, then call the minter's mint.
- [toggleManager](https://etherscan.io/address/0x2f5b22a068fa534c520c94be3f199091b2d1cd97#code) on the minter accepts a manager; only its owner can call it.
- The minter's managers entry for this contract is false; both owners are [0x4777…8950](https://etherscan.io/address/0x4777030cb7db2de2b67d5cdebfa0a4dce2678950), an account without code.

## Reviewer notes

### Mechanism

verifySigner (contracts/MissionsManager.sol, line 163) recovers a signer on line 165 and tests it on line 165 against the signer it keeps in storage (signer() returns 0x0543c6621820d6f8776c609255d0243d72f187c3). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/MissionsManager.sol, line 120) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: claimBurnPass, purchasePackETH and purchasePackSC each end in minterContract.mint (lines 202, 230, 255), and the minter 0x2f5b…cd97 (slot 3) reverts unless the caller is a manager or its owner (Minter.sol line 81); managers(this) is false at the block, while the sibling manager 0xdba9…200d holds it. The owner of both contracts, an account without code that has sent transactions, can add this one with toggleManager (Minter.sol line 94) or point it elsewhere with setMinter (line 138); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#508) states that the minter does not accept this manager and how the owner can add it; migration notice and rating stand.
