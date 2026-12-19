---
id: lpxcvx-e95068c8-signed-shortcut-lost
format: 2
title: wpxCVX permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed approval, and only by moving its account to real code; approve sets
  the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe95068c8ae3eb974bbe1d332cb96d1419625085e'
  name: LpxCvx
  code: verified
  code_url: https://etherscan.io/address/0xe95068c8ae3eb974bbe1d332cb96d1419625085e#code
  copies: 2
  family: 9668192fe6ea48492d4606a023e399c5
  admin: '0xe92cd2b13b6a849316b86d36cac887a629f1e00e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call sets the same allowance.
evidence_level: source
checks:
- id: code-here
  code: '0xe95068c8ae3eb974bbe1d332cb96d1419625085e'
  is: contract
  bytes: 6427
  says: the code at this address is a 6,427-byte contract
  for:
  - notes
- id: not-proxy
  storage: '0xe95068c8ae3eb974bbe1d332cb96d1419625085e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty, so the code runs at this address
  for:
  - notes
- id: name
  call: '0xe95068c8ae3eb974bbe1d332cb96d1419625085e'
  fn: name()(string)
  is: Wrapped Pirex CVX
  says: the token's on-chain name is Wrapped Pirex CVX
  for:
  - what
- id: symbol
  call: '0xe95068c8ae3eb974bbe1d332cb96d1419625085e'
  fn: symbol()(string)
  is: wpxCVX
  says: the token's symbol at this address is wpxCVX
  for:
  - what
