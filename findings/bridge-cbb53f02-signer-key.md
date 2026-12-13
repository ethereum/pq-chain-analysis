---
id: bridge-cbb53f02-signer-key
format: 2
title: Bridge pays token deposits on its verify key's ECDSA signature
status: confirmed
severity: MEDIUM
justification: Forging the verify key drains deposits at the daily cap; the fix is a new bridge the key's holder helps users move to.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x32d021f3cb2b86df799f462eec15147774e31d48"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move users to a new bridge that checks post-quantum signatures.
evidence_level: source
checks:
- id: recover
  source: '0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4'
  file: Bridge.sol
  line: 652
  has: return (recoverSigner(message, signature) == verifyAddress);
  says: verify (called by withdraw) recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: setter
  source: '0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4'
  file: Bridge.sol
  line: 600
  has: function setVerifyAddress
  says: setVerifyAddress changes the signer
  for:
  - justification
  - notes
  - action
- id: signer
  call: '0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4'
  fn: verifyAddress()(address)
  is: '0x072bc8750a0852c0eac038be3e7f2e7c7dab1e94'
  says: The signer it keeps in storage is 0x072bc8750a0852c0eac038be3e7f2e7c7dab1e94 at the block
  for:
  - what
  - notes
- id: signer-code
  code: '0x072bc8750a0852c0eac038be3e7f2e7c7dab1e94'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - notes
- id: dep
  source: '0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4'
  file: Bridge.sol
  line: 611
  has: IERC20(TRUSTED_TOKEN_ADDRESS).safeTransferFrom(msg.sender, address(this), amount);
  says: deposit pulls the user's own tokens into the bridge
  for:
  - whose
  - what
  - evidence-3
- id: pay
  source: '0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4'
  file: Bridge.sol
  line: 622
  has: IERC20(TRUSTED_TOKEN_ADDRESS).safeTransfer(msg.sender, amount);
  says: a signed withdrawal pays the caller from the pool
  for:
  - what
  - evidence-2
- id: cap
  source: '0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4'
  file: Bridge.sol
  line: 578
  has: uint public dailyTokenWithdrawLimitPerAccount = 600_000e18;
  says: a daily per-account cap of 600,000 tokens bounds each drain
  for:
  - what
  - notes
- id: no-upgrade
  selector: '0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function, so it cannot be swapped for a post-quantum verifier
  for:
  - action
  - justification
- id: held
  call: '0x39b46b212bdf15b42b166779b9d1787a68b9d0c3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4'
  is: 185022152835942487845104
  says: The bridge holds 185,022 DYP at the block
  for:
  - what
  - notes
- id: no-contracts
  source: '0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4'
  file: Bridge.sol
  line: 571
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender
  says: withdraw refuses a contract caller, so signed withdrawals go to plain accounts
  for:
  - justification
  - notes
sources:
- who: "skylenet:T-01a26228-ff04-7076-97d4-f9ce8db585de"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (Bridge.sol 615-625) pays DYP only on a signature recovered (652) against stored verifyAddress; transferAnyERC20Token is commented out, so no owner exit; no upgrade; 185,022 DYP matches held."
  claims: "14516e7b7831a0acd0807d27bb1a8d0a269eede601d2e9c2ccd79409839d6caf"
related: []
---

## What happens

The bridge holds a single token's deposits and pays withdrawals on its verify key's ECDSA signature, up to a daily per-account cap. It holds 185,022 DYP at the block. Forging the verify key drains it.

## Evidence

- [withdraw](https://etherscan.io/address/0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4#code) recovers the signature with ECDSA and requires the stored verify key.
- A signed withdrawal then [transfers](https://etherscan.io/address/0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4#code) the pool's tokens to the caller.
- [deposit](https://etherscan.io/address/0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4#code) pulls the user's own tokens in.

## Reviewer notes

### Mechanism

deposit (Bridge.sol 607-614) pulls the trusted token 0x39b46b21 from the user (611). withdraw (615-625) is open to any non-contract caller: it refuses a replayed deposit id, recovers the signature with ECDSA (652) and requires the stored verifyAddress (0x072bc875, a plain account), then pays the caller from the pool (622) within the daily per-account cap (578, 627-633). setVerifyAddress (600-602) is onlyOwner and installs another ECDSA key. At block 26,600,000 the bridge holds 185,022 DYP (unpriced here, so the header value is $0). The code is immutable: no proxy, no upgrade selector. The pool's only exit is verify-signed withdrawals, and withdraw refuses contract callers (571), so the funds reach a new deployment only through plain accounts, within the daily cap per account, with the verify key's help. Rated MEDIUM (exposure rubric, step 3): a new deployment, the verify key's holder acting.

### Checks

- eth_getCode at block 26,600,000: 7,780 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x32d021f3cb2b86df799f462eec15147774e31d48
- Sourcify/Blockscout for 0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4: verified, name Bridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- The bridge holds 185,022 DYP at block 26,600,000 (not a priced token, so the header value reads $0); tokens deposited later are exposed the same way.
- setVerifyAddress installs another ECDSA key; it does not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
