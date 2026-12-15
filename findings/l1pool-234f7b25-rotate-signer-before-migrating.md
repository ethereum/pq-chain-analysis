---
id: l1pool-234f7b25-rotate-signer-before-migrating
format: 2
title: Pool signer keys must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless signers take real code; the owner can replace a key, but two such signers stall
  pool payouts.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  name: L1Pool
  code: verified
  code_url: https://etherscan.io/address/0x234f7b256c1a05dd6fd1340addf565c6404a2a3e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x22c89137525b593dd2a18434348b550ffa5984fe'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a signer key with updateSigners before that signer's account takes real code; an EIP-7702 delegation
  still signs.
evidence_level: source
checks:
- id: signers-0
  call: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x0f3d8e8d74161d0c9a5092310dd419a0adc55c8d'
  says: the first stored signer key at the block
  for:
  - justification
  - what
- id: signers-1
  call: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x5afca7f9d8f428c8c0d8da275efd4f942d3a379a'
  says: the second stored signer key
  for:
  - justification
  - what
- id: signers-2
  call: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x22c89137525b593dd2a18434348b550ffa5984fe'
  says: the third stored signer key is the owner
  for:
  - evidence-3
  - justification
  - what
- id: signers-end
  call: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: the array holds exactly three keys
  for:
  - notes
- id: owner
  call: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  fn: owner()(address)
  is: '0x22c89137525b593dd2a18434348b550ffa5984fe'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-code
  code: '0x22c89137525b593dd2a18434348b550ffa5984fe'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - evidence-3
- id: owner-nonce
  nonce: '0x22c89137525b593dd2a18434348b550ffa5984fe'
  min: 1
  says: the owner has sent transactions, so it can send the setter call
  for:
  - action
- id: signer0-code
  code: '0x0f3d8e8d74161d0c9a5092310dd419a0adc55c8d'
  is: empty
  says: the first signer is an account with no code
  for:
  - notes
- id: signer1-code
  code: '0x5afca7f9d8f428c8c0d8da275efd4f942d3a379a'
  is: empty
  says: the second signer is an account with no code
  for:
  - notes
- id: signer0-nonce
  nonce: '0x0f3d8e8d74161d0c9a5092310dd419a0adc55c8d'
  is: 0
  says: the first signer has never sent a transaction
  for:
  - notes
- id: signer1-nonce
  nonce: '0x5afca7f9d8f428c8c0d8da275efd4f942d3a379a'
  is: 0
  says: the second signer has never sent a transaction
  for:
  - notes
