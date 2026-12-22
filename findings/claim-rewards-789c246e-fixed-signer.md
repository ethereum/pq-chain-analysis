---
id: claim-rewards-789c246e-fixed-signer
format: 2
title: Claim_Rewards withdrawals stop if its fixed operator key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the operator's account takes real code; users send the claims and cannot make that
  account vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x789c246eed77c4ca396ae3997a2d0d8b3e5ba592'
  name: Claim_Rewards
  code: verified
  code_url: https://etherscan.io/address/0x789c246eed77c4ca396ae3997a2d0d8b3e5ba592#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1876ebd69eee386abfb64f60017c8e797d2afb1e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new claim contract with a new operator key and move the UNCO out with withdrawLostToken before
  the operator takes real code.
evidence_level: source
checks:
- id: hash
  source: '0x789c246eed77c4ca396ae3997a2d0d8b3e5ba592'
  file: Claim_Rewards.sol
  lines:
  - 80
  - 93
  has: keccak256( abi.encodePacked( _user, userNonces[_user], amountUnco ) )
  says: the signed hash covers the caller's address, its current nonce and the amount
  for:
  - what
- id: sender
  source: '0x789c246eed77c4ca396ae3997a2d0d8b3e5ba592'
  file: Claim_Rewards.sol
  lines:
  - 101
  - 102
  has: address sender = msg.sender; bytes32 hash = getHashForWithdrawl(sender, amountUnco);
  says: withdraw hashes msg.sender's address, nonce and amount, so the user sends the claim
  for:
  - justification
  - what
- id: ecrecover
  source: '0x789c246eed77c4ca396ae3997a2d0d8b3e5ba592'
  file: Claim_Rewards.sol
  lines:
  - 61
  - 78
  has: keccak256( abi.encodePacked("\x19Ethereum Signed Message:\n32", hash) )
  says: the signer is recovered with the ecrecover precompile and compared with the signer argument
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x789c246eed77c4ca396ae3997a2d0d8b3e5ba592'
  file: Claim_Rewards.sol
  lines:
  - 103
  - 106
  has: isValidSignature(operator, hash, v, r, s)
  says: withdraw reverts unless the recovered address equals the stored operator
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x789c246eed77c4ca396ae3997a2d0d8b3e5ba592'
  file: Claim_Rewards.sol
  lines:
  - 107
  - 115
  has: userNonces[msg.sender]++; require(amountUnco >= (1 * 1e18), "Invalid amount!"); require( unco_token.transfer(sender,
    amountUnco), "Transfer Failed!" );
  says: withdraw uses up the caller's nonce and transfers UNCO to the caller
  for:
  - what
- id: ctor
  source: '0x789c246eed77c4ca396ae3997a2d0d8b3e5ba592'
  file: Claim_Rewards.sol
  line: 44
  has: operator = _operator;
  says: the constructor sets the operator key from its argument
  for:
  - action
  - evidence-2
  - what
- id: sweep
  source: '0x789c246eed77c4ca396ae3997a2d0d8b3e5ba592'
  file: Claim_Rewards.sol
  lines:
  - 118
  - 125
  has: function withdrawLostToken(uint256 amountUnco) public onlyOwner
  says: the owner alone can transfer UNCO out with withdrawLostToken
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x789c246eed77c4ca396ae3997a2d0d8b3e5ba592'
  fn: owner()(address)
  is: '0x1876ebd69eee386abfb64f60017c8e797d2afb1e'
  says: owner() at the block is 0x1876ebd69eee386abfb64f60017c8e797d2afb1e
  for:
  - action
  - evidence-2
  - what
- id: owner-code
  code: '0x1876ebd69eee386abfb64f60017c8e797d2afb1e'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0x1876ebd69eee386abfb64f60017c8e797d2afb1e'
  is: 24
  says: the owner account has sent 24 transactions, so its key is live
  for:
  - action
  - what