- id: token-base
  source: '0xe95068c8ae3eb974bbe1d332cb96d1419625085e'
  file: contracts/LpxCvx.sol
  line: 11
  has: contract LpxCvx is ERC20, Ownable, ReentrancyGuard {
  says: LpxCvx is an ERC20 token
  for:
  - what
- id: permit-fn
  selector: '0xe95068c8ae3eb974bbe1d332cb96d1419625085e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0xe95068c8ae3eb974bbe1d332cb96d1419625085e'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0xe95068c8ae3eb974bbe1d332cb96d1419625085e'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: permit-guard
  source: '0xe95068c8ae3eb974bbe1d332cb96d1419625085e'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 125
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: permit's first guard is the deadline, with no owner or pause check
  for:
  - notes
- id: approve-body
  source: '0xe95068c8ae3eb974bbe1d332cb96d1419625085e'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 74
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0xe95068c8ae3eb974bbe1d332cb96d1419625085e'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xe95068c8ae3eb974bbe1d332cb96d1419625085e'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
- id: no-pause
  selector: '0xe95068c8ae3eb974bbe1d332cb96d1419625085e'
  fn: paused()
  absent: true
  says: the runtime code has no pause function
  for:
  - what
- id: supply
  call: '0xe95068c8ae3eb974bbe1d332cb96d1419625085e'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has issued nothing at the block
  for:
  - evidence-3
  - what
- id: wrap-open
  source: '0xe95068c8ae3eb974bbe1d332cb96d1419625085e'
  file: contracts/LpxCvx.sol
  line: 134
  has: function wrap(uint256 amount) external nonReentrant {
  says: wrap is open to any caller, with no owner gate
  for:
  - what
- id: wrap-mint
  source: '0xe95068c8ae3eb974bbe1d332cb96d1419625085e'
  file: contracts/LpxCvx.sol
  line: 137
  has: _mint(msg.sender, amount);
  says: wrap mints wpxCVX to the caller
  for:
  - what
- id: permit-ok
  call: '0xe95068c8ae3eb974bbe1d332cb96d1419625085e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xCDe0081Bc92DFf0eeE7CF0454b72F4c0e2d8451E'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 1900000000
  - 27
  - '0x16c3e529a3fb64361715d481ffc7a6e038e12481d6736a14e05100e168df1885'
  - '0x31819713e672ed04063fa26c137dba52778eec107f7d3f5cd7dc132af0183e2f'
  is: 0x
  says: a permit signed by a code-free key succeeds at the block
  for:
  - evidence-3
- id: permit-wrong
  call: '0xe95068c8ae3eb974bbe1d332cb96d1419625085e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 1900000000
  - 27
  - '0x16c3e529a3fb64361715d481ffc7a6e038e12481d6736a14e05100e168df1885'
  - '0x31819713e672ed04063fa26c137dba52778eec107f7d3f5cd7dc132af0183e2f'
  reverts_with: INVALID_SIGNER
  says: the same signature under another holder's address reverts INVALID_SIGNER
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0xcde0081bc92dff0eee7cf0454b72f4c0e2d8451e'
  is: empty
  says: the key that signed the test permit holds no code at the block
  for:
  - evidence-3
- id: curvepool
  call: '0xe95068c8ae3eb974bbe1d332cb96d1419625085e'
  fn: curvePool()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the curve pool is unset at the block, so swap reverts
  for:
  - notes
- id: held-pxcvx
  call: '0xbce0cf87f513102f22232436cca2ca49e815c3ac'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe95068c8ae3eb974bbe1d332cb96d1419625085e'
  is: '0'
  says: the contract holds no pxCVX at the block
  for:
  - notes
- id: owner
  call: '0xe95068c8ae3eb974bbe1d332cb96d1419625085e'
  fn: owner()(address)
  is: '0xE92cd2b13B6A849316B86D36CAc887a629f1E00E'
  says: the owner is set to 0xE92cd2b13B6A849316B86D36CAc887a629f1E00E, not zero
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the change as specified at its pinned commit: a 7702 delegation indicator still recovers'
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e95068c8, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-19, INFORMATIONAL: LpxCvx is the wpxCVX wrapper whose only signed shortcut is EIP-2612 permit
    (solmate ERC20 lines 130 and 154, ecrecover and the equality with the named holder; neither ERC-1271 selector
    in the 6,427-byte code), beside approve, which writes the same allowance for the caller (lines 68-74). The path
    is live at the block: a permit signed by a fresh code-free key succeeds, the same signature naming another holder
    reverts INVALID_SIGNER, permit''s only guard is the deadline, and there is no pause, owner or whitelist gate.
    The token is dormant, not retired: totalSupply is 0 at the block and has been since block 19M, it holds no pxCVX,
    but wrap (LpxCvx.sol 134) stays open to any caller and the input token is live with 1.635e24 supply, so an empty
    token is dormancy. The refuter agreed with no objection and re-ran the permit pair, the selectors and the supply
    history itself. The row stands for 2 addresses with the same code; the card is this address alone.'
- who: "reader-63"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires the named holder (solmate ERC20 130/154) while approve writes the same allowance for the caller, and a fresh key's permit succeeds at the block."
  claims: "de233046ddadb8990c7440d257251717dd3217225b3260109c9ab9d16ebcb530"
related: []
---

## What happens

LpxCvx is the wpxCVX token: wrapping pxCVX mints it, and it has a permit. Permit recovers the signer with ecrecover and requires the named holder. An account with real code loses the permit; approve sets the same allowance. No wpxCVX is outstanding at the block; wrapping stays open to any caller.

## Evidence

- [permit](https://etherscan.io/address/0xe95068c8ae3eb974bbe1d332cb96d1419625085e#code) recovers the signer with ecrecover and requires the named holder; an EIP-7702 delegation still works.
- [approve](https://etherscan.io/address/0xe95068c8ae3eb974bbe1d332cb96d1419625085e#code) sets the same allowance for the caller with no signature.
- [totalSupply](https://etherscan.io/address/0xe95068c8ae3eb974bbe1d332cb96d1419625085e#readContract) reads zero at the block, and a permit signed by a key with no code succeeds.

## Reviewer notes

### Mechanism

LpxCvx (LpxCvx.sol 11) inherits solmate's ERC20, whose permit (lib/solmate/src/tokens/ERC20.sol 116-160) rebuilds the EIP-712 digest from DOMAIN_SEPARATOR, nonces[owner] and the arguments, calls ecrecover (130) and requires the recovered address to equal the owner named in the call (154) before writing allowance[owner][spender] (156). approve (68-74) writes allowance[msg.sender][spender] with no signature, so the same allowance stays open to the holder as a direct call. permit's only guard is the deadline (125); the contract adds no pause (no paused() selector in the runtime code) and is not a proxy (EIP-1967 implementation slot zero). wrap (134-142) mints wpxCVX to any caller against pxCVX. At the block totalSupply is 0, the contract holds no pxCVX, curvePool is unset so swap reverts, and owner is the EOA 0xE92cd2b13B6A849316B86D36CAc887a629f1E00E, whose setters change only pirexCvx, curvePool and rewardReceiver.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Not a proxy and not paused: the EIP-1967 implementation slot is zero and the runtime code has no paused() selector, so no function can switch permit off.
- Ruled out: Nothing is locked: approve (ERC20.sol 68-74) writes the same allowance mapping for the caller, so an account with real code keeps the right and loses only the gasless path.
- Ruled out: Empty, not retired: totalSupply is 0 and the contract holds no pxCVX, but wrap (LpxCvx.sol 134-142) has no owner gate or pause and mints to any caller, and a permit signed by a fresh code-free key succeeds at the block.
- Ruled out: No contract-signature alternative: the runtime code holds neither ERC-1271 selector, so permit never asks the account itself; an EIP-7702 delegation still recovers under the change.
- Ruled out: The swap path is closed at the block (curvePool is unset) and carries no signature, so it changes nothing here; the owner's setters touch only pirexCvx, curvePool and rewardReceiver.
- Ruled out: The study's replay record holds no transaction for this code, so no sender-gas-limit case is cited; the row's data lists a second address with this code, whose state is its own and not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
