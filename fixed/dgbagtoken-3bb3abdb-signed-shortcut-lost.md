---
id: dgbagtoken-3bb3abdb-signed-shortcut-lost
format: 2
title: BAG token permit fails for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Holders whose accounts take real code lose signed permit; approve by direct call remains, nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3bb3abdb312088b59e7e45a0540ccc48257fa597'
  name: DGBagToken
  code: verified
  code_url: https://etherscan.io/address/0x3bb3abdb312088b59e7e45a0540ccc48257fa597#code
  copies: 2
  family: 752fa63c1e92e5ec02cb7632fdea1247
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit fails once their account takes real code; approve by direct call still works.
evidence_level: source
checks:
- id: permitfn
  source: '0x3bb3abdb312088b59e7e45a0540ccc48257fa597'
  file: ERC20.sol
  line: 189
  has: function permit(
  says: the token has a permit function
  for:
  - what
- id: recover
  source: '0x3bb3abdb312088b59e7e45a0540ccc48257fa597'
  file: ERC20.sol
  line: 226
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signercheck
  source: '0x3bb3abdb312088b59e7e45a0540ccc48257fa597'
  file: ERC20.sol
  lines:
  - 234
  - 235
  has: recoveredAddress == _owner
  says: permit requires the recovered address to equal the holder argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x3bb3abdb312088b59e7e45a0540ccc48257fa597'
  file: ERC20.sol
  lines:
  - 136
  - 147
  has: msg.sender,
  says: approve sets the allowance of the calling account, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x3bb3abdb312088b59e7e45a0540ccc48257fa597'
  file: DGBagToken.sol
  lines:
  - 56
  - 59
  has: _lightDGAmountToDeposit * RATIO
  says: getBAGTokens mints RATIO times the DG deposited
  for:
  - what
- id: lightdg
  call: '0x4b520c812e8430659fc9f12f6d0c39026c83588d'
  fn: name()(string)
  is: Decentral Games
  says: the deposited token is Decentral Games
  for:
  - what
- id: lightdgaddr
  call: '0x3bb3abdb312088b59e7e45a0540ccc48257fa597'
  fn: lightDG()(address)
  is: '0x4b520c812e8430659fc9f12f6d0c39026c83588d'
  says: lightDG points at the Decentral Games token
  for:
  - what
- id: supply
  call: '0x3bb3abdb312088b59e7e45a0540ccc48257fa597'
  fn: totalSupply()(uint256)
  is: 0
  says: the BAG supply is 0 at the block
  for:
  - evidence-3
  - what
- id: dgheld
  call: '0x4b520c812e8430659fc9f12f6d0c39026c83588d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3bb3abdb312088b59e7e45a0540ccc48257fa597'
  is: 0
  says: the contract holds no DG at the block
  for:
  - evidence-3
- id: impl
  storage: '0x3bb3abdb312088b59e7e45a0540ccc48257fa597'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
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
- who: r-3bb3abdb1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DGBagToken (BAG, two per DG): permit is ecrecover only, approve stays open: PQ-19 INFORMATIONAL notice.
    BAG supply 0 and no DG held, but getBAGTokens is open to anyone. Refuter agreed. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (ERC20.sol:226-235), approve acts for msg.sender (136-147); card states BAG supply 0 and no DG held, and getBAGTokens reopens it for any depositor"
  claims: "28b6f478d09960ec3bad78ce0c226acd1c3efbd71ee8364e2fe09e10f52943d4"
related: []
---

## What happens

This token mints two BAG for each DG token deposited, and a holder sets an allowance by signed permit or by calling approve. Permit fails once the holder's account takes real code (an EIP-7702 delegation still works); approve still works. At the block the BAG supply is 0.

## Evidence

- [permit](https://etherscan.io/address/0x3bb3abdb312088b59e7e45a0540ccc48257fa597#code) recovers the signer with ecrecover and requires it to equal the holder argument.
- [approve](https://etherscan.io/address/0x3bb3abdb312088b59e7e45a0540ccc48257fa597#code) sets an allowance for the calling account with no signature.
- At the block [totalSupply](https://etherscan.io/address/0x3bb3abdb312088b59e7e45a0540ccc48257fa597#readContract) reads 0 and the contract holds no DG.

## Reviewer notes

### Mechanism

DGBagToken extends a small ERC20 with permit. getBAGTokens(amount) pulls amount DG from the caller with transferFrom and mints amount times RATIO (2) BAG; returnBAGTokens burns twice the amount and sends the DG back. Neither has any guard beyond the balances. permit(owner, spender, value, deadline, v, r, s) checks the deadline, builds the EIP-712 digest with the owner's nonce, rejects a high s, calls ecrecover and requires a non-zero recovered address equal to owner before approving. There is no ERC-1271 branch, so a holder whose account takes real code can no longer permit under EIP-8151; an EIP-7702 delegation still recovers. approve(spender, value) sets the caller's allowance with no signature. The contract has no owner, no pause and no upgrade path. At block 26,438,999 the BAG supply is 0, the contract holds no DG and no ETH, and lightDG points at the Decentral Games (DG) token.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for holders whose accounts hold real code: permit compares the recovered address with the owner argument and reverts otherwise; the verified source has no isValidSignature call.
- Ruled out: A second signed path: permit is the only function in the verified source that takes v, r, s.
- Ruled out: A closed path: getBAGTokens has no guard beyond the DG transfer, so anyone can mint BAG and then use permit.
- Ruled out: A proxy or implementation: the code has no DELEGATECALL and the EIP-1967 implementation slot is empty.
- Ruled out: A failure without migration: permit works for accounts without real code and the code gives ecrecover all remaining gas through Solidity's built-in.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