- id: recover
  source: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  file: contracts/core/L1Pool.sol
  line: 450
  has: address signer = ECDSA.recover(operationHash, signatures[index]);
  says: each withdrawal signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: allowed
  source: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  file: contracts/core/L1Pool.sol
  line: 452
  has: require(isAllowedSigner(signer)
  says: the recovered address must be one of the stored signers
  for:
  - evidence-1
  - what
- id: two-sigs
  source: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  file: contracts/core/L1Pool.sol
  line: 434
  has: require(allSigners.length >=2, "invalid allSigners length");
  says: a withdrawal needs at least two signatures
  for:
  - evidence-1
  - justification
  - what
- id: two-distinct
  source: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  file: contracts/core/L1Pool.sol
  line: 436
  has: require(allSigners[0] != allSigners[1],"can not be same signer");
  says: the two signatures must come from two different keys
  for:
  - what
- id: payout
  source: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  file: contracts/core/L1Pool.sol
  line: 469
  has: IERC20(token).safeTransfer(to, amount);
  says: a signed pool withdrawal sends the token amount to the payee
  for:
  - what
- id: payout-eth
  source: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  file: contracts/core/L1Pool.sol
  line: 466
  has: 'to.call{value: amount}'
  says: a signed pool withdrawal can send ETH to the payee
  for:
  - what
- id: zero-recover
  source: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 142
  has: if (signer == address(0))
  says: a recovery that returns no address is treated as an invalid signature
  for:
  - what
- id: revert
  source: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts the call
  for:
  - what
- id: rotate
  source: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  file: contracts/core/L1Pool.sol
  lines:
  - 859
  - 866
  has: function updateSigners(address[] memory newSigners) public onlyOwner
  says: the owner replaces the whole signer set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: three-keys
  source: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  file: contracts/core/L1Pool.sol
  line: 860
  has: require(newSigners.length == 3, "newSigners must have exactly 3 signers");
  says: the replacement must be three distinct keys
  for:
  - action
  - evidence-2
- id: signers-storage
  source: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  file: contracts/core/L1Pool.sol
  line: 31
  has: address[] public signers;
  says: the keys are kept in storage, not fixed in the code
  for:
  - notes
- id: emergency
  source: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  file: contracts/core/L1Pool.sol
  lines:
  - 679
  - 683
  has: address signer = ECDSA.recover(operationHash, signatures[index]);
  says: the emergency ETH withdrawal checks the same stored signers
  for:
  - what
- id: emergency-payout
  source: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  file: contracts/core/L1Pool.sol
  line: 690
  has: 'to.call{value: amount}'
  says: the emergency ETH withdrawal sends the amount to the payee
  for:
  - what
- id: emergency-token
  source: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  file: contracts/core/L1Pool.sol
  line: 739
  has: IERC20(token).safeTransfer(to, amount);
  says: the emergency ERC20 withdrawal sends the amount to the payee
  for:
  - what
- id: pool-balances
  source: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  file: contracts/core/L1Pool.sol
  lines:
  - 589
  - 592
  has: function setPoolBalances(
  says: the owner can set pool balances
  for:
  - notes
- id: whitelist-set
  source: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  file: contracts/core/L1Pool.sol
  line: 872
  has: function addToWhitelist(address account) public onlyOwner
  says: the owner can whitelist callers of the swap and user-withdraw functions
  for:
  - notes
- id: no-1271
  selector: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 signature check
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  is: 0
  says: the address holds no ETH at the block
  for:
  - what
- id: deposit-open
  source: '0x234f7b256c1a05dd6fd1340addf565c6404a2a3e'
  file: contracts/core/L1Pool.sol
  line: 96
  has: function depositToPool(address token, uint256 amount) external payable {
  says: anyone can deposit ETH or a token into the pool
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-234f7b25, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''an owner with real code cannot'' replace a key is not shown and is wrong for a migrated
    owner: updateSigners is onlyOwner and checks the caller, not a signature, so an owner whose account takes code
    as a smart account can still call it; EIP-3607 stops a transaction from an account with code, not a call into
    this contract. Say the owner can still rotate after its account takes code, or drop the clause.; what-1: the
    prose speaks as if the pool were running; at the block it holds $0 (0 ETH, (the card was edited after this answer)'
- who: reader-126, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: L1Pool releases pool and emergency withdrawals on ECDSA signatures that recover to two of its
    three stored signer keys, and only the owner (itself the third key) can replace them with updateSigners. The
    study filed the row LOW; a notice that breaks only when a signer moves its own account to real code is INFORMATIONAL
    under PQ-17. The refuter objected twice and I corrected both: (1) the card no longer says an owner with real
    code cannot replace a key, because updateSigners checks msg.sender and EIP-3607 only stops an account with code
    from sending a transaction, so that claim was unproven; (2) the card now states that the pool holds no ETH or
    priced token at the block and that anyone can refill it through depositToPool, so it no longer reads as if funds
    were sitting here. The refuter''s other attempts held: no ERC-1271 path, no fixed gas amount, the signed path
    is open, and no party is shown holding a signature someone relied on.'
- who: "reader-126"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: withdrawals need two of three stored signer keys recovered with ECDSA, the owner replaces them with updateSigners, and the pool is empty at the block."
  claims: "c7698d09a2d7518cbb86a5806f35cc994fb1cb385789f152e9730055b8dfcd55"
related: []
---

## What happens

Withdrawals from this pool need ECDSA signatures from two of its three stored signer keys. A signer whose account takes real code is refused; its signature stops recovering. It holds no ETH or priced token at the block, but anyone can refill it, and only the owner can replace a key.

## Evidence

- [Verified source](https://etherscan.io/address/0x234f7b256c1a05dd6fd1340addf565c6404a2a3e#code) recovers each signature with ECDSA and requires at least two stored signers.
- [updateSigners](https://etherscan.io/address/0x234f7b256c1a05dd6fd1340addf565c6404a2a3e#code) replaces the three keys, and only the owner can call it.
- The [owner](https://etherscan.io/address/0x22c89137525b593dd2a18434348b550ffa5984fe) has no code and is the third stored signer key.

## Reviewer notes

### Mechanism

poolWithdraw (lines 424-473) hashes "POOL", the payee, amount, token, expiry, order id, this address and the chain id, prefixes it for eth_sign and loops over the caller's allSigners: ECDSA.recover(hash, signatures[index]), require(signer == allSigners[index]) and isAllowedSigner(signer), which scans the stored address[] signers. At least two signatures are required and the first two signers must differ. OpenZeppelin's tryRecover turns an ecrecover that returns no address into InvalidSignature, so under EIP-8151 a signature by an account with real code reverts the call. poolFeeWithdraw, emergencyWithdrawETH, emergencyWithdrawErc20 and emergencyWithdrawErc20Batch run the same loop. updateSigners, onlyOwner, is the only function after the constructor that writes signers, and it requires three distinct addresses. owner() is 0x22c89137525b593dd2a18434348b550ffa5984fe, one of the three signers: an account with no code, nonce 592.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: the selector of isValidSignature(bytes32,bytes) is absent from the runtime code, and all three stored signers are accounts with no code at the block, so every signature is checked with ecrecover.
- Ruled out: Not a fixed gas amount: the recovery goes through OpenZeppelin's ECDSA.recover, which calls ecrecover with the gas it has left, so nothing fails on activation day and this is not fixed-gas-recovery.
- Ruled out: Not implementation code behind proxies: the address is not a proxy (no EIP-1967 slots, no upgrade selectors, upgradeable read as no), it runs its own code and its constructor initialized it; the family holds this one address.
- Ruled out: The signed path is not closed: poolWithdraw has no whitelist gate, expireTime is picked by the caller, order ids are free, and the owner can set pool balances and add whitelisted callers, so it can be reopened.
- Ruled out: No party is shown holding a signed withdrawal that another relied on: the dossier carries no scan or use leads for this address, so the rated signature-rechecked case is not shown and the row stays a notice.
- Ruled out: Only ETH and the priced tokens are read: other token balances cannot be listed without logs, so the card claims nothing about them.
- Ruled out: The other two signers are accounts with no code that have never sent a transaction (nonce 0); a key that has never sent a transaction is presumed live, so the set is not shown to be short of keys.
- Ruled out: A user's own signature is not the way out: users never sign here, and their balances move on a whitelisted caller's instruction (userWithdraw), so this is not own-signature-only-exit.
- Ruled out: An owner whose account takes real code can still call updateSigners: the setter checks msg.sender, not a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
