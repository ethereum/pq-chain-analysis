---
id: ethbnbbridge-e9af960a-signer-key
format: 2
title: EthBnbBridge pays token withdrawals on its signer key's ECDSA signature
status: confirmed
severity: MEDIUM
justification: Forging the signer key drains the pooled deposits; the fix is a new bridge the signer sweeps the pool to.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xe9af960a0a52653489916a27b2d593542d34a2f6"
  name: "EthBnbBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe9af960a0a52653489916a27b2d593542d34a2f6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Sweep the pool to a new bridge that checks post-quantum signatures, and move users.
evidence_level: source
checks:
- id: recover
  source: '0xe9af960a0a52653489916a27b2d593542d34a2f6'
  file: EthBridge.sol
  line: 147
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: _validateSignedData recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: match
  source: '0xe9af960a0a52653489916a27b2d593542d34a2f6'
  file: EthBridge.sol
  line: 149
  has: require(recoveredAddress != address(0) && recoveredAddress == signer, "Invlid Signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - what
  - evidence-1
- id: setter
  source: '0xe9af960a0a52653489916a27b2d593542d34a2f6'
  file: EthBridge.sol
  line: 106
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - justification
  - notes
- id: signer
  call: '0xe9af960a0a52653489916a27b2d593542d34a2f6'
  fn: signer()(address)
  is: '0xc2f46c0ab36bf0169a14f70d48272ca9e6b0f8a3'
  says: The signer it keeps in storage is 0xc2f46c0ab36bf0169a14f70d48272ca9e6b0f8a3 at the block
  for:
  - what
  - notes
- id: signer-code
  code: '0xc2f46c0ab36bf0169a14f70d48272ca9e6b0f8a3'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - notes
- id: token
  call: '0xe9af960a0a52653489916a27b2d593542d34a2f6'
  fn: phnxAddress()(address)
  is: '0x38a2fdc11f526ddd5a607c1f251c065f40fbf2f7'
  says: The one token it pays is 0x38a2fdc11f526ddd5a607c1f251c065f40fbf2f7 at the block
  for:
  - what
- id: dep
  source: '0xe9af960a0a52653489916a27b2d593542d34a2f6'
  file: EthBridge.sol
  line: 114
  has: IERC20(phnxAddress).transferFrom(sender, address(this), amount);
  says: deposit pulls the user's own tokens into the bridge
  for:
  - whose
  - what
  - evidence-3
- id: pay
  source: '0xe9af960a0a52653489916a27b2d593542d34a2f6'
  file: EthBridge.sol
  line: 132
  has: IERC20(phnxAddress).transfer(sender, amount);
  says: a signed withdrawal pays the named sender from the pool
  for:
  - what
  - evidence-2
- id: pool
  call: '0x38a2fdc11f526ddd5a607c1f251c065f40fbf2f7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe9af960a0a52653489916a27b2d593542d34a2f6'
  is: 921748597143648367144343
  says: The pool holds about 921,749 of the token at the block
  for:
  - what
  - notes
- id: sweep
  source: '0xe9af960a0a52653489916a27b2d593542d34a2f6'
  file: EthBridge.sol
  lines:
  - 152
  - 154
  has: require(msg.sender == signer);
  says: withdrawTokens lets the signer move the whole pool to themselves
  for:
  - action
  - notes
sources:
- who: "skylenet:T-01a26228-ff04-7076-97d4-f9ce8db585de"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card matches source and state at block 26,600,000: operator-key ECDSA path, holdings by balanceOf, exits read in source; MEDIUM by step 3"
  claims: "9958137aea09bdd6197c072618e8b008e0d2017c74785c366b42d276db83d3c9"
related: []
---

## What happens

The bridge holds about 921,749 of its one token, pulled in by deposits, and pays withdrawals on its signer key's ECDSA signature. Forging the signer key drains the pool.

## Evidence

- [withdrawToken](https://etherscan.io/address/0xe9af960a0a52653489916a27b2d593542d34a2f6#code) recovers the signature with ECDSA and requires the stored signer.
- A signed withdrawal then [transfers](https://etherscan.io/address/0xe9af960a0a52653489916a27b2d593542d34a2f6#code) the pool's tokens to the sender.
- [depositToken](https://etherscan.io/address/0xe9af960a0a52653489916a27b2d593542d34a2f6#code) pulls the user's own tokens in.

## Reviewer notes

### Mechanism

depositToken (EthBridge.sol 111-115) pulls the token the constructor sets (102, 0x38a2fdc1 at the block) from the user (114). withdrawToken (118-133) requires the caller to be the named sender (126), a fresh signature (129), and _validateSignedData (140-149) to recover it with ecrecover (147) and equal the stored signer (0xc2f46c0a, a plain account) (149), then pays (132) with no cap. changeSigner (106-108) requires the current signer; it installs another ECDSA key. withdrawTokens (152-154) lets the signer sweep the whole pool to themselves — the way to fund a new deployment. At block 26,600,000 the pool holds about 921,749 of the token, and the bridge has seen no calls in 90 days. The code is immutable: no proxy, no upgrade selector. Rated MEDIUM (exposure rubric, step 3): a new deployment, the signer key's holder sweeping the pool.

### Checks

- eth_getCode at block 26,600,000: 5,104 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,600,000: no answer
- Sourcify/Blockscout for 0xe9af960a0a52653489916a27b2d593542d34a2f6: verified, name EthBnbBridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- The pool holds about 921,749 of its token at block 26,600,000; the token is unpriced, so value.usd stays 0. XATU transfer logs show no other token sent to it.
- changeSigner installs another ECDSA key; it does not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: confirmed by parithosh:01a257b2-46d3; holdings and the signer's withdrawTokens sweep re-checked, correct as filed.
