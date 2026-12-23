---
id: verifyingpaymaster-b985af5f-fixed-signer
format: 2
title: A paymaster stops sponsoring if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signer is fixed with no setter or upgrade; if its account takes real code, sponsoring stops for
  good.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb985af5f96ef2722dc99aeba573520903b86505e'
  name: VerifyingPaymaster
  code: verified
  code_url: https://etherscan.io/address/0xb985af5f96ef2722dc99aeba573520903b86505e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x70d3060a5c03ef7d419f77a7a0e81eabbd0f1312'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new paymaster with another signer before 0x3b6f...d2e1 takes real code, and fund that one instead.
evidence_level: source
checks:
- id: recover
  source: '0xb985af5f96ef2722dc99aeba573520903b86505e'
  file: contracts/samples/VerifyingPaymaster.sol
  line: 98
  has: if (verifyingSigner != ECDSA.recover(hash, signature)) {
  says: the paymaster signature is recovered with ECDSA and compared with verifyingSigner
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0xb985af5f96ef2722dc99aeba573520903b86505e'
  file: contracts/samples/VerifyingPaymaster.sol
  line: 25
  has: address public immutable verifyingSigner;
  says: verifyingSigner is an immutable, written only at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xb985af5f96ef2722dc99aeba573520903b86505e'
  file: contracts/samples/VerifyingPaymaster.sol
  line: 36
  has: verifyingSigner = aaconfig.controller();
  says: the constructor sets the signer once
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0xb985af5f96ef2722dc99aeba573520903b86505e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 140
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns no address is an invalid signature
  for:
  - evidence-2
  - justification
  - what
- id: ecdsa-revert
  source: '0xb985af5f96ef2722dc99aeba573520903b86505e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature
  for:
  - evidence-2
- id: gate
  source: '0xb985af5f96ef2722dc99aeba573520903b86505e'
  file: contracts/core/BasePaymaster.sol
  line: 109
  has: require(msg.sender == address(entryPoint), "Sender not EntryPoint");
  says: only the EntryPoint calls the validation, inside a bundle a bundler sends, not the signer
  for:
  - what
- id: no1271
  bytecode: '0xb985af5f96ef2722dc99aeba573520903b86505e'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - evidence-2
  - what
- id: signer
  call: '0xb985af5f96ef2722dc99aeba573520903b86505e'
  fn: verifyingSigner()(address)
  is: '0x3b6f68b9b4577a3d3085ead6fcdc2951719ad2e1'
  says: the signer at the block
  for:
  - action
  - what
- id: signer-code
  code: '0x3b6f68b9b4577a3d3085ead6fcdc2951719ad2e1'
  is: empty
  says: the signer has no code at the block
  for:
  - action
- id: signer-nonce
  nonce: '0x3b6f68b9b4577a3d3085ead6fcdc2951719ad2e1'
  is: 0
  says: the signer has sent no transaction
  for:
  - notes
- id: entrypoint
  call: '0xb985af5f96ef2722dc99aeba573520903b86505e'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the paymaster serves the ERC-4337 EntryPoint 0x5ff1...2789
  for:
  - what
- id: deposit
  call: '0xb985af5f96ef2722dc99aeba573520903b86505e'
  fn: getDeposit()(uint256)
  is: '0'
  says: the paymaster's EntryPoint deposit is 0
  for:
  - evidence-3
  - what
  - whose
- id: depositinfo
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getDepositInfo(address)(uint112,bool,uint112,uint32,uint48)
  args:
  - '0xb985af5f96ef2722dc99aeba573520903b86505e'
  is:
  - '0'
  - false
  - '0'
  - '0'
  - '0'
  says: no deposit and no stake at the EntryPoint
  for:
  - what
- id: deposit-public
  source: '0xb985af5f96ef2722dc99aeba573520903b86505e'
  file: contracts/core/BasePaymaster.sol
  line: 62
  has: function deposit() public payable {
  says: anyone can fund the deposit
  for:
  - evidence-3
  - what
- id: withdraw
  source: '0xb985af5f96ef2722dc99aeba573520903b86505e'
  file: contracts/core/BasePaymaster.sol
  line: 71
  has: function withdrawTo(address payable withdrawAddress, uint256 amount) public onlyOwner {
  says: only the owner withdraws the deposit
  for:
  - evidence-3
  - whose
- id: owner
  call: '0xb985af5f96ef2722dc99aeba573520903b86505e'
  fn: owner()(address)
  is: '0x70d3060a5c03ef7d419f77a7a0e81eabbd0f1312'
  says: the owner at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x70d3060a5c03ef7d419f77a7a0e81eabbd0f1312'
  is: 71
  says: the owner is a live account
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb985af5f96ef2722dc99aeba573520903b86505e'
  is: '0'
  says: the paymaster holds no ETH
  for:
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless that account's own code vouched in the transaction
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b985af5f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: the reason should be no-vouch, not third-party: the operator/signer side loses (its
    own deposit, its service) and the check runs in a bundler-sent handleOps via the EntryPoint, where the signer''s
    code cannot have run first'
- who: reader-199, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: VerifyingPaymaster: sponsors an operation only when its signature comes from a signer fixed in the
    code (no setter, no upgrade); dormant (EntryPoint deposit 0, no stake) but anyone can deposit and the owner
    is live; only the owner withdraws (whose operator). PQ-17 INFORMATIONAL with unfixed: third-party. The refuter
    asked for no-vouch (the check runs in the EntryPoint''s validation in a bundler''s call); the reader kept third-party
    as on the confirmed tokenpaymaster-fb4f3f12 and this lane''s ba60b040, whose readers ruled the same shape third-party.
    Both labels say unfixed.'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. VerifyingPaymaster: sponsors an operation only when its signature comes from a signer fixed in the code (no setter, no upgrade); dormant (EntryPoint de"
  claims: "bc9df87d22f439815187154eb3eeb7b912f74af1445ee3bd47128ee4250543bd"
related: []
---

## What happens

This ERC-4337 paymaster sponsors an operation only if its signature recovers by ECDSA to 0x3b6f...d2e1, fixed in code. If that account takes real code, sponsoring fails; users submit the signature and cannot make the signer vouch. Its deposit is 0, so it sponsors nothing until funded.

## Evidence

- [VerifyingPaymaster](https://etherscan.io/address/0xb985af5f96ef2722dc99aeba573520903b86505e#code) compares the ECDSA-recovered signer with the immutable verifyingSigner, set once in the constructor.
- [OpenZeppelin ECDSA](https://etherscan.io/address/0xb985af5f96ef2722dc99aeba573520903b86505e#code) reverts when the recovery returns no address; the paymaster asks no ERC-1271 check.
- [getDeposit](https://etherscan.io/address/0xb985af5f96ef2722dc99aeba573520903b86505e#readContract) returns 0 at the block; anyone can deposit, and only the owner withdraws.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (BasePaymaster) accepts only calls from the EntryPoint 0x5ff1...2789, which a bundler's handleOps reaches. _validatePaymasterUserOp (VerifyingPaymaster.sol line 98) recovers the paymaster signature with OpenZeppelin ECDSA 4.9 and returns a validation failure unless it equals verifyingSigner, an immutable set in the constructor from an AAConfig controller() (lines 25, 36). Under EIP-8151 a signer with real code recovers to nothing unless its own code vouched first; OpenZeppelin then reverts (ECDSA.sol lines 140-141, 27), so validation reverts. The users who need sponsorship submit the signer's signature inside their operation and cannot make that account vouch. There is no setter, no proxy and no upgrade path, so only a new deployment replaces the key. The signer 0x3b6f...d2e1 has no code and nonce 0 at the block. The EntryPoint deposit is 0 and the paymaster is not staked, so no operation is sponsored at the block; deposit() is public and the owner 0x70d3...1312 (nonce 71, no code) withdraws by withdrawTo.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code has no 0x1626ba7e selector.
- Ruled out: a closed path: deposit() is public and the owner is a live account, so funding reopens sponsorship; the contract is dormant, not closed.
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin's ecrecover call forwards all gas; the dossier lists no replays and no recoveries, so nothing shows a failure under EIP-8151 alone.
- Ruled out: locked funds: the paymaster holds 0 ETH and its EntryPoint deposit is 0.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
