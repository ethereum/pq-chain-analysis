---
id: stablecoin-0a66bb08-signed-shortcut-lost
format: 2
title: Stablecoin accounts that take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only permit stops for a holder that moves its account to real code; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  name: Stablecoin
  code: verified
  code_url: https://etherscan.io/address/0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef#code
  copies: 15
  family: 5124e723c66a16badc9f2affffa3804a
  upgradeable: 'no'
  admin: '0x4144ce6b68a4d8ec9b23c72c0ba85bf24fe3885d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that move their accounts to real code to set allowances with approve, since their permit signatures
  stop counting.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  lines:
  - 56
  - 75
  has: function permit(
  says: permit is defined here, in the token's own code
  for:
  - what
- id: permit-header
  source: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 64
  has: ) public virtual override {
  says: 'permit''s header carries no modifier: no owner gate on this path'
  for:
  - what
- id: deadline
  source: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 65
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: the only window is the deadline the caller passes
  for:
  - what
- id: recover
  source: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-writes
  source: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 74
  has: _approve(owner, spender, value);
  says: permit writes the allowance through the token's own _approve
  for:
  - what
- id: allowance-write
  source: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 321
  - 331
  has: _allowances[owner][spender] = amount;
  says: the last state change of the path is the allowance write
  for:
  - evidence-1
  - what
- id: gate
  source: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  file: src/Stablecoin.sol
  lines:
  - 108
  - 110
  has: function _approve(address owner, address spender, uint256 amount) internal override whenNotPaused notFrozen(owner)
    notFrozen(spender) {
  says: the allowance write is blocked while paused or while either party is frozen
  for:
  - evidence-3
  - what
- id: paused
  call: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
  - what
- id: frozen
  call: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  fn: frozen(address)(bool)
  args:
  - '0x4144Ce6b68a4d8Ec9B23c72c0BA85Bf24fe3885d'
  is: false
  says: the account read is not on the freeze list at the block
  for:
  - notes
- id: pause-setter
  source: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  file: src/Stablecoin.sol
  lines:
  - 80
  - 82
  has: function pause() external onlyOwner {
  says: the owner can pause, which stops permit while paused
  for:
  - evidence-3
- id: freeze-setter
  source: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  file: src/Stablecoin.sol
  lines:
  - 62
  - 65
  has: function freeze(address account) external onlyOwner {
  says: the owner can freeze an account, which stops its permit
  for:
  - evidence-3
- id: mint
  source: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  file: src/Stablecoin.sol
  lines:
  - 40
  - 44
  has: function mint(uint256 amount) external onlyOwner returns (bool) {
  says: the owner can mint tokens at this address
  for:
  - what
- id: initializer
  source: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  file: src/Stablecoin.sol
  lines:
  - 18
  - 24
  has: function initialize(string memory _name, string memory _symbol) public initializer {
  says: the token is set up through an initializer
  for:
  - what
- id: init-slot
  storage: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  slot: '0x0'
  is: 1
  says: the initializer has run at this address, so it cannot be set up again
  for:
  - what
- id: name
  call: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  fn: name()(string)
  is: USD Stablecoin
  says: the token was initialized with the name USD Stablecoin
  for:
  - what
- id: symbol
  call: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  fn: symbol()(string)
  is: USD
  says: the token was initialized with the symbol USD
  for:
  - what
- id: owner
  call: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  fn: owner()(address)
  is: '0x4144Ce6b68a4d8Ec9B23c72c0BA85Bf24fe3885d'
  says: an owner is set at this address
  for:
  - what
- id: owner-eoa
  code: '0x4144ce6b68a4d8ec9b23c72c0ba85bf24fe3885d'
  is: empty
  says: the owner is an account with no code
  for:
  - what
- id: owner-live
  nonce: '0x4144ce6b68a4d8ec9b23c72c0ba85bf24fe3885d'
  min: 1
  says: the owner has sent transactions, so it can call its own setters
  for:
  - what
- id: supply
  call: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has no supply at this address
  for:
  - evidence-3
  - what
- id: approve-body
  source: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 145
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the EVM's ecrecover, with no gas amount fixed in the code
  for:
  - notes
- id: proxy-slot
  storage: '0xc1c0d4282f13cfceacb69b8dac423424d28d4f7a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000a66bb084791fb06f7fe56e15045e06c9c37a3ef'
  says: the proxy 0xc1c0d4282f13cfceacb69b8dac423424d28d4f7a runs this code with its own state
  for:
  - notes
- id: proxy-owner
  call: '0xc1c0d4282f13cfceacb69b8dac423424d28d4f7a'
  fn: owner()(address)
  is: '0xC87cc9A9c63250f1731f3f29FB608e6B58f42778'
  says: the proxy has its own owner, so its state is separate from this address's
  for:
  - notes
- id: proxy-supply
  call: '0xc1c0d4282f13cfceacb69b8dac423424d28d4f7a'
  fn: totalSupply()(uint256)
  is: '0'
  says: the proxy's own token has no supply either
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0a66bb08, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This Stablecoin implementation is initialized at its own address (slot 0 = 1, owner a live EOA,
    name USD Stablecoin, unpaused), so it is a card, not a removal: permit recovers with ecrecover and compares
    with the owner named in the call, with no ERC-1271 path, and a direct approve stays open. A holder loses only
    the signed way, and only by moving its own account to real code: re-rated LOW to INFORMATIONAL (migration notice,
    PQ-19). Guards read at the block: deadline and nonce, no owner gate on permit, paused and frozen false; the
    owner can pause or freeze later, which the card states. Refuter agreed; no corrections. Checked with verify_card.py
    (accept).'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is the only signed path (ecrecover vs the owner argument, no 1271), accepted at the block; approve works unsigned; paused and frozen read false; the address is initialized here (slot 0 = 1) with a live owner"
  claims: "2b86e5ffc1b5891c49b716db29177eeabe41ba378c753ebe4724dc1ea96c7e61"
related: []
---

## What happens

This address is a Stablecoin token, initialized here with an owner who can mint and no supply. A holder approves by ECDSA permit or a direct approve call; permit is dormant, not closed, the token unpaused. A holder whose account takes real code loses permit; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef#code) sets the caller's own allowance without a signature, so a holder keeps that path after its account takes real code.
- [the token](https://etherscan.io/address/0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef#code) is not paused, has no supply, and its owner can pause it or freeze an account, which stops permit.

## Reviewer notes

### Mechanism

permit (draft-ERC20PermitUpgradeable.sol, lines 56-75) checks the caller's deadline (line 65), takes the holder's nonce, recovers the signer with ECDSAUpgradeable.recover (line 71) and requires it to equal the holder (line 72) before writing the allowance through the token's _approve (line 74) into _allowances[owner][spender] (ERC20Upgradeable.sol line 329). Stablecoin._approve (src/Stablecoin.sol line 108) is whenNotPaused notFrozen(owner) notFrozen(spender): the write is blocked while the token is paused or either party is frozen. At the block paused() is false and frozen() is false for the owner's address, so nothing blocks permit; the owner (0x4144ce6b68a4d8ec9b23c72c0ba85bf24fe3885d, no code, nonce 9) can pause (line 80) or freeze (line 62) at any time. approve (ERC20Upgradeable.sol lines 141-145) writes the caller's own allowance with no signature and passes the same checks. The only recovery in the verified sources is permit's (line 71), the EVM's ecrecover (ECDSAUpgradeable.sol line 152) with no gas amount fixed. This address is the implementation the proxy 0xc1c0d4282f13cfceacb69b8dac423424d28d4f7a runs, but it is also set up at its own address: name() USD Stablecoin, symbol() USD, owner() 0x4144ce6b68a4d8ec9b23c72c0ba85bf24fe3885d, storage slot 0 reads 1 (the initializer has run), totalSupply() 0. The owner can mint (line 40).

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: an unused implementation with its initializers disabled: slot 0 reads 1, name(), symbol() and owner() are set, and the owner is a live account with no code that can mint, so permit is open here, not closed.
- Ruled out: an ERC-1271 or code-size path for holders with real code: neither isValidSignature selector is in the runtime code, and permit has no such branch (lines 65-74).
- Ruled out: a path shut by the pause or the freeze list: paused() is false and frozen() is false for the owner's account at the block; the owner can set either at will, so this can change, not a closure.
- Ruled out: another signed function on this contract: the only recovery in the verified sources is permit's, at line 71 of draft-ERC20PermitUpgradeable.sol.
- Ruled out: a fixed gas amount below the new recovery price: the recovery is the EVM's ecrecover (ECDSAUpgradeable.sol line 152) with all gas forwarded, and no replay of this code is on record.
- Ruled out: the proxy 0xc1c0d4282f13cfceacb69b8dac423424d28d4f7a runs this code with its own state: its EIP-1967 slot points here, it has its own owner (0xC87cc9A9c63250f1731f3f29FB608e6B58f42778) and supply of 0, so it needs its own card.
- Ruled out: a signature another party acts on later: permit is the holder's own approval, taken from the holder's nonce and matched to the holder, not a voucher or proof that a third party presents.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
