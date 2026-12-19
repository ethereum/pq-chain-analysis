---
id: pendleinfinifisiusd-054fd342-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit on this idle share token
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  name: PendleInfinifiSIUSD
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x054fd342bb5578792ce83305fbd2ca4869352cb4#code
  copies: 2
  family: 2177f072697c153cef668d9f2d0ea729
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with approve from the holder's own address once the holder's account takes real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  file: contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 Permit digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  file: contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner; nothing asks the owner's account
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  file: contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - justification
- id: deposit-no-gate
  source: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  file: contracts/core/StandardizedYield/SYBaseUpg.sol
  lines:
  - 46
  - 60
  has: _mint(receiver, amountSharesOut);
  says: deposit has no owner or initializer gate and mints shares to the receiver
  for:
  - evidence-2
  - what
  - whose
- id: deposit-open
  call: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  fn: deposit(address,address,uint256,uint256)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0xDBDC1Ef57537E34680B898E1FEBD3D68c7389bCB'
  - '1'
  - '0'
  reverts_with: '0xfb8f41b2000000000000000000000000054fd342bb5578792ce83305fbd2ca4869352cb400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  says: a deposit of 1 siUSD passes every gate here and fails only at the caller's siUSD allowance
  for:
  - evidence-2
  - what
  - whose
- id: not-paused
  call: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  fn: paused()(bool)
  is: 'false'
  says: mints and transfers are not paused at the block
  for:
  - evidence-2
  - what
- id: pause-owner
  source: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  file: contracts/core/StandardizedYield/SYBaseUpg.sol
  lines:
  - 170
  - 175
  has: function pause() external onlyOwner {
  says: only the owner can pause the token
  for:
  - notes
- id: supply-zero
  call: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at this address
  for:
  - what
- id: name-empty
  call: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  fn: name()(string)
  is: ''
  says: the token was never named here
  for:
  - what
- id: owner-zero
  call: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the token has no owner at the block
  for:
  - what
- id: initialize-blocked
  call: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  fn: initialize(string,string)
  args:
  - Test Name
  - TEST
  reverts_with: 'Initializable: contract is already initialized'
  says: the implementation cannot be initialized directly
  for:
  - notes
- id: no-1271
  bytecode: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: proxy-slot
  storage: '0x13dd8034601ae91d1abcef4632083474fb043bb6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000054fd342bb5578792ce83305fbd2ca4869352cb4'
  says: the proxy 0x13dd8034601ae91d1abcef4632083474fb043bb6 points to this address as its implementation
  for:
  - notes
- id: proxy-supply
  call: '0x13dd8034601ae91d1abcef4632083474fb043bb6'
  fn: totalSupply()(uint256)
  is: '4522408792485616595683'
  says: the proxy runs this code with a live supply and needs its own row
  for:
  - notes
- id: team
  source: '0x054fd342bb5578792ce83305fbd2ca4869352cb4'
  file: contracts/core/StandardizedYield/implementations/InfiniFi/PendleInfiniFisiUSD.sol
  line: 33
  has: contract PendleInfinifiSIUSD is PendleERC4626UpgSYV2
  says: the verified source names the contract as Pendle's share token for InfiniFi's siUSD
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-054fd342, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PendleInfinifiSIUSD, an idle share-token implementation (verified source) behind live proxy 0x13dd8034:
    permit recovers the EIP-712 digest with OpenZeppelin''s ECDSA and requires the owner, with neither ERC-1271
    selector in the code, while approve works from the holder''s own address - the PQ-19 shape, INFORMATIONAL (the
    row was LOW), stating the dormancy: no supply, empty name, zero owner, the direct initialize reverting already-initialized,
    and yet deposit is open and unpaused (a 1-siUSD eth_call passes every gate here and fails only at the caller''s
    allowance; pause is owner-only with owner zero), so holders can arise. A delegation keeps verifying. The proxy
    runs this code with a live supply and its copy row is added; the card follows the settled sibling shape (the
    implementation card 0x0a99b6f0 and the proxy card 0x9f30507c for the same code). project=pendle comes from the
    verified source naming Pendle''s share token for InfiniFi''s siUSD. Refuter agreed with no objections; reader
    settled from the sheet.'
- who: "reader-80"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: permit recovers the EIP-712 Permit digest with OpenZeppelin's ECDSA.recover (line 51 re-read) and requires the recovered address to equal owner (line 52), with neither ERC-1271 selector in the 15,961-byte code, so a holder whose account takes real code loses permit while approve (lines 144-146) keeps working - the exact PQ-19 shape; an EIP-7702 delegation still recovers. The dormancy is stated and check-backed: no supply, empty name, zero owner, the direct initialize reverting already-initialized, and yet deposit is open (an eth_call of a 1-siUSD deposit passes every gate here and fails only at the caller's allowance) and unpaused (pause is owner-only with owner zero, so nobody can pause it here). The proxy 0x13dd8034's slot points at this implementation and runs it with a live supply (4,522 shares), which the card names and for which the copy row is added. project=pendle comes from the verified source naming Pendle's share token for InfiniFi's siUSD. The card follows the settled sibling shape (implementation card plus proxy card for the same code). whose is honestly unset. No other card covers this address."
  claims: "398cd66559093a7192e6ed163d24cc442de27bc94b749a1548d5bf689bbe06f4"