- id: operator
  call: '0x789c246eed77c4ca396ae3997a2d0d8b3e5ba592'
  fn: operator()(address)
  is: '0x79cbbf072ed2bdd42c5f4e0cfa9c28f0816eda03'
  says: operator() at the block is 0x79cbbf072ed2bdd42c5f4e0cfa9c28f0816eda03
  for:
  - action
  - evidence-3
  - what
- id: operator-code
  code: '0x79cbbf072ed2bdd42c5f4e0cfa9c28f0816eda03'
  is: empty
  says: the operator account has no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: operator-nonce
  nonce: '0x79cbbf072ed2bdd42c5f4e0cfa9c28f0816eda03'
  is: 266
  says: the operator account has sent 266 transactions, so its key is live
  for:
  - notes
- id: no-set-operator
  selector: '0x789c246eed77c4ca396ae3997a2d0d8b3e5ba592'
  fn: setOperator(address)
  absent: true
  says: no setOperator function in the runtime code
  for:
  - evidence-2
  - what
- id: no-set-signer
  selector: '0x789c246eed77c4ca396ae3997a2d0d8b3e5ba592'
  fn: setSigner(address)
  absent: true
  says: no setSigner function in the runtime code
  for:
  - evidence-2
  - what
- id: no-transfer-owner
  selector: '0x789c246eed77c4ca396ae3997a2d0d8b3e5ba592'
  fn: transferOwnership(address)
  absent: true
  says: no transferOwnership function in the runtime code
  for:
  - evidence-2
  - what
- id: no-upgrade
  selector: '0x789c246eed77c4ca396ae3997a2d0d8b3e5ba592'
  fn: upgradeTo(address)
  absent: true
  says: no upgradeTo function in the runtime code
  for:
  - action
  - evidence-2
  - what
- id: unco
  call: '0x789c246eed77c4ca396ae3997a2d0d8b3e5ba592'
  fn: unco_token()(address)
  is: '0x5bc8fa96a2e3225c54c58feadb90e269e06ff497'
  says: unco_token() at the block is 0x5bc8fa96a2e3225c54c58feadb90e269e06ff497
  for:
  - what
- id: balance
  call: '0x5bc8fa96a2e3225c54c58feadb90e269e06ff497'
  fn: balanceOf(address)(uint256)
  args:
  - '0x789c246eed77c4ca396ae3997a2d0d8b3e5ba592'
  is: '8830000899999999800000000000'
  says: the contract holds about 8.83 billion UNCO at the block
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x5bc8fa96a2e3225c54c58feadb90e269e06ff497'
  fn: symbol()(string)
  is: UNCO
  says: the token's symbol is UNCO
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless its own code vouches in that transaction
  for:
  - justification
  - what
- id: erc1271
  bytecode: '0x789c246eed77c4ca396ae3997a2d0d8b3e5ba592'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - justification
  - what
- id: bad-sig
  call: '0x789c246eed77c4ca396ae3997a2d0d8b3e5ba592'
  fn: withdraw(uint256,uint8,bytes32,bytes32)
  args:
  - 1000000000000000000
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Invalid Signature!
  says: a withdrawal with a junk signature reverts with Invalid Signature!
  for:
  - evidence-1
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-789c246e, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-195, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Claim_Rewards pays a user UNCO in withdraw when ecrecover matches the operator fixed in the constructor
    (no setter or upgrade); the signed hash names msg.sender, its nonce and the amount. PQ-17 INFORMATIONAL liveness
    notice, unfixed third-party: users send withdraw and cannot make the operator''s account vouch; the operator
    loses nothing; the owner (EOA, nonce 24) can sweep the 8.83 billion UNCO with withdrawLostToken. Refuter agreed.
    Reader correction after verify_card caught a units error: the UNCO holding is 8.83 billion (8,830,000,900),
    not million, in What happens, Evidence, the balance check and the notes. Wording correction before filing: the
    reviewer notes say ''zero key''.'
