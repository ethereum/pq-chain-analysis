---
id: ethclaim-2d850707-rotate-signer-before-migrating
format: 2
title: Token claims stop if the oracle key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the oracle's account takes real code, and the owner can replace the oracle
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d8507079ddac96612a317aa4d9d54bfb402932b'
  name: ETHClaim
  code: verified
  code_url: https://etherscan.io/address/0x2d8507079ddac96612a317aa4d9d54bfb402932b#code
  copies: 2
  family: 85a55ef40cdba2265125c99cc6bb4822
  upgradeable: 'no'
  admin: '0xb590964de90e21279cd4638088efbbaa8cdaa56f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the oracle key with setOracle before the oracle's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2d8507079ddac96612a317aa4d9d54bfb402932b'
  file: src/ETHClaim.sol
  line: 51
  has: address signer = ECDSA.recover(hash, signature);
  says: claim recovers the signer of the EIP-712 claim with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x2d8507079ddac96612a317aa4d9d54bfb402932b'
  file: src/ETHClaim.sol
  line: 52
  has: if (signer != oracle) revert InvalidSignature();
  says: the recovered signer must be the stored oracle
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x2d8507079ddac96612a317aa4d9d54bfb402932b'
  file: src/ETHClaim.sol
  line: 58
  has: vultToken.safeTransfer(recipient, amount);
  says: a valid claim transfers the token to the recipient
  for:
  - what
- id: rotate
  source: '0x2d8507079ddac96612a317aa4d9d54bfb402932b'
  file: src/ETHClaim.sol
  lines:
  - 34
  - 37
  has: function setOracle(address _oracle) external onlyOwner
  says: the owner can replace the oracle key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x2d8507079ddac96612a317aa4d9d54bfb402932b'
  file: src/ETHClaim.sol
  lines:
  - 68
  - 70
  has: function recoverERC20(address token, uint256 amount) external onlyOwner
  says: the owner can send any token amount held here to itself
  for:
  - evidence-2
  - what
- id: oracle
  call: '0x2d8507079ddac96612a317aa4d9d54bfb402932b'
  fn: oracle()(address)
  is: '0xe3f0322f0ae9c1a8a23007a7b702947460ad382d'
  says: the stored oracle key at the block
  for:
  - what
- id: oraclecode
  code: '0xe3f0322f0ae9c1a8a23007a7b702947460ad382d'
  is: empty
  says: the oracle account has no code at the block
  for:
  - notes
- id: owner
  call: '0x2d8507079ddac96612a317aa4d9d54bfb402932b'
  fn: owner()(address)
  is: '0xb590964de90e21279cd4638088efbbaa8cdaa56f'
  says: the owner who can call setOracle and recoverERC20
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xb590964de90e21279cd4638088efbbaa8cdaa56f'
  is: 22
  says: the owner account has sent 22 transactions, so it is a live key
  for:
  - action
  - justification
- id: token
  call: '0x2d8507079ddac96612a317aa4d9d54bfb402932b'
  fn: vultToken()(address)
  is: '0x192396df2ffc53f7f1c0c9f8cf9415e0f2b41697'
  says: the token claims pay out
  for:
  - what
- id: tokenname
  call: '0x192396df2ffc53f7f1c0c9f8cf9415e0f2b41697'
  fn: name()(string)
  is: MockTEST
  says: the payout token is named MockTEST
  for:
  - what
- id: bal
  call: '0x192396df2ffc53f7f1c0c9f8cf9415e0f2b41697'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2d8507079ddac96612a317aa4d9d54bfb402932b'
  is: '99999827000000000000000000'
  says: the contract holds 99,999,827 MockTEST
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2d850707, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ETHClaim pays MockTEST tokens on claim when an ECDSA signature recovers to its stored oracle,
    which the owner replaces with setOracle. Re-rated from LOW to an INFORMATIONAL migration notice (PQ-17): nothing
    breaks unless the oracle''s account takes real code, and the live owner (no code, 22 transactions) can set a
    new oracle first; recoverERC20 lets the owner withdraw the tokens, so nothing is locked. The claim path is open
    (no pause or window, 99,999,827 unpriced MockTEST held). The refuter agreed with no objections; no corrections
    to the author''s text.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: ETHClaim.sol 51-52 recover and match the stored oracle; setOracle and recoverERC20 are owner-only with a live owner; 99,999,827 MockTEST held."
  claims: "24b868c2df268c29b23c6ef468a014eaa65f317e41d866a63a64e7bbea8cd9ab"
related: []
---

## What happens

This contract pays out a token, named MockTEST, to a recipient when one stored oracle key signs the claim with ECDSA. If the oracle's account moves to real code, claims stop until the owner sets a new key; an EIP-7702 delegation keeps working. The owner can also withdraw the tokens.

## Evidence

- [claim](https://etherscan.io/address/0x2d8507079ddac96612a317aa4d9d54bfb402932b#code) recovers the signer with ECDSA and reverts unless it is the stored oracle.
- The [owner](https://etherscan.io/address/0xb590964de90e21279cd4638088efbbaa8cdaa56f) can replace the oracle with setOracle and withdraw any token with recoverERC20.

## Reviewer notes

### Mechanism

ETHClaim is a plain contract, not a proxy. claim (src/ETHClaim.sol lines 39-61) builds an EIP-712 hash of baseTxId, baseEventId, amount and recipient, recovers the signer with OpenZeppelin ECDSA.recover (line 51) and reverts unless it equals the stored oracle (line 52); it then marks the claim used and transfers amount of the immutable vultToken to the recipient (line 58). setOracle (lines 34-37, onlyOwner) replaces the oracle; recoverERC20 (lines 68-70, onlyOwner) sends any token amount to the owner. At block 26,438,999 the oracle is 0xe3f0322f0ae9c1a8a23007a7b702947460ad382d, an account with no code and nonce 0 (presumed live); the owner is 0xb590964de90e21279cd4638088efbbaa8cdaa56f, an account with no code and nonce 22. vultToken is 0x192396df2ffc53f7f1c0c9f8cf9415e0f2b41697, named MockTEST (symbol TEST, unpriced); the contract holds 99,999,827 of it and no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for an oracle with code: claim has none (lines 51-52).
- Ruled out: a proxy or clone: the contract has no upgrade path; setOracle is the only way to change the key.
- Ruled out: locked funds: recoverERC20 lets the owner withdraw the tokens without any signature (lines 68-70), so claims stopping does not lock them.
- Ruled out: a rated issue under EIP-8151 alone: the recovery uses ECDSA.recover, a staticcall with all gas, and no fixed gas amount appears in claim.
- Ruled out: activity: no transaction list or Claim logs were read; the card makes no claim about use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
