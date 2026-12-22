---
id: stablecoin-02da7226-signed-shortcut-lost
format: 2
title: Stablecoin permit fails for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A way of signing is lost for holders whose accounts take real code; approve by direct call remains,
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02da72264a6942a6ad279f160a3449eda384a10e'
  name: Stablecoin
  code: verified
  code_url: https://etherscan.io/address/0x5680d0dba7a8f8ad218d8290d9890809c308174f#code
  proxy_of: '0x5680d0dba7a8f8ad218d8290d9890809c308174f'
  copies: 11
  family: cb0d874edd67636b736475e1f6d3522b
  upgradeable: 'yes'
  admin: '0x0a74a3405a4451cbfc219c29923aeb227e4dca56'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit fails once their account takes real code; approve by direct call still works.
evidence_level: source
checks:
- id: permit
  source: '0x5680d0dba7a8f8ad218d8290d9890809c308174f'
  file: draft-ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the permit hash
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signercheck
  source: '0x5680d0dba7a8f8ad218d8290d9890809c308174f'
  file: draft-ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered address to equal the holder argument and reverts otherwise
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x5680d0dba7a8f8ad218d8290d9890809c308174f'
  file: ECDSAUpgradeable.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recover helper calls the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x5680d0dba7a8f8ad218d8290d9890809c308174f'
  file: ERC20Upgradeable.sol
  lines:
  - 141
  - 142
  has: function approve(address spender, uint256 amount) public virtual override returns (bool)
  says: approve sets the allowance for the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: gates
  source: '0x5680d0dba7a8f8ad218d8290d9890809c308174f'
  file: Stablecoin.sol
  line: 213
  has: function _approve(address owner, address spender, uint256 amount) internal override whenNotPaused notFrozen(owner)
    notFrozen(spender)
  says: the permit and approve paths pass the same pause and freeze gates
  for:
  - notes
- id: initlock
  source: '0x5680d0dba7a8f8ad218d8290d9890809c308174f'
  file: Stablecoin.sol
  line: 38
  has: _disableInitializers();
  says: the implementation disables its own initializers; only the proxy's state is live
  for:
  - notes
- id: mint
  source: '0x5680d0dba7a8f8ad218d8290d9890809c308174f'
  file: Stablecoin.sol
  line: 99
  has: function mint(uint256 amount) external onlyOwner returns (bool)
  says: minting is owner-only
  for:
  - what
- id: supply
  call: '0x02da72264a6942a6ad279f160a3449eda384a10e'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's supply is 0 at the block
  for:
  - evidence-3
  - what
- id: paused
  call: '0x02da72264a6942a6ad279f160a3449eda384a10e'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
- id: owner
  call: '0x02da72264a6942a6ad279f160a3449eda384a10e'
  fn: owner()(address)
  is: '0x98a85524370aff7226e541f24702ec05456df2e3'
  says: the owner that can mint and pause is set
  for:
  - what
- id: autoowner
  call: '0x02da72264a6942a6ad279f160a3449eda384a10e'
  fn: autoOwner()(address)
  is: '0x98a85524370aff7226e541f24702ec05456df2e3'
  says: the auto owner that can auto-mint and auto-burn is the same address
  for:
  - notes
- id: bridge
  call: '0x02da72264a6942a6ad279f160a3449eda384a10e'
  fn: nonce()(uint256)
  is: 0
  says: the bridge mint and burn sequence is still 0
  for:
  - notes
- id: limit
  call: '0x02da72264a6942a6ad279f160a3449eda384a10e'
  fn: autoMintMaxLimit()(uint256)
  is: 0
  says: the auto-mint limit is still 0
  for:
  - notes
