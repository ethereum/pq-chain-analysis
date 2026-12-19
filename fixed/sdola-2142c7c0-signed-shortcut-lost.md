---
id: sdola-2142c7c0-signed-shortcut-lost
format: 2
title: sDola holders lose signed permits once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit takes only the holder's ECDSA signature; a holder can still approve directly, and none exists
  yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2142c7c052e3b4a92e7d9f47410d6a7e6ede8f71'
  name: sDola
  code: verified
  code_url: https://etherscan.io/address/0x2142c7c052e3b4a92e7d9f47410d6a7e6ede8f71#code
  copies: 2
  family: 8f03b03751ab74ca4365bfe97d124c1d
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Holders: approve spenders with a direct approve call instead of a signed permit once your account takes
  real code.'
evidence_level: source
checks:
- id: supply0
  call: '0x2142c7c052e3b4a92e7d9f47410d6a7e6ede8f71'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no sDOLA shares exist at this address
  for:
  - justification
  - what
- id: holds0
  call: '0xe5f24791e273cb96a1f8e5b67bc2397f0ad9b8b4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2142c7c052e3b4a92e7d9f47410d6a7e6ede8f71'
  is: '0'
  says: the vault has nothing staked in DolaSavings
  for:
  - what
- id: deposit-open
  source: '0x2142c7c052e3b4a92e7d9f47410d6a7e6ede8f71'
  file: lib/solmate/src/mixins/ERC4626.sol
  line: 46
  has: function deposit(uint256 assets, address receiver) public virtual returns (uint256 shares) {
  says: deposit is public with no access gate; depositors receive the shares
  for:
  - what
  - whose
- id: preview-1dola
  call: '0x2142c7c052e3b4a92e7d9f47410d6a7e6ede8f71'
  fn: previewDeposit(uint256)(uint256)
  args:
  - '1000000000000000000'
  is: '1000000000000000000'
  says: a first deposit of 1 DOLA mints 1e18 shares, meeting MIN_SHARES
  for:
  - what
- id: permit-line
  source: '0x2142c7c052e3b4a92e7d9f47410d6a7e6ede8f71'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit accepts only the holder's ECDSA signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-line
  source: '0x2142c7c052e3b4a92e7d9f47410d6a7e6ede8f71'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: a direct approve sets the same allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0x2142c7c052e3b4a92e7d9f47410d6a7e6ede8f71'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2142c7c0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: sDola (Inverse Finance code, standalone, not upgradeable; verified): permit accepts only the
    holder''s ECDSA signature, with no ERC-1271 path, and approve sets the same allowance directly. Re-rated from
    LOW to INFORMATIONAL PQ-19. At the block it has no shares and holds nothing, but anyone can deposit. The first
    author proposed it as an unused copy; the refuter showed it is a standalone vault with open deposits (''file
    everything we find''), so a fresh author wrote the card, and its refuter agreed. The live sDOLA 0xb45ad160 is
    added as its own row.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs recovered==owner (solmate ERC20.sol:154), approve sets the same allowance directly (68-69), no 1271 selector; supply 0 and open deposit confirmed on node"
  claims: "758e63cfdaaca0130c8581a195e4a31e470e0bd1623bab0efa7c529ee5475f9a"
related: []
---

## What happens

This sDola vault lets a holder grant an allowance by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At the block it has no shares and holds nothing, but anyone can still deposit.

## Evidence

- [permit](https://etherscan.io/address/0x2142c7c052e3b4a92e7d9f47410d6a7e6ede8f71#code) requires the ECDSA-recovered address to equal the owner; approve sets the same allowance without a signature.

## Reviewer notes

### Mechanism

permit (solmate ERC20.sol, lines 116-158) recovers the EIP-712 Permit digest with ecrecover and requires the recovered address to be non-zero and equal to owner (line 154), then sets the allowance. There is no ERC-1271 fallback. approve (line 68) sets allowance[msg.sender][spender] directly, so a holder whose account has real code keeps the same result by calling approve. deposit and mint (ERC4626.sol, lines 46-71) are public; sDola's afterDeposit only requires the supply to reach MIN_SHARES (1e18) and stakes into DolaSavings. previewDeposit(1 DOLA) gives 1e18 shares, so a first deposit of 1 DOLA creates holders.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: not in use: the address is a standalone, non-upgradeable vault (not an implementation) whose deposits are open; zero supply, unset operator and lastKUpdate 0 show it idle, not retired.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: the family's replay (tx 0xdc23d573..., a CoW settlement) runs through the other copy 0xb45ad160634c528cc3d2926d9807104fa3157305, not this address; that copy (same gov, savings and DOLA asset, 12.7 million sDOLA in supply) should get its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
