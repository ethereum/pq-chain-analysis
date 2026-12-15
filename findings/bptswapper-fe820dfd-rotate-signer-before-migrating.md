---
id: bptswapper-fe820dfd-rotate-signer-before-migrating
format: 2
title: 'BPTSwapper: replace the oracle signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the oracle key's account takes real code, and that key can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe820dfdb88ce7085633055d912aa9ecea5be8a6'
  name: BPTSwapper
  project: mimic
  code: verified
  code_url: https://etherscan.io/address/0xfe820dfdb88ce7085633055d912aa9ecea5be8a6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the oracle signer with setOracleSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: project
  source: '0xfe820dfdb88ce7085633055d912aa9ecea5be8a6'
  file: contracts/actions/swap/BPTSwapper.sol
  line: 21
  has: import '@mimic-fi/v2-smart-vaults-base/contracts/actions/BaseAction.sol';
  says: the contract is built on Mimic's smart vault actions
  for:
  - project
  - what
- id: threshold
  source: '0xfe820dfdb88ce7085633055d912aa9ecea5be8a6'
  file: contracts/actions/swap/BPTSwapper.sol
  line: 78
  has: _validateThreshold(pool, amount);
  says: call checks the pool token amount against a price threshold
  for:
  - what
- id: threshold-price
  source: '0xfe820dfdb88ce7085633055d912aa9ecea5be8a6'
  file: '@mimic-fi/v2-smart-vaults-base/contracts/actions/TokenThresholdAction.sol'
  line: 51
  has: uint256 price = _getPrice(_wrappedIfNative(token), thresholdToken);
  says: the threshold prices the token through _getPrice
  for:
  - what
- id: threshold-token
  call: '0xfe820dfdb88ce7085633055d912aa9ecea5be8a6'
  fn: thresholdToken()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the threshold is in USDC
  for:
  - what
