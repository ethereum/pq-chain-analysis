---
id: usde-dd8893d0-signed-shortcut-lost
format: 2
title: USDe holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only permit, and only by moving its own account to real code; the direct approve keeps
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd8893d09c3b056cfa12d8c1912c721669b5a7e2'
  name: USDe
  code: verified
  code_url: https://etherscan.io/address/0xdd8893d09c3b056cfa12d8c1912c721669b5a7e2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd7b51dac85c8545b3f7a464b810716528af16285'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code and approve keeps working; the owner can
  restart minting here.
evidence_level: source
checks:
- id: name-here
  call: '0xdd8893d09c3b056cfa12d8c1912c721669b5a7e2'
  fn: name()(string)
  is: USDe
  says: 'the address the row names answers name() with USDe: it is a USDe token deployment'
  for:
  - notes
- id: supply-here
  call: '0xdd8893d09c3b056cfa12d8c1912c721669b5a7e2'
  fn: totalSupply()(uint256)
  is: '0'
  says: 'this deployment''s total supply is 0 at the block: nobody holds any of this token'
  for:
  - what
- id: minter-here
  call: '0xdd8893d09c3b056cfa12d8c1912c721669b5a7e2'
  fn: minter()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the minter is unset at the block, so the code cannot mint here today
  for:
  - what