- id: ownereoa
  code: '0x98a85524370aff7226e541f24702ec05456df2e3'
  is: empty
  says: the owner and auto owner key is a plain address with no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-02da7226-2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Stablecoin (verified implementation behind this proxy): the OZ permit path recovers with bare
    ecrecover and requires signer == owner with no ERC-1271 branch, so a holder whose account takes real code loses
    permit while direct approve keeps working — PQ-19, INFORMATIONAL (the row was LOW): the migration-notice shape,
    nothing locked; an EIP-7702 delegation still recovers. Dormant, not closed: supply 0, bridge sequence 0, auto-mint
    limit 0, not paused; owner and auto owner are one plain EOA (0x98a8552...Df2e3, empty code) that can mint —
    the card states this state. Kept a candidate on the author''s open question: which of the 11 same-code family
    addresses are in use — the dossier lists no copies and the 13 txs in 90d covered all 11 together (a copy-hunt
    item for the lead). No check names a team, so project and label are empty and the action is addressed to holders
    via the team. Refuters: both agreed with no objections (the first on its own block reads of the proxy slot,
    owner, supply, pause, nonce and balance, plus 9 checks; the second on the 19 refutation attempts resolved and
    the EIP-1967 slot holding the verified implementation the card describes); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover with no ERC-1271 branch while approve sets the same allowance with no signature; every check re-ran ok at the block and the address is the live proxy."
  claims: "3541a817e0aca230d9407d9cde2f20d63e8dde68a7d79ecb8d534db0aaa69e48"
related: []
---

## What happens

A holder sets a spender allowance by signed permit or by calling approve. Permit recovers the holder with ecrecover, which returns nothing once the holder's account takes real code (an EIP-7702 delegation still recovers); approve still works. At the block the supply is 0 and the owner can mint.

## Evidence

- [permit](https://etherscan.io/address/0x5680d0dba7a8f8ad218d8290d9890809c308174f#code) recovers the holder with ecrecover and requires it to equal the holder argument.
- [approve](https://etherscan.io/address/0x5680d0dba7a8f8ad218d8290d9890809c308174f#code) sets an allowance for the calling account with no signature.
- At the block [totalSupply](https://etherscan.io/address/0x02da72264a6942a6ad279f160a3449eda384a10e#readContract) reads 0 and the token is not paused.

## Reviewer notes

### Mechanism

The proxy at this address delegates to a verified implementation; the code is OpenZeppelin's upgradeable ERC20 with permit behind an upgradeable proxy. initialize() names the token, sets the caller as owner and auto owner and records the chain id; the implementation's constructor disables initializers, so only the proxy's state is live. permit(owner, spender, value, deadline, v, r, s) checks the deadline, hashes the permit struct with the stored domain, calls ECDSAUpgradeable.recover, which calls the ecrecover precompile, and requires the recovered address to equal the owner argument before approving. There is no ERC-1271 branch, so once a holder's account takes real code the recovery returns nothing and permit reverts; an EIP-7702 delegation still recovers. approve(spender, amount) takes the allowance owner from the caller and needs no signature; both paths pass through the same _approve with the same pause and freeze gates. mint() is owner-only; autoMint and autoBurn run only for the auto owner against a sequence counter and a per-mint limit. At block 26,438,999 the supply is 0, the bridge sequence and the auto-mint limit are 0, the token is not paused, and owner and auto owner are 0x98a85524370afF7226E541F24702ec05456Df2e3, a plain address with no code. The study's row covers 11 addresses with this code; the facts and state reads here are this address's own.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: An ERC-1271 path for holders whose accounts hold code: permit compares the recovered address with the holder argument and reverts otherwise; the verified source has no isValidSignature check.
- Ruled out: A second signed path: the permit recovery is the only signature check in the verified source; no other function takes v, r, s.
- Ruled out: The implementation in use alone: its constructor disables initializers, and this row's address is the proxy whose slot points at it.
- Ruled out: A failure without migration: permit works for accounts without real code, and the study lists no replay of a real transaction against this code.

### Questions

- Which of the 11 addresses that run this code are in use: the dossier lists no copies, and the study's 13 transactions in 90 days covered the 11 addresses together.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