- id: recover
  source: '0xfe820dfdb88ce7085633055d912aa9ecea5be8a6'
  file: '@mimic-fi/v2-smart-vaults-base/contracts/actions/OracledAction.sol'
  line: 117
  has: signer = ecrecover(message, v, r, s);
  says: the feed signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xfe820dfdb88ce7085633055d912aa9ecea5be8a6'
  file: '@mimic-fi/v2-smart-vaults-base/contracts/actions/OracledAction.sol'
  line: 93
  has: if (signer != address(0) && isOracleSigner(signer)) {
  says: feeds are used only if the recovered signer is in the stored set
  for:
  - evidence-1
  - justification
  - what
- id: fallback
  source: '0xfe820dfdb88ce7085633055d912aa9ecea5be8a6'
  file: '@mimic-fi/v2-smart-vaults-base/contracts/actions/OracledAction.sol'
  line: 103
  has: return smartVault.getPrice(base, quote);
  says: otherwise the vault's oracle gives the price
  for:
  - evidence-1
  - what
- id: setter
  source: '0xfe820dfdb88ce7085633055d912aa9ecea5be8a6'
  file: '@mimic-fi/v2-smart-vaults-base/contracts/actions/OracledAction.sol'
  line: 56
  has: function setOracleSigner(address signer, bool allowed) external auth returns (bool success) {
  says: an authorized account adds or removes oracle signers
  for:
  - action
  - evidence-2
  - justification
- id: signers
  call: '0xfe820dfdb88ce7085633055d912aa9ecea5be8a6'
  fn: isOracleSigner(address)(bool)
  args:
  - '0xb3afb6db38a8e72905165c1fbb96772e63560790'
  is: true
  says: 0xb3af...0790 is an oracle signer at the block
  for:
  - action
  - evidence-2
- id: signer-code
  code: '0xb3afb6db38a8e72905165c1fbb96772e63560790'
  is: empty
  says: the oracle signer's account has no code
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0xfe820dfdb88ce7085633055d912aa9ecea5be8a6'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xfe820dfdb88ce7085633055d912aa9ecea5be8a6'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - what
- id: vault
  call: '0xfe820dfdb88ce7085633055d912aa9ecea5be8a6'
  fn: smartVault()(address)
  is: '0x94dd9c6152a2a0bbcb52d3297b723a6f01d5f9f7'
  says: the smart vault this action serves
  for:
  - evidence-3
  - what
- id: no-feed
  call: '0x94dd9c6152a2a0bbcb52d3297b723a6f01d5f9f7'
  fn: getPrice(address,address)(uint256)
  args:
  - '0x5c6ee304399dbdb9c8ef030ab642b10820db8f56'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  reverts_with: MISSING_PRICE_FEED
  says: the vault's oracle has no price for this Balancer pool token in USDC
  for:
  - what
- id: reach
  source: '0xfe820dfdb88ce7085633055d912aa9ecea5be8a6'
  file: contracts/actions/swap/BPTSwapper.sol
  line: 80
  has: smartVault.call(pool,
  says: the action acts through the vault's call function
  for:
  - what
- id: shut
  call: '0x94dd9c6152a2a0bbcb52d3297b723a6f01d5f9f7'
  fn: isAuthorized(address,bytes4)(bool)
  args:
  - '0xfe820dfdb88ce7085633055d912aa9ecea5be8a6'
  - '0xcc58002c'
  is: false
  says: the vault does not let this action use call at the block
  for:
  - evidence-3
  - what
- id: authorize
  source: '0xfe820dfdb88ce7085633055d912aa9ecea5be8a6'
  file: '@mimic-fi/v2-helpers/contracts/auth/Authorizer.sol'
  line: 54
  has: function authorize(address who, bytes4 what) external override auth {
  says: an authorized account grants permissions with authorize
  for:
  - evidence-3
- id: pm-vault
  call: '0x94dd9c6152a2a0bbcb52d3297b723a6f01d5f9f7'
  fn: isAuthorized(address,bytes4)(bool)
  args:
  - '0x17b198f1ba26daa9d1fba35a51b807e091769af9'
  - '0x933f0f3c'
  is: true
  says: the permissions manager may call authorize on the vault
  for:
  - evidence-3
- id: pm-action
  call: '0xfe820dfdb88ce7085633055d912aa9ecea5be8a6'
  fn: isAuthorized(address,bytes4)(bool)
  args:
  - '0x17b198f1ba26daa9d1fba35a51b807e091769af9'
  - '0x933f0f3c'
  is: true
  says: the permissions manager may call authorize on this action
  for:
  - action
- id: safe-exec
  call: '0x17b198f1ba26daa9d1fba35a51b807e091769af9'
  fn: isAuthorized(address,bytes4)(bool)
  args:
  - '0xc38c5f97b34e175ffd35407fc91a937300e33860'
  - '0xa207b336'
  is: true
  says: the Safe 0xc38c...3860 may call execute on the permissions manager
  for:
  - action
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-fe820dfd, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BPTSwapper (Mimic): prices come from feeds signed by one stored oracle key, no ERC-1271 path;
    without a valid signature it falls back to the vault''s oracle, which lacks a feed for at least one pool token.
    PQ-17 migration notice, re-rated LOW to INFORMATIONAL: setOracleSigner can replace the key. Dormant: the vault
    does not let it call; its permissions manager can grant that again. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OracledAction.sol:93/117 trusts the ecrecover'd signer only if it is in the set; getOracleSigners is [0xb3af..0790], which has no code; setOracleSigner (line 56) can replace it"
  claims: "615145f35506ca503902f1f0b47fe8d0f56a4c53cf9c2b9502cf5f4071a54475"
related: []
---

## What happens

This Mimic action swaps Balancer pool tokens for a smart vault, pricing them with feeds signed by a stored oracle key. If that key's account takes real code, its feeds stop counting and the vault's own oracle, which lacks some prices, is used. At the block the vault does not let it act.

## Evidence

- The [verified source](https://etherscan.io/address/0xfe820dfdb88ce7085633055d912aa9ecea5be8a6#code) recovers the feed signature with ecrecover and uses the feeds only if the signer is in its stored set.
- The [oracle signer](https://etherscan.io/address/0xb3afb6db38a8e72905165c1fbb96772e63560790) is an account without code; setOracleSigner, open to authorized accounts, replaces it.
- The [smart vault](https://etherscan.io/address/0x94dd9c6152a2a0bbcb52d3297b723a6f01d5f9f7) does not authorize this action for its call function; its permissions manager can grant that again.

## Reviewer notes

### Mechanism

call(pool, amount) (BPTSwapper.sol line 74, auth) runs _validateThreshold (line 78), which prices the pool token in thresholdToken (USDC) through _getPrice (TokenThresholdAction line 51). OracledAction._getPrice reads feeds and a (v, r, s) signature appended to the calldata, recovers the signer with ecrecover (line 117) and uses a feed only if the signer is in the stored oracle set (line 93); otherwise it asks smartVault.getPrice (line 103). The relayer refund also prices WETH in the paying token through _getPrice. The stored set holds one account without code, 0xb3af...0790, which is also a relayer here. setOracleSigner (line 56, auth) adds or removes signers. The permissions manager 0x17b1...9af9 may call authorize on this action and on the vault; the Safe 0xc38c...3860 (threshold 1) may call execute on the manager. The action swaps through smartVault.call (line 80), which the vault does not authorize it for at the block, so the action is dormant until someone grants it again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the runtime code.
- Ruled out: a failure with nobody migrating: ecrecover is the Solidity builtin with all gas forwarded, and a failed recovery falls back to the vault's oracle instead of reverting.
- Ruled out: a signature another party relies on later: the feed signature is checked in the same call that uses it.
- Ruled out: the vault's oracle covering every pair: it has a WETH/USDC price but reverts MISSING_PRICE_FEED for the 80BAL-20WETH pool token against USDC, so which pool swaps still work after a signer migrates depends on the vault's feeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