- who: "reader-195"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: withdraw hashes msg.sender, nonce and amount, recovers with ecrecover and requires the stored operator, set only in the constructor; users send withdraw and cannot make the operator's account vouch; unfixed third-party; 8.83 billion UNCO held and the owner can sweep it."
  claims: "ab885433d26cb6c8bff70f91953539fb19cb6b8f84815bb894dfecc4c13e8a05"
related: []
---

## What happens

Claim_Rewards pays a user UNCO when the operator signs the user's address, nonce and amount. The operator is fixed at deployment. If its account takes real code, users cannot claim; warming does not help and it cannot vouch in their transaction. It holds 8.83 billion UNCO; the owner can sweep it.

## Evidence

- [Claim_Rewards](https://etherscan.io/address/0x789c246eed77c4ca396ae3997a2d0d8b3e5ba592#code) recovers the operator's signature with ecrecover and reverts unless it matches the stored operator.
- [Claim_Rewards](https://etherscan.io/address/0x789c246eed77c4ca396ae3997a2d0d8b3e5ba592#code) sets the operator only in its constructor; the owner can move the UNCO out with withdrawLostToken.
- [The operator](https://etherscan.io/address/0x79cbbf072ed2bdd42c5f4e0cfa9c28f0816eda03) has no code at the block; the contract holds about 8.83 billion UNCO.

## Reviewer notes

### Mechanism

Claim_Rewards is one verified file (Claim_Rewards.sol, 125 lines). Its constructor (lines 38-47) sets owner, operator and unco_token; operator is written nowhere else (the runtime code has one SSTORE, the userNonces increment). withdraw (lines 95-116) sets sender = msg.sender, hashes keccak256(abi.encodePacked(sender, userNonces[sender], amountUnco)) (lines 80-93), and requires isValidSignature(operator, hash, v, r, s) (lines 103-106). isValidSignature (lines 61-78) is a local pure function that compares operator with ecrecover of the Ethereum signed message hash of hash; it has no ERC-1271 call. After the check withdraw increments the caller's nonce, requires amountUnco >= 1e18 and transfers UNCO to the caller (lines 107-115). At the block operator() is 0x79cbbf072ed2bdd42c5f4e0cfa9c28f0816eda03, an account with no code and nonce 266 (a live ECDSA key); the contract holds 8,830,000,900 UNCO of 0x5bc8fa96a2e3225c54c58feadb90e269e06ff497 and no ETH. The owner (no code, nonce 24) alone can call withdrawLostToken (lines 118-125) to transfer UNCO to itself. Under the amended EIP-8151 ecrecover returns empty for an account with real code unless its own code vouches in the same transaction; the user sends withdraw (the signed hash names msg.sender) and the call never runs the operator's account, so it cannot vouch and the require reverts. Warming changes only the precompile's gas cost, not the empty result. The contract is not a proxy and has no upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for the operator: isValidSignature (lines 61-78) calls ecrecover only, and selector 0x1626ba7e is absent from the runtime code.
- Ruled out: A setter or upgrade replacing the operator: it is assigned only in the constructor (line 44); setOperator, setSigner, transferOwnership and upgradeTo selectors are absent; no proxy.
- Ruled out: A direct path for users without the operator's signature: withdraw is the only function that pays a caller and it requires isValidSignature(operator, ...); withdrawLostToken pays only the owner.
- Ruled out: A fixed gas amount or sender gas limit: ecrecover is called directly with all gas (lines 61-78), and the dossier has no replay or failed transaction.
- Ruled out: A wrong or zero key: operator() at the block is 0x79cbbf072ed2bdd42c5f4e0cfa9c28f0816eda03, non-zero, with no code and nonce 266.
- Ruled out: Value and use: this address is not a proxy, clone or unused implementation (copies 1); it holds about 8.83 billion UNCO (unpriced) and no ETH.
- Ruled out: The amended text's vouch: the user sends withdraw and the signed hash names msg.sender; the call never runs the operator's account, so its code cannot vouch. Warming affects gas only.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
