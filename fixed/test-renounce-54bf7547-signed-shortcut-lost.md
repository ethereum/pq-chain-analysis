---
id: test-renounce-54bf7547-signed-shortcut-lost
format: 2
title: test_renounce holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0'
  name: test_renounce
  code: verified
  code_url: https://etherscan.io/address/0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: decl
  source: '0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0'
  file: test_renounce.sol
  line: 5077
  has: contract test_renounce is ERC20, ERC20Burnable, ERC20Pausable, ERC20Permit, ReentrancyGuard {
  says: the contract inherits ERC20Permit
  for:
  - what
- id: permit-fn
  selector: '0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0'
  file: test_renounce.sol
  lines:
  - 4909
  - 4932
  has: function permit( address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s ) public virtual { if (block.timestamp > deadline) { revert ERC2612ExpiredSignature(deadline); } bytes32 structHash
    = keccak256(abi.encode(PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline)); bytes32 hash =
    _hashTypedDataV4(structHash); address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer,
    owner); } _approve(owner, spender, value); }
  says: 'permit''s whole body: the deadline check, the digest, the ECDSA recovery, the signer match and the approval'
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0'
  file: test_renounce.sol
  line: 4926
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: signer-match
  source: '0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0'
  file: test_renounce.sol
  lines:
  - 4927
  - 4929
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); }
  says: the recovered address must be the holder named in the call, or permit reverts
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0'
  file: test_renounce.sol
  line: 1096
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile that EIP-8151 changes
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0'
  file: test_renounce.sol
  lines:
  - 433
  - 435
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0'
  fn: totalSupply()(uint256)
  is: 52643000000000000000000000
  says: the token has a supply at this address, so it is in use here
  for:
  - what
- id: paused
  call: '0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: owner-zero
  call: '0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is the zero address at the block, so no owner-only setter can be called
  for:
  - what
- id: holder-balance
  call: '0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa1F1CdFD74026a879bA763145270823Dad97d1B3'
  is: 52643000000000000000000000
  says: the whole supply sits in one account at the block
  for:
  - evidence-3
  - what
- id: holder-nonce
  call: '0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0'
  fn: nonces(address)(uint256)
  args:
  - '0xa1F1CdFD74026a879bA763145270823Dad97d1B3'
  is: 0
  says: the account holding the supply has used no permit
  for:
  - notes
- id: holder-eoa
  code: '0xa1f1cdfd74026a879ba763145270823dad97d1b3'
  is: empty
  says: the account holding the whole supply is an EOA with no code
  for:
  - evidence-3
- id: mint-log
  logs: '0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25322126
  to: 25322126
  count: 1
  has: '0x000000000000000000000000a1f1cdfd74026a879ba763145270823dad97d1b3'
  says: the deployment block minted the whole supply to that account
  for:
  - evidence-3
- id: mint-amount
  logs: '0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25322126
  to: 25322126
  has: '0x2b8b96bf911842dfe00000'
  says: the minted amount is the supply the token has at the block
  for:
  - evidence-3
- id: mint-only
  source: '0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0'
  file: test_renounce.sol
  line: 5106
  has: _mint(recipient, 52_643_000 * 10 ** decimals());
  says: the only mint is in the constructor, so the deployment made the whole supply
  for:
  - evidence-3
- id: mint-tx
  tx: '0x8664487aa5b39bcb901b818c5ead442653ab6b9c8f3b009ce407be28bca46c05'
  ok: true
  says: the deployment transaction succeeded and created the token
  for:
  - evidence-3
- id: pause-gate
  source: '0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0'
  file: test_renounce.sol
  lines:
  - 5130
  - 5132
  has: function pause() external onlyOwner { _pause(); }
  says: the pause switch is owner-only
  for:
  - notes
