---
id: wrappedtoken-0e9bf2aa-signed-shortcut-lost
format: 2
title: WrappedToken holders lose permits after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: A holder moving to real code loses signed approvals, but can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e9bf2aa9d50f4155f47625ec2cfbb08fd8e72cf'
  name: WrappedToken
  code: verified
  code_url: https://etherscan.io/address/0x0e9bf2aa9d50f4155f47625ec2cfbb08fd8e72cf#code
  copies: 5
  family: 69aeecb42a1c5889cc36e6befb6cc990
  upgradeable: 'no'
  admin: '0xd447148db4aa5079113cd0b16505a5ce3d4b62d1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to switch from permit to direct approve calls before moving their accounts to real code.
evidence_level: source
checks:
- id: inherit
  source: '0x0e9bf2aa9d50f4155f47625ec2cfbb08fd8e72cf'
  file: contracts/WrappedToken.sol
  lines:
  - 8
  - 23
  has: contract WrappedToken is ERC20Permit, Pausable, Ownable
  says: WrappedToken inherits permit and constructs its token and signing domain
  for:
  - what
- id: permit
  source: '0x0e9bf2aa9d50f4155f47625ec2cfbb08fd8e72cf'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 49
  - 68
  has: require(signer == owner
  says: permit validates deadline and nonce-bound ECDSA holder signature then sets allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x0e9bf2aa9d50f4155f47625ec2cfbb08fd8e72cf'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 147
  - 173
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA uses ecrecover and throws on an unsuccessful recovery
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x0e9bf2aa9d50f4155f47625ec2cfbb08fd8e72cf'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 140
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance without checking a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance
  source: '0x0e9bf2aa9d50f4155f47625ec2cfbb08fd8e72cf'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 316
  - 326
  has: _allowances[owner][spender] = amount;
  says: the shared allowance writer has address checks but no pause or supply gate
  for:
  - evidence-1
  - evidence-2
  - what
- id: direct
  call: '0x0e9bf2aa9d50f4155f47625ec2cfbb08fd8e72cf'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: a read-only direct approval succeeds at the block
  for:
  - evidence-2
  - what
- id: supply
  call: '0x0e9bf2aa9d50f4155f47625ec2cfbb08fd8e72cf'
  fn: totalSupply()(uint256)
  is: 0
  says: the token supply is zero at the block
  for:
  - what
- id: pause
  call: '0x0e9bf2aa9d50f4155f47625ec2cfbb08fd8e72cf'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: hook
  source: '0x0e9bf2aa9d50f4155f47625ec2cfbb08fd8e72cf'
  file: contracts/WrappedToken.sol
  lines:
  - 51
  - 69
  has: require(!paused()
  says: pause and unpause are owner-controlled and the pause check is in the transfer hook
  for:
  - notes
- id: mint
  source: '0x0e9bf2aa9d50f4155f47625ec2cfbb08fd8e72cf'
  file: contracts/WrappedToken.sol
  lines:
  - 30
  - 32
  has: function mint(address _account, uint256 _amount) public onlyOwner
  says: the owner can mint token supply
  for:
  - notes
- id: owner
  call: '0x0e9bf2aa9d50f4155f47625ec2cfbb08fd8e72cf'
  fn: owner()(address)
  is: '0xd447148db4aa5079113cd0b16505a5ce3d4b62d1'
  says: the owner address at the block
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
- who: r-0e9bf2aa, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WrappedToken inherits ECDSA permit and direct approve. Its transfer pause does not guard allowance
    writes, and the pinned direct approval succeeds despite no current supply. Re-rated LOW to INFORMATIONAL PQ-19
    because only a holder migrating to real code loses permit; direct approval remains. Author and independent refuter
    agree, with no correction required. The notice makes no claim about assets held or current token holders.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified ERC20Permit requires holder ECDSA; direct approve reaches the same allowance write without pause or supply guards, as the pinned call confirms."
  claims: "7eb9eed75b7ee6c224e7c30ec647ddfd7501c6fe3f545df034e9662ad86a3fde"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified ERC20Permit requires holder ECDSA; direct approve reaches the same allowance write without pause or supply guards, as the pinned call confirms."
  claims: "7eb9eed75b7ee6c224e7c30ec647ddfd7501c6fe3f545df034e9662ad86a3fde"
related: []
---

## What happens

WrappedToken accepts signed allowances through permit. Under EIP-8151, holders moving to real code lose permit but retain direct approve calls; EIP-7702 delegations keep working. The token has no supply at the block.

## Evidence

- [permit](https://etherscan.io/address/0x0e9bf2aa9d50f4155f47625ec2cfbb08fd8e72cf#code) recovers the holder's signature before setting the allowance.
- [approve](https://etherscan.io/address/0x0e9bf2aa9d50f4155f47625ec2cfbb08fd8e72cf#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

WrappedToken inherits ERC20Permit without overriding permit or approve. permit checks the deadline, consumes the holder nonce, hashes the typed data, recovers the holder and calls _approve. ECDSA rejects an unsuccessful recovery; no ERC-1271 branch exists. _approve checks its two addresses and writes the allowance. approve uses the caller instead of a signature. The pause hook concerns token transfers, not approvals. At the block paused() is false and totalSupply() is 0; the allowance path has no supply gate. The owner can mint through mint; this notice does not claim current holders or assets held by the token contract.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: ERC-1271 alternative: the inherited permit uses ECDSA.recover without an account-code branch.
- Ruled out: Closed approval path: neither permit nor approve invokes the transfer pause hook or checks supply; a direct approve read-only call succeeds at the pinned block.
- Ruled out: A later settlement signature: permit sets an allowance within the same call; this is not a voucher redemption.
- Ruled out: No replay is available in this dossier; no sender-gas claim is made.
- Ruled out: No ownership attribution for held assets is made: whose is null. The scaffold's priced valuation is not evidence of absence of other assets.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