- id: mint-guard
  source: '0xdd8893d09c3b056cfa12d8c1912c721669b5a7e2'
  file: USDe.sol
  lines:
  - 22
  - 29
  has: function setMinter(address newMinter) external onlyOwner { emit MinterUpdated(newMinter, minter); minter
    = newMinter; } function mint(address to, uint256 amount) external { if (msg.sender != minter) revert OnlyMinter();
  says: 'tokens are created only by an account the owner has set: mint pays only the set minter, and setMinter is
    owner-only'
  for:
  - action
  - evidence-2
  - what
- id: permit-shape
  source: '0xdd8893d09c3b056cfa12d8c1912c721669b5a7e2'
  file: ERC20Permit.sol
  lines:
  - 60
  - 67
  has: 'address signer = ECDSA.recover(hash, v, r, s); require(signer == owner, "ERC20Permit: invalid signature");
    _approve(owner, spender, value);'
  says: permit recovers the holder's ECDSA signature, requires it to equal the holder named in the call, and sets
    the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0xdd8893d09c3b056cfa12d8c1912c721669b5a7e2'
  file: ERC20.sol
  line: 136
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: the same code lets a holder set a spender by a direct approve call
  for:
  - justification
  - what
- id: this-code
  code: '0xdd8893d09c3b056cfa12d8c1912c721669b5a7e2'
  is: contract
  bytes: 7479
  says: the address the row names runs 7,479 bytes of contract code, not a delegation
  for:
  - notes
- id: live-name
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: name()(string)
  is: USDe
  says: the second deployment also answers name() with USDe
  for:
  - notes
- id: live-supply
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: totalSupply()(uint256)
  is: '4845824575566377595823503861'
  says: the second deployment holds 4,845,824,575.566377595823503861 USDe of supply at the block
  for:
  - notes
- id: live-zero
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '0'
  says: none of the second deployment's supply sits at the zero address, so its supply is held at other addresses
  for:
  - notes
- id: live-owner
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: owner()(address)
  is: '0xe8dc0fab349ea169283c48ccfd09d797e6db7c94'
  says: the second deployment's owner differs from this address's owner 0xd7b51dac85c8545b3f7a464b810716528af16285
  for:
  - notes
- id: live-minter
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: minter()(address)
  is: '0xe3490297a08d6fc8da46edb7b6142e4f461b62d3'
  says: the second deployment has its own set minter
  for:
  - notes
- id: live-code
  code: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  is: contract
  bytes: 7567
  says: the second deployment runs its own 7,567-byte code, not this address's 7,479 bytes
  for:
  - notes
- id: live-slot
  storage: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the second deployment's EIP-1967 implementation slot is empty, so it does not run this code through that
    kind of proxy
  for:
  - notes
- id: no-runner
  ref: https://raw.githubusercontent.com/ethereum/pq-chain-analysis/d5354d945fe305d35d8d09e3be49f60af7ebbc47/review/data/runs.tsv.gz
  says: the study's scan row lists no proxy pointing at it and no clone, delegate or EIP-7702 account running its
    code (all four columns 0)
  for:
  - notes
- id: no-1271
  bytecode: '0xdd8893d09c3b056cfa12d8c1912c721669b5a7e2'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is absent from the token's runtime code
  for:
  - justification
  - what
- id: owner-here
  call: '0xdd8893d09c3b056cfa12d8c1912c721669b5a7e2'
  fn: owner()(address)
  is: '0xd7b51dac85c8545b3f7a464b810716528af16285'
  says: the deployment has a live owner that can call setMinter
  for:
  - action
  - evidence-2
  - what
- id: owner-safe-threshold
  call: '0xd7b51dac85c8545b3f7a464b810716528af16285'
  fn: getThreshold()(uint256)
  is: '1'
  says: the owner Safe confirms with a single signature, so it can act
  for:
  - what
- id: owner-safe-nonce
  call: '0xd7b51dac85c8545b3f7a464b810716528af16285'
  fn: nonce()(uint256)
  is: '110'
  says: the owner Safe has executed 110 transactions, so it is a live actor, not an abandoned address
  for:
  - action
  - evidence-2
  - what
- id: owner-safe-code
  call: '0xd7b51dac85c8545b3f7a464b810716528af16285'
  fn: masterCopy()(address)
  is: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  says: the owner is a Gnosis Safe v1.3.0 proxy, so it can act whenever its signer signs
  for:
  - notes
- id: renounce-shut
  source: '0xdd8893d09c3b056cfa12d8c1912c721669b5a7e2'
  file: USDe.sol
  lines:
  - 32
  - 34
  has: function renounceOwnership() public view override onlyOwner { revert CantRenounceOwnership(); }
  says: 'the owner cannot give ownership up: renounceOwnership reverts, so the reopening stays possible'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xdd8893d0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the settle is wrong - the minter path is not closed for good: setMinter is onlyOwner
    (USDe.sol lines 22-25), renounceOwnership reverts (lines 32-34), and the owner 0xd7b51dac85c8545b3f7a464b810716528af16285
    is a live Gnosis Safe (masterCopy 0xd9db270c1b5e3bd161e8c8503c55ceabee709552, threshold 1, 110 executed transactions
    at the block), so a live key can set a minter and mint; per patterns.md a contract that could be restarted keeps
    its finding and says it is dormant - write the PQ-19  (the card was edited after this answer)'
- who: reader-123, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The author read the deployment as unused (zero supply, minter unset) and proposed removal; the
    refuter objected that setMinter is owner-only with renounceOwnership reverting and the owner a live Safe (threshold
    1, 110 executed transactions), so the signed path can reopen, and that the live USDe deployment had no row.
    I corrected the draft to a dormant PQ-19 migration notice (INFORMATIONAL), keeping the refuter''s answer as
    refute-before-edit.json: nobody can hold the token here today, but the owner can restart minting, and holders
    would then lose permit alone while approve keeps working. The corrected checks re-read supply, minter, the owner
    Safe''s liveness, the ERC-1271 absence and the second deployment''s independence at the block; the live deployment
    takes a row of its own, added from this row.'
- who: "reader-123"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover to equal the named holder (ERC20Permit.sol:64-67), approve (ERC20.sol:136) needs no signature, no ERC-1271, and the checks read the path dormant and reopenable."
  claims: "15172f8d9596395082b6d9375726bc3356184353860ccd2c8ccc15f0797c53c5"
related: []
---

## What happens

permit recovers the holder's ECDSA signature and requires it to equal the holder named in the call; a direct approve needs no signature. A holder whose account takes real code loses permit and keeps approve; the token is dormant here, and its live owner can restart minting.

## Evidence

- [permit](https://etherscan.io/address/0xdd8893d09c3b056cfa12d8c1912c721669b5a7e2#code) recovers the signer with ECDSA, requires it to equal the holder, and sets the allowance.
- [setMinter](https://etherscan.io/address/0xdd8893d09c3b056cfa12d8c1912c721669b5a7e2#code) is owner-only, and the owner is a Safe that has sent 110 transactions, so minting can restart here.

## Reviewer notes

### Mechanism

ERC20Permit's permit (ERC20Permit.sol, lines 60-67) recovers the signature with ECDSA.recover, requires the recovered signer to equal the holder named in the call, and sets that holder's allowance through _approve; approve (ERC20.sol, line 136) needs no signature, so the same act stays open directly. Under EIP-8151 ecrecover returns no address for an account with real code, so a holder whose account takes real code fails the equality and permit reverts for it; an EIP-7702 delegation still recovers. At the block this deployment has no supply (totalSupply 0) and no minter (minter unset), so nobody holds or moves the token here; mint pays only a minter the owner sets (USDe.sol, lines 22-29), setMinter is owner-only, the owner is a Gnosis Safe v1.3.0 proxy (threshold 1, 110 executed transactions) and renounceOwnership reverts (USDe.sol, lines 32-33), so the owner can restart minting and the signed path can come back into use. A second USDe deployment carries the live supply with its own owner and minter and its own code; no proxy, clone or delegated account runs this code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder whose account has code: the isValidSignature selector is absent from the token's runtime code.
- Ruled out: a live use today: the deployment's supply is 0 and its minter is unset, so no holder exists here at the block.
- Ruled out: a copy of the live deployment running this code: the live USDe runs its own 7,567-byte code with its own owner and minter, its EIP-1967 slot is empty, and the study's scan lists no proxy, clone or delegated account running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
