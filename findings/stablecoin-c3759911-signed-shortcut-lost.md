---
id: stablecoin-c3759911-signed-shortcut-lost
format: 2
title: USDI permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit is lost only if a holder moves its account to real code; approve still works, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3759911c8e7cd877ce6461ab91c1a7b589b2b8f'
  name: StableCoin
  code: verified
  code_url: https://etherscan.io/address/0x26e78e4a4bdc46ea400713f2acea94894deaa3c0#code
  proxy_of: '0x26e78e4a4bdc46ea400713f2acea94894deaa3c0'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8058c8a6c68a6574c32faf84654daf5e4ad44ab8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to approve spenders directly, since permit refuses their signatures.
evidence_level: source
checks:
- id: impl
  storage: '0xc3759911c8e7cd877ce6461ab91c1a7b589b2b8f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000026e78e4a4bdc46ea400713f2acea94894deaa3c0'
  says: the proxy runs the StableCoin implementation 0x26e78e4a
  for:
  - notes
- id: ecrec
  source: '0x26e78e4a4bdc46ea400713f2acea94894deaa3c0'
  file: StableCoin.sol
  line: 714
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: recover
  source: '0x26e78e4a4bdc46ea400713f2acea94894deaa3c0'
  file: StableCoin.sol
  line: 820
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the typed permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x26e78e4a4bdc46ea400713f2acea94894deaa3c0'
  file: StableCoin.sol
  line: 821
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit approves only when the recovered signer is the token owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x26e78e4a4bdc46ea400713f2acea94894deaa3c0'
  file: StableCoin.sol
  lines:
  - 289
  - 293
  has: _approve(owner, spender, amount);
  says: approve sets the same allowance for the caller directly, with no signature
  for:
  - action
  - justification
  - what
- id: pausegate
  source: '0x26e78e4a4bdc46ea400713f2acea94894deaa3c0'
  file: StableCoin.sol
  line: 881
  has: internal override whenNotPaused
  says: every allowance change, by permit or approve, needs the token unpaused
  for:
  - what
- id: unpause
  source: '0x26e78e4a4bdc46ea400713f2acea94894deaa3c0'
  file: StableCoin.sol
  lines:
  - 875
  - 877
  has: function unpause() external onlyOwner
  says: the owner can lift the pause
  for:
  - evidence-2
  - what
- id: paused
  call: '0xc3759911c8e7cd877ce6461ab91c1a7b589b2b8f'
  fn: paused()(bool)
  is: true
  says: the token is paused at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0xc3759911c8e7cd877ce6461ab91c1a7b589b2b8f'
  fn: owner()(address)
  is: '0x29b4dd06a306b90d8c1657bc0a39c2f4a53712b1'
  says: the owner that can unpause
  for:
  - evidence-2
  - what
- id: ownercode
  code: '0x29b4dd06a306b90d8c1657bc0a39c2f4a53712b1'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: ownernonce
  nonce: '0x29b4dd06a306b90d8c1657bc0a39c2f4a53712b1'
  is: 3
  says: the owner has sent 3 transactions
  for:
  - notes
- id: unpausecall
  call: '0xc3759911c8e7cd877ce6461ab91c1a7b589b2b8f'
  data: '0x3f4ba83a'
  from: '0x29b4dd06a306b90d8c1657bc0a39c2f4a53712b1'
  is: 0x
  says: an unpause call from the owner succeeds at the block
  for:
  - evidence-2
  - what
- id: supply
  call: '0xc3759911c8e7cd877ce6461ab91c1a7b589b2b8f'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000
  says: the supply is 1,000,000 USDI
  for:
  - evidence-2
  - what
- id: ownerbal
  call: '0xc3759911c8e7cd877ce6461ab91c1a7b589b2b8f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x29b4dd06a306b90d8c1657bc0a39c2f4a53712b1'
  is: 1000000000000000000000000
  says: the owner holds the whole supply
  for:
  - evidence-2
  - what
- id: approvepaused
  call: '0xc3759911c8e7cd877ce6461ab91c1a7b589b2b8f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x29b4dd06a306b90d8c1657bc0a39c2f4a53712b1'
  reverts_with: 'Pausable: paused'
  says: a direct approve reverts while the token is paused
  for:
  - what
- id: permitpaused
  call: '0xc3759911c8e7cd877ce6461ab91c1a7b589b2b8f'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b9f22f8171ce40a7fd700bb291437fa39310e0ff39c3e6cde5ada0565e43c9d6651c55116387f563f73f5bd37aa23aca35a132477cd5ece094df5dd2c8b96e795'
  reverts_with: 'Pausable: paused'
  says: a permit correctly signed by a test key passes the signature check and reverts on the pause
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
- who: r-c3759911b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USDI proxy (implementation 0x26e78e4a): permit accepts only the holder''s ECDSA signature, approve
    stays open: PQ-19 INFORMATIONAL notice. Paused at the block, the owner (no code, holds the 1,000,000 supply)
    can unpause, so dormant. Refuter agreed. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the ECDSA signer == owner (StableCoin.sol:820-821) beside approve (289-293); paused=true and owner's unpause call succeeding settle the dormant state the card states"
  claims: "f901bce5d9633b054efcc3b8bb3f8355abbc9e320b273b91864f1478d8b29a5a"
related: []
---

## What happens

This USDI token lets a holder approve a spender by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses permit; approve keeps working. The token is paused, which blocks both, and its owner, which holds the whole supply, can unpause it.

## Evidence

- [permit](https://etherscan.io/address/0x26e78e4a4bdc46ea400713f2acea94894deaa3c0#code) approves only when the recovered ECDSA signer equals the owner, with no ERC-1271 path.
- [The token](https://etherscan.io/address/0xc3759911c8e7cd877ce6461ab91c1a7b589b2b8f#readProxyContract) is paused, and its owner holds the whole supply and can unpause it.

## Reviewer notes

### Mechanism

The address is a transparent proxy whose EIP-1967 slot names the StableCoin implementation 0x26e78e4a. permit (lines 808-822) checks the deadline, uses the owner's nonce, recovers the signer with ECDSA (line 820, which calls ecrecover at line 714) and requires it to equal owner (line 821), then calls _approve. approve (lines 289-293) sets the same allowance for the caller with no signature. The overridden _approve (line 881) is whenNotPaused and refuses blacklisted parties, so both paths stop while the token is paused. unpause (lines 875-877) is onlyOwner; the owner is an account with no code and nonce 3, and a call of unpause from it succeeds at the block. A permit signed by a test key passes the signature check and reverts only with the pause reason.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit compares the ECDSA signer with owner and asks nothing else (lines 820-821).
- Ruled out: the address being unused implementation code: it is the proxy, holds the token's state (supply 1,000,000 USDI, owner 0x29b4dd06), and the only runner of the implementation in the study's copy tables.
- Ruled out: a path closed for good: the pause is lifted by the owner, an account with no code whose unpause call succeeds at the block.
- Ruled out: a break with nobody migrating: permit forwards all gas to the recovery, so the higher price fails no fixed gas amount here.
- Ruled out: a signature others rely on later: permit uses the signature in the same call, so this is not a recheck.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
