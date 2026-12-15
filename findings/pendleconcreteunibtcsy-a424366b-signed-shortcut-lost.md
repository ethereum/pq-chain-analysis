---
id: pendleconcreteunibtcsy-a424366b-signed-shortcut-lost
format: 2
title: Share holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: Permit fails only after a holder moves to real code; a direct approve does the same, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa424366bcf639628b400d7c0e0607c6b2e2b4e68'
  name: PendleConcreteUniBTCSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x351ffac2a1a4e378f7f21b71cd675ee028105fd4#code
  proxy_of: '0x351ffac2a1a4e378f7f21b71cd675ee028105fd4'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders to use approve, not permit, once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: recover
  source: '0x351ffac2a1a4e378f7f21b71cd675ee028105fd4'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x351ffac2a1a4e378f7f21b71cd675ee028105fd4'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 148
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x351ffac2a1a4e378f7f21b71cd675ee028105fd4'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 60
  has: _mint(receiver, amountSharesOut);
  says: deposits mint shares to the depositor's receiver, so shares are users' money
  for:
  - whose
- id: team
  source: '0x351ffac2a1a4e378f7f21b71cd675ee028105fd4'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  line: 12
  has: Pendle's ERC20 implementation
  says: 'the verified source names the team: Pendle'
  for:
  - project
- id: impl
  storage: '0xa424366bcf639628b400d7c0e0607c6b2e2b4e68'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000351ffac2a1a4e378f7f21b71cd675ee028105fd4'
  says: the proxy runs the PendleConcreteUniBTCSY implementation
  for:
  - what
- id: yt
  call: '0xa424366bcf639628b400d7c0e0607c6b2e2b4e68'
  fn: yieldToken()(address)
  is: '0xb1cdf3c96000330f018b7d7df5bee5e7f9e13b62'
  says: the wrapped yield token is the Concrete vault share ctCornuniBTC
  for:
  - what
- id: supply
  call: '0xa424366bcf639628b400d7c0e0607c6b2e2b4e68'
  fn: totalSupply()(uint256)
  is: '279499346394884'
  says: shares are in issue at the block
  for:
  - what
- id: paused
  call: '0xa424366bcf639628b400d7c0e0607c6b2e2b4e68'
  fn: paused()(bool)
  is: 'false'
  says: the wrapper is not paused at the block
  for:
  - what
- id: held
  call: '0xb1cdf3c96000330f018b7d7df5bee5e7f9e13b62'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa424366bcf639628b400d7c0e0607c6b2e2b4e68'
  is: '279499346394884'
  says: the proxy holds ctCornuniBTC vault shares backing the SY shares
  for:
  - notes
- id: no1271
  selector: '0x351ffac2a1a4e378f7f21b71cd675ee028105fd4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 entry point
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x351ffac2a1a4e378f7f21b71cd675ee028105fd4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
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
- who: r-a424366b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-118, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL migration notice: Pendle SY Concrete CornuniBTC Vault proxy; permit is ECDSA only
    with no ERC-1271 path, approve is direct, pause guards only transfers; shares in issue; refuter agrees'
- who: "reader-118"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit recovers via ECDSA.recover and requires signer == owner (PendleERC20PermitUpg.sol:51-52), no ERC-1271; approve (PendleERC20Upg.sol:144-148) does the same act; paused() false, pause not on permit."
  claims: "2f90f04c99d4674138d0407570fda2f020f124f9ed798536ac9c8fd40bd5311c"
related: []
---

## What happens

This Pendle wrapper of a Concrete uniBTC vault issues shares whose permit accepts only an ECDSA signature from the holder. A holder whose account takes real code can no longer permit; an EIP-7702 delegation still can, and approve works for all. Shares are in issue and it is not paused.

## Evidence

- [permit](https://etherscan.io/address/0x351ffac2a1a4e378f7f21b71cd675ee028105fd4#code) recovers the signer with ECDSA and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x351ffac2a1a4e378f7f21b71cd675ee028105fd4#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to PendleConcreteUniBTCSY (EIP-1967 slot). permit (PendleERC20PermitUpg.sol, lines 36-55) builds the EIP-712 hash, recovers the signer with ECDSA.recover (line 51), requires it to equal owner (line 52) and sets the allowance. There is no ERC-1271 branch and the implementation has no isValidSignature selector. approve (PendleERC20Upg.sol, lines 144-148) sets the same allowance for msg.sender. Pause (SYBaseUpg.sol line 178) gates only token transfers, mints and burns through _beforeTokenTransfer, not approve or permit; paused() is false at the block. At the block the proxy is named 'SY Concrete CornuniBTC Vault', has 279,499,346,394,884 shares in issue and holds the same amount of the Concrete vault share ctCornuniBTC (its yieldToken, unpriced, so value.usd is 0); it holds no ETH, uniBTC, WBTC, FBTC or cbBTC. Deposits mint shares to the depositor's receiver (SYBaseUpg.sol line 60), so what it holds backs users' shares.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit calls only ECDSA.recover (lines 51-52), and the implementation's code has no 0x1626ba7e selector.
- Ruled out: an unused implementation: this address is the initialized proxy with its own name, owner and shares in issue; the implementation 0x351ffac2 was settled as not used on its own.
- Ruled out: a pause that closes the path: paused() is false, and pause gates transfers only, not approve or permit.
- Ruled out: a rated issue: no fixed gas to the precompile; permit is a shortcut beside approve, not a signature another party relies on later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
