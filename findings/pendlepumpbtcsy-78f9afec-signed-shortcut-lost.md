---
id: pendlepumpbtcsy-78f9afec-signed-shortcut-lost
format: 2
title: PendlePumpBTCSY holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses the signed approval only by moving its account to real code; approve still works,
  so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  name: PendlePumpBTCSY
  code: verified
  code_url: https://etherscan.io/address/0x78f9afec0afd297bea08098ed01719b0b0f19ab2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 65
impact: liveness
action: Tell holders to approve directly, not by permit, before their accounts take real code; permit takes ECDSA
  only.
evidence_level: source
checks:
- id: code
  code: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  is: contract
  bytes: 13855
  says: the address holds 13,855 bytes of contract code at the block
  for:
  - notes
- id: not-proxy
  storage: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
  for:
  - notes
- id: permit-recover
  source: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 49
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 50
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the permit, and there is no second check of a signature
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 52
  has: _approve(owner, spender, value);
  says: on a match, permit sets the signer's own allowance
  for:
  - notes
- id: permit-deadline
  source: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 43
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: the only window on a permit is the deadline its signer picks
  for:
  - notes
- id: ecrecover
  source: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover reaches the ecrecover precompile, whose answer EIP-8151 changes
  for:
  - evidence-1
  - what
- id: permit-runs
  call: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xCbB533e456c293743244805689C2F49Ac3406d7b'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 2000000000
  - 28
  - '0x752bd74a2bfedc8d8c1c6c04e5100b7bae99e1d8909b0ebe6c29b2302dc52b2b'
  - '0x4894952d658513a16614c3aaba3d2cc308f2c540534524633e47d85e7a23d759'
  is: 0x
  says: a permit signed by an account with no code and nonce 0, with a deadline in 2033, runs at the block
  for:
  - evidence-3
  - what
- id: signer-no-code
  code: '0xcbb533e456c293743244805689c2f49ac3406d7b'
  is: empty
  says: the account that signed the permit has no code at the block
  for:
  - evidence-3
  - what
- id: approve
  source: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 133
  has: function approve(address spender, uint256 amount) external virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-allowance
  source: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 257
  - 263
  has: _allowances[owner][spender] = amount;
  says: the allowance is written directly, with no pause check on the way
  for:
  - notes
- id: pause-hook
  source: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  line: 170
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: the pause guards transfers only, not the allowance functions
  for:
  - notes
