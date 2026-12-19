---
id: simplewallet-c226bb0a-signed-shortcut-lost
format: 2
title: Signed Seaport listings stop for an owner whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed listing is lost; the owner can still list through the wallet's execute call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc226bb0a5ebb944df0b18e85e9800d463c5afe3f'
  name: SimpleWallet
  code: verified
  code_url: https://etherscan.io/address/0xc226bb0a5ebb944df0b18e85e9800d463c5afe3f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8b5e4db198ffc7f69f8f11f6592f682717df1d92'
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: List through execute and Seaport's validate, or move ownership, before the owner's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xc226bb0a5ebb944df0b18e85e9800d463c5afe3f'
  file: src/SimpleWallet.sol
  line: 183
  has: address signer = ECDSA.recover(digest, orderSignature);
  says: isValidSignature recovers the listing's signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xc226bb0a5ebb944df0b18e85e9800d463c5afe3f'
  file: src/SimpleWallet.sol
  lines:
  - 184
  - 186
  has: if (signer != owner()) {
  says: the recovered signer must be the owner, else the listing is refused
  for:
  - evidence-1
  - justification
  - what
- id: offerer
  source: '0xc226bb0a5ebb944df0b18e85e9800d463c5afe3f'
  file: src/SimpleWallet.sol
  line: 155
  has: order.offerer = address(this);
  says: the signed order is one the wallet itself offers
  for:
  - what
- id: execute
  source: '0xc226bb0a5ebb944df0b18e85e9800d463c5afe3f'
  file: src/SimpleWallet.sol
  line: 45
  has: function execute(Execution[] calldata executions) public payable onlyOwner {
  says: execute is a direct call of the owner
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: execute-call
  source: '0xc226bb0a5ebb944df0b18e85e9800d463c5afe3f'
  file: src/SimpleWallet.sol
  lines:
  - 48
  - 50
  has: payable(executions[i].to).call{
  says: execute makes any call the owner gives it from the wallet
  for:
  - action
  - evidence-2
  - what
- id: transfer
  source: '0xc226bb0a5ebb944df0b18e85e9800d463c5afe3f'
  file: lib/openzeppelin-contracts/contracts/access/Ownable.sol
  line: 69
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to another account
  for:
  - action
- id: owner
  call: '0xc226bb0a5ebb944df0b18e85e9800d463c5afe3f'
  fn: owner()(address)
  is: '0x8b5e4db198ffc7f69f8f11f6592f682717df1d92'
  says: the wallet's owner at the block
  for:
  - whose
- id: owner-code
  code: '0x8b5e4db198ffc7f69f8f11f6592f682717df1d92'
  is: empty
  says: the owner's account has no code at the block, so its signatures count today
  for:
  - notes
- id: owner-nonce
  nonce: '0x8b5e4db198ffc7f69f8f11f6592f682717df1d92'
  is: 232
  says: the owner has sent transactions
  for:
  - notes
- id: seaport-code
  code: '0x00000000006c3852cbef3e08e8df289169ede581'
  is: contract
  says: Seaport 1.1, which the wallet names, holds code at the block
  for:
  - what
- id: royalty-code
  code: '0x0385603ab55642cb4dd5de3ae9e306809991804f'
  is: contract
  says: the royalty engine the wallet asks holds code at the block
  for:
  - notes
- id: seaport-skip
  source: '0x00000000006c3852cbef3e08e8df289169ede581'
  file: contracts/lib/Verifiers.sol
  lines:
  - 75
  - 77
  has: if (offerer == msg.sender) {
  says: Seaport skips the signature when the offerer itself calls
  for:
  - action
  - evidence-2
  - justification
  - what
- id: seaport-validate
  source: '0x00000000006c3852cbef3e08e8df289169ede581'
  file: contracts/lib/OrderValidator.sol
  line: 436
  has: _verifySignature(offerer, orderHash, order.signature);
  says: Seaport's validate checks the offerer through that rule
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc226bb0a5ebb944df0b18e85e9800d463c5afe3f'
  is: '10000000000000000'
  says: the wallet holds 0.01 ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-c226bb0a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SimpleWallet: isValidSignature checks the owner''s ECDSA for Seaport listings; the owner can list
    without signing through execute and Seaport validate. Moved to signed-shortcut-lost, PQ-19, INFORMATIONAL. Refuter
    agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature checks the owner's ECDSA for Seaport; execute is onlyOwner and Seaport validate skips the signature for the offerer"
  claims: "f646244f12acc8509528dacdbdc5c48071109b390ab841b30a77c9e63ca5c876"
related: []
---

## What happens

This wallet lets its owner sell its NFTs on Seaport 1.1 by signing a listing with ECDSA, which the wallet checks for Seaport. If the owner's account takes real code, those signatures fail; an EIP-7702 delegation keeps working, and the owner can still list by calling Seaport through the wallet.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xc226bb0a5ebb944df0b18e85e9800d463c5afe3f#code) recovers the listing's signer with ECDSA and requires it to be the owner.
- [execute](https://etherscan.io/address/0xc226bb0a5ebb944df0b18e85e9800d463c5afe3f#code) lets the owner make any call from the wallet; [Seaport 1.1](https://etherscan.io/address/0x00000000006c3852cbef3e08e8df289169ede581#code) skips the signature when the offerer calls.

## Reviewer notes

### Mechanism

isValidSignature (SimpleWallet.sol, lines 63-189) rebuilds a Seaport 1.1 order with the wallet as offerer (line 155) for one ERC-721 against ETH and royalties, checks the digest, then recovers orderSignature with ECDSA (line 183) and requires owner() (line 184). Seaport calls this through ERC-1271 for orders the wallet offers. The owner (an account with no code at the block, 0x8b5e...1d92) can instead call execute (line 45, onlyOwner) to call Seaport's validate, which skips the signature when the offerer is the caller (Verifiers.sol line 76, reached from _validate line 436). execute checks msg.sender, so it keeps working for an owner whose account has real code. Ownable's transferOwnership (line 69, onlyOwner) also moves the key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: isValidSignature recovers with ECDSA only and compares with owner() (lines 183-184).
- Ruled out: a gas amount fixed in code: the recovery uses OpenZeppelin ECDSA through the precompile with all gas, and nothing here breaks with nobody migrating.
- Ruled out: a stored key the owner must rotate (the old reading): the same act stays open by a direct call through execute, so this is a lost signed shortcut, not a lock-out.
- Ruled out: a dead path: Seaport 1.1 and the royalty engine the wallet calls both hold code at the block, and the owner is a live account with 232 transactions sent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
