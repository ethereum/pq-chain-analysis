---
id: originatorstaking-1e70f45e-signed-shortcut-lost
format: 2
title: Dormant OriginatorStaking permits stop for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Uninitialized but anyone can initialize it; then a holder with code loses permit, while approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b'
  name: OriginatorStaking
  code: verified
  code_url: https://etherscan.io/address/0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that once the contract is initialized, permit stops for accounts with real code; a direct approve
  call keeps working.
evidence_level: source
checks:
- id: code
  code: '0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b'
  is: contract
  bytes: 19740
  says: the address runs 19,740 bytes of the verified OriginatorStaking code
  for:
  - notes
- id: uninitialized-slot
  storage: '0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b'
  slot: '0x0'
  is: '0x0'
  says: the Initializable flag at slot 0 is false, so initialize() was never called
  for:
  - evidence-1
  - what
- id: init-open
  call: '0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b'
  fn: initialize(string,string,address,address,address,uint128)()
  args:
  - X
  - X
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - 0
  is: 0x
  reverts: false
  says: initialize() is public and still succeeds at the block, so anyone can set the contract up
  for:
  - action
  - evidence-1
  - justification
  - what
- id: empty-name
  call: '0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b'
  fn: name()(string)
  is: ''
  says: the token has no name, so initialization never ran
  for:
  - what
- id: empty-version
  call: '0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b'
  fn: version()(string)
  is: ''
  says: the permit domain version is empty, so ERC2612 initialization never ran
  for:
  - what
- id: zero-supply
  call: '0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at this address
  for:
  - what
- id: zero-domain
  call: '0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the permit domain separator is zero, so permit was never set up
  for:
  - what
- id: zero-staked-token
  call: '0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b'
  fn: STAKED_TOKEN()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no staked token was ever set
  for:
  - what
- id: zero-vault
  call: '0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b'
  fn: REWARDS_VAULT()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no rewards vault was ever set
  for:
  - what
- id: zero-state
  call: '0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b'
  fn: state()(uint8)
  is: 0
  says: the staking state is UNINITIALIZED
  for:
  - what
- id: zero-goal
  call: '0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b'
  fn: stakingGoal()(uint256)
  is: 0
  says: no staking goal was ever set
  for:
  - what
- id: zero-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b'
  is: 0
  says: the address holds no ETH at the block
  for:
  - what
- id: permit-src
  source: '0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b'
  file: contracts/token/bases/BaseTokenUpgradeable.sol
  line: 22
  has: function permit(
  says: permit is the signed allowance path
  for:
  - evidence-2
- id: permit-recover
  source: '0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b'
  file: contracts/token/bases/BaseTokenUpgradeable.sol
  line: 43
  has: 'require(_holder == ecrecover(digest, _v, _r, _s), ''Token: invalid-permit'');'
  says: permit recovers the holder with ecrecover and requires it to equal the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-approve
  source: '0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b'
  file: contracts/token/bases/BaseTokenUpgradeable.sol
  line: 48
  has: _approve(_holder, _spender, _amount);
  says: permit sets the holder's allowance once the signature matches
  for:
  - evidence-2
  - what
- id: approve-src
  source: '0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 142
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: approve-call
  call: '0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: an approve call from any address returns true
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-3
  - what
- id: no-1271-legacy
  bytecode: '0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-3
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1e70f45e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the address is uninitialized but initialize() is public with only the initializer modifier
    and slot 0 is zero, so anyone can set it up and open staking; the permit path is dormant, not closed, and the
    row should be a dormant PQ-19 migration-notice card (INFORMATIONAL), not a removal (lead ruling 2026-12-15 13:53
    UTC).; disproof: no proxy, clone, delegatecaller or copy runs this code (scan.implementation_of empty; study
    runs table all zero), so the sentence that any proxy or copy is a s (the card was edited after this answer)'
- who: reader-134, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OriginatorStaking at 0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b is uninitialized at block 26,438,999
    (Initializable slot 0 zero; initialize() is public and still succeeds), so the permit path is dormant, not closed:
    anyone can initialize it and open staking. Once set up, permit recovers the holder with ecrecover and requires
    equality (BaseTokenUpgradeable.sol line 43), while approve sets the caller''s own allowance (ERC20Upgradeable.sol
    lines 142-145). LOW -> INFORMATIONAL PQ-19, liveness: a holder whose account takes real code loses permit; approve
    still works. No proxy or copy runs this code (family copies 1, runs table zero), so the notice stays on this
    address. Resolved the first refuter''s two objections: dormant notice, not removal, because initialize() is
    open; and the card no longer claims another address carries the notice.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OriginatorStaking is uninitialized with public initialize() (slot 0 zero, call succeeds), so the permit path is dormant; permit requires ecrecover == holder and approve works directly; the dormant PQ-19 notice holds."
  claims: "69ff6b50d5bf7490baf60a4636905f942741ef9a9e9c64c56f2cde23e67ac646"
related: []
---

## What happens

Dormant OriginatorStaking: initialize() is public and still succeeds, so anyone can set it up; supply and token fields are zero. Once set up, permit recovers the holder with ECDSA and requires equality; a holder whose account takes real code loses permit, while approve still works.

## Evidence

- [The contract](https://etherscan.io/address/0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b#code) is uninitialized: slot 0 is zero and initialize() is public and still succeeds.
- [permit](https://etherscan.io/address/0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b#code) recovers the holder with ecrecover and requires it to equal the holder.
- [approve](https://etherscan.io/address/0x1e70f45e5e773b7db7358991c9d5fb06ca082c8b#code) sets the caller's own allowance with no signature; no ERC-1271 selector is in the code.

## Reviewer notes

### Mechanism

OriginatorStaking is an upgradeable implementation. At block 26,438,999 the Initializable flag at slot 0 is zero, initialize() is public with only the initializer modifier and still succeeds from any caller (lines 89-108), and name, version, DOMAIN_SEPARATOR, STAKED_TOKEN, REWARDS_VAULT, state, stakingGoal and totalSupply are empty or zero; the address holds no ETH. So the contract is dormant, not closed: anyone can initialize it and open staking. BaseTokenUpgradeable.permit (lines 22-49) builds the EIP-712 digest from DOMAIN_SEPARATOR and PERMIT_TYPEHASH, requires _holder != address(0) (line 42), requires _holder == ecrecover(digest, _v, _r, _s) (line 43), checks expiry and nonce (lines 44-45) and calls _approve(_holder, _spender, _amount) (line 48). approve (ERC20Upgradeable.sol lines 142-145) calls _approve(_msgSender(), spender, amount) directly. ecrecover appears once in the verified source, at line 43; the code has no ERC-1271 selector. Under EIP-8151 ecrecover returns nothing when the holder's account has real code, so permit fails for that holder; an EIP-7702 delegation still recovers, and direct approve still works. No proxy or other address runs this exact code at the block (family copies 1, runs table all zero).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-size branch for a holder with code: permit has no call to the holder and neither isValidSignature selector is in the runtime code.
- Ruled out: Another signed function: ecrecover appears once in the verified source, in permit at BaseTokenUpgradeable.sol line 43.
- Ruled out: A fixed gas amount below 6,100: the permit call uses the ecrecover builtin and forwards all gas.
- Ruled out: A closed path: the contract is uninitialized and initialize() is public and still succeeds at the block, so anyone can set it up and open staking; the notice is dormant, not closed.
- Ruled out: A proxy or copy carrying the notice: the study runs table records no proxy, clone, delegatecaller or copy for this code, and family copies is 1.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