- id: owner-gate
  source: '0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0'
  file: test_renounce.sol
  lines:
  - 5113
  - 5115
  has: function transferOwnership(address newOwner) external onlyOwner { require(newOwner != address(0), "New owner
    zero address");
  says: installing a new owner is owner-only
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-54bf7547, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: test_renounce 0x54bF7547, verified source read at the block (PalladiumV3''s second family address,
    byte-identical source): permit (lines 4909-4932) recovers the signer with ECDSA and reverts unless it is the
    holder named in the call, then sets that holder''s allowance; approve (lines 433-435) sets the caller''s own
    allowance with no signature; neither ERC-1271 selector is in the 6,552 bytes. The signed path is live (paused()
    is false and a signed permit call succeeds at the block), and the token is in use: 52,643,000 minted at deployment
    and held by one account, its creator. The owner is the zero address, so the pause, blacklist and emergency-transfer
    setters are closed for good. PQ-19 migration notice, INFORMATIONAL rather than the study''s LOW: a holder loses
    only the signed route by moving its own account to real code, and approve keeps working. The refuter re-read
    the permit and approve bodies, the selectors and the state, and agreed with no objection; it noted only that
    the row''s copies metadata says 1 while the sibling card says 2, which is header metadata the tools write. Card
    checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires the holder named in the call while approve sets the caller's own allowance, neither ERC-1271 selector is in the code, and a signed permit succeeds at the block."
  claims: "57a0e210078c79d39a45fda4c1fe65005beeaefae6bf15de4966259c95839a18"
related: []
---

## What happens

test_renounce is an ERC-20 token; a holder approves a spender by ECDSA permit or by calling approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Its whole supply sits in one account, its owner is renounced, and permit has no pause check, so it is live.

## Evidence

- [permit](https://etherscan.io/address/0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0#code) recovers the signer with ECDSA and reverts unless it is the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x54bf7547a67a6f80c8cfe001b47c2eda18bfb0e0#code) sets the caller's own allowance with no signature.
- [deployment](https://etherscan.io/tx/0x8664487aa5b39bcb901b818c5ead442653ab6b9c8f3b009ce407be28bca46c05) minted the whole supply to one account, which still holds all of it at the block.

## Reviewer notes

### Mechanism

test_renounce inherits OpenZeppelin's ERC20Permit (line 5077). permit (lines 4909-4932) checks the signer's deadline, builds the EIP-712 digest over the holder, the spender, the value, the holder's nonce and the deadline, recovers the signer with ECDSA.recover (line 4926), which calls the ecrecover precompile (line 1096), and reverts unless the recovered address is the holder named in the call (lines 4927-4929); it then sets that holder's allowance (line 4931). It never asks the holder's account: neither ERC-1271 selector is in the runtime code. approve (lines 433-435) sets the caller's own allowance with no signature. Under EIP-8151 the recovery returns nothing for an account with real code, so a holder with real code cannot use permit and can still approve; an EIP-7702 delegation still recovers. The path is live at the block: permit has no pause, owner or window check; the token is not paused, its whole supply is held by one account, and owner() is the zero address, so the owner-only setters cannot be called.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for holders with real code: neither isValidSignature selector is in the runtime code, and permit calls ECDSA.recover directly (lines 4909-4932).
- Ruled out: a pause, window, phase or cap that stops the signed path: permit's body (lines 4909-4932) checks only the deadline the signer sets and the signer match; the token is not paused and its supply is 52,643,000. pause, unpause and transferOwnership are onlyOwner (lines 5113-5136) and owner() is the zero address, so nobody can pause the token or install a new owner.
- Ruled out: another signed function left out of this card: ecrecover appears once in the source, inside ECDSA.tryRecover (line 1096), and ECDSA.recover is called only from permit (line 4926).
- Ruled out: a fixed gas amount given to the recovery: the call is Solidity's built-in ecrecover (line 1096), which forwards all gas, so no constant below the new price stands in the code.
- Ruled out: a transaction that fails on its own gas limit: the dossier lists no replay of this code, so none is cited.
- Ruled out: an unused implementation or a retired copy: this address is a standalone token, not a proxy (no proxy slot, delegatecall or upgrade selector), with its own supply minted at deployment and its own renounced owner.
- Ruled out: the token having no use: its whole supply sits in the account that deployed it and that account's permit nonce is 0; the card claims nothing about how often it was called.
- Ruled out: another address running this code: the row's family is the one PalladiumV3's filed card names, and that card is that address's own; every read here is this address's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