related: []
---

## What happens

This share token has no supply, name or owner, but it is not paused and anyone can still deposit and receive its shares. Its permit accepts only an ECDSA signature, so a holder whose account takes real code cannot use it; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x054fd342bb5578792ce83305fbd2ca4869352cb4#code) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path.
- [deposit](https://etherscan.io/address/0x054fd342bb5578792ce83305fbd2ca4869352cb4#code) has no owner or initializer gate and mints shares to any receiver; the token is not paused.

## Reviewer notes

### Mechanism

permit (PendleERC20PermitUpg.sol, lines 36-55) builds the EIP-712 Permit digest, recovers the signer with OpenZeppelin ECDSA.recover (line 51) and requires it to equal owner (line 52) before _approve; there is no isValidSignature call anywhere in the source. approve (PendleERC20Upg.sol, lines 144-148) lets a holder set an allowance from its own address. This address is the implementation behind proxy 0x13dd8034601ae91d1abcef4632083474fb043bb6 and was never initialized (name empty, owner zero, supply zero, initialize reverts), but deposit (SYBaseUpg.sol, lines 46-62) is guarded only by nonReentrant, the token list (InfiniFi's iUSD and siUSD and USDC) and a non-zero amount, then mints shares to the receiver; pause() needs an owner and owner() is zero, so nobody can pause it here. An eth_call of deposit with 1 siUSD reaches the siUSD transferFrom and fails only on the caller's allowance, so a depositor that approves siUSD becomes a holder whose permit recovers with ECDSA. Under EIP-8151 that recovery returns no address for an account with real code, so ECDSA.recover reverts and permit fails for that holder; an account that holds an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the code, and permit has no such branch (lines 36-55).
- Ruled out: an unused implementation, removable: this address was never initialized and initialize reverts, but its deposit is open (an eth_call with 1 siUSD fails only on the siUSD allowance), so holders can arise here; the card states its idle state.
- Ruled out: a second signature check hidden in the bytecode: the verified source is complete and the only signature verification in it is permit's ECDSA.recover.
- Ruled out: a rated issue or a fixed gas amount: permit is the holder's own fresh act, not a signature another party already holds; the code family has no replays; the recovery calls the precompile through Solidity's ecrecover, which forwards all gas.
- Ruled out: the proxy 0x13dd8034601ae91d1abcef4632083474fb043bb6 runs this code with its own state and a live supply; it needs its own row, and this card speaks for the implementation address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