- id: pause-fn
  source: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 162
  - 168
  has: function pause() external onlyOwner {
  says: only the owner can pause, and that pauses transfers only
  for:
  - notes
- id: owner
  call: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  fn: owner()(address)
  is: '0x2aD631F72fB16d91c4953A7f4260A97C2fE2f31e'
  says: the owner is a live address, so the pause function can be called by it
  for:
  - notes
- id: paused
  call: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  fn: paused()(bool)
  is: false
  says: the pause is off at the block
  for:
  - notes
- id: supply
  call: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  fn: totalSupply()(uint256)
  is: 17601150
  says: shares are outstanding at the block
  for:
  - evidence-3
  - whose
- id: balance-this
  call: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  is: 0
  says: the contract holds none of its own shares
  for:
  - whose
- id: balance-owner
  call: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2aD631F72fB16d91c4953A7f4260A97C2fE2f31e'
  is: 0
  says: the owner holds none of the shares, so the outstanding ones are held by others
  for:
  - whose
- id: permit-selector
  selector: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: approve-selector
  selector: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature
  for:
  - action
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy isValidSignature
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - action
  - justification
  - what
- id: yield-token
  call: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  fn: yieldToken()(address)
  is: '0xf469fbd2abcd6b9de8e169d128226c0fc90a012e'
  says: the shares are for pumpBTC
  for:
  - what
- id: pumpbtc
  source: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/Pump/PendlePumpHelperLib.sol
  line: 9
  has: address internal constant PUMP_BTC = 0xF469fBD2abcd6B9de8E169d128226C0Fc90a012e;
  says: the base token the contract names is pumpBTC
  for:
  - what
- id: mint-shares
  source: '0x78f9afec0afd297bea08098ed01719b0b0f19ab2'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  line: 52
  has: _mint(receiver, amountSharesOut);
  says: a deposit mints shares to the receiver, so the token is a share token
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-78f9afec, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PendlePumpBTCSY 0x78f9afec, verified source read at the block: permit recovers the signer with
    ECDSA only (no ERC-1271 selector is in the runtime code) and a real permit executes at the block from an account
    with no code, while the direct approve sets the caller''s own allowance and returns true; the only pause is
    owner-only and guards transfers, not permit or approve. The token''s 17,601,150 shares are backed by 17,601,150
    pumpBTC it holds. PQ-19 migration notice, INFORMATIONAL rather than the study''s LOW: a holder whose account
    takes real code loses only the signed approval and keeps approve. The refuter re-read the permit, approve, the
    selectors and the pause and agreed with no objection. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and no ERC-1271 path exists, a real permit executes at the block, and approve works while the only pause guards transfers."
  claims: "a9be3c10c3479573d2d547bf4aab491ecbecebcca6594078a532d9aa45fb1556"
related: []
---

## What happens

A holder of this pumpBTC share token approves a spender by ECDSA permit or by a direct approve call. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps it. The permit path is live: a permit signed by an account with no code runs at the block.

## Evidence

- [permit](https://etherscan.io/address/0x78f9afec0afd297bea08098ed01719b0b0f19ab2#code) recovers the signer with ECDSA and requires it to equal the owner named in the call.
- The holder can call [approve](https://etherscan.io/address/0x78f9afec0afd297bea08098ed01719b0b0f19ab2#code) directly, which sets the caller's own allowance without a signature.
- [The token](https://etherscan.io/token/0x78f9afec0afd297bea08098ed01719b0b0f19ab2) accepts a permit signed by an account with no code at the block, and its shares are outstanding.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 34-53) requires block.timestamp <= deadline, hashes the EIP-712 struct with _useNonce(owner), recovers the signer with ECDSA.recover (line 49), requires the result to equal owner (line 50) and calls _approve(owner, spender, value) (line 52). ECDSA.recover ends in the ecrecover precompile (ECDSA.sol, line 139): under EIP-8151 it returns nothing when the recovered account has real code, so that require fails for a holder whose account took real code, while an EIP-7702 delegation still recovers. approve (PendleERC20.sol, lines 129-133) sets the caller's own allowance through _approve (lines 257-263), which writes _allowances with no signature and no pause check. Neither ERC-1271 selector is in the runtime code, so such a holder is not asked another way. The address is not a proxy (the EIP-1967 slot is empty), has no upgrade function, and its owner-only pause (SYBase.sol, lines 162-168) guards only _beforeTokenTransfer (line 170), so no setter closes permit. The token has shares outstanding and holds none of them itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, so a holder with real code is not asked another way.
- Ruled out: A guard that could close permit: its only checks are the signer's deadline and the owner's nonce, and _approve writes the allowance without the pause hook. The pause is off at the block; the owner-only pause guards transfers, not permit or approve.
- Ruled out: A fixed gas amount: the recovery is a plain ecrecover call that forwards the gas it is given; the dossier lists no replay of this contract, so none is cited and no gas claim is made.
- Ruled out: Liveness: a permit from an account with no code, at nonce 0, with a deadline in 2033, runs at the block.
- Ruled out: A second signed path: a search of the verified source finds no ecrecover, ECDSA.recover or isValidSignature other than permit's.
- Ruled out: The address is in use: 65 calls in the 90 days to the block, shares outstanding, and it is not a proxy (the EIP-1967 slot is empty).
- Ruled out: The row came in rated LOW; nothing is locked and the direct approve call survives, so this notice is INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
