---
id: contract-94ee8c90-7702-own-key-only
format: 2
title: Trading account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x94ee8c90e44d5422c6cd69e43fd866a2fdb54c66"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x94ee8c90e44d5422c6cd69e43fd866a2fdb54c66#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 26
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: "0x94ee8c90e44d5422c6cd69e43fd866a2fdb54c66"
  is: delegation
  target: "0xaa2fc5edb963afb1fa6fdc7327f2e550e0728e1a"
  says: the account's code is an EIP-7702 delegation to 0xaa2f...8e1a
  for:
  - what
  - whose
  - justification
  - evidence-2
- id: impl
  code: "0xaa2fc5edb963afb1fa6fdc7327f2e550e0728e1a"
  is: contract
  bytes: 8477
  says: the delegate is an 8,477-byte contract
  for:
  - what
- id: nonce
  nonce: "0x94ee8c90e44d5422c6cd69e43fd866a2fdb54c66"
  is: 26
  says: "the account has sent 26 transactions: an EOA in use"
  for:
  - whose
  - evidence-2
- id: bal
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0x94ee8c90e44d5422c6cd69e43fd866a2fdb54c66"
  is: "18129383717609906"
  says: the account holds 0.018 ETH
  for:
  - evidence-2
- id: sel1271
  selector: "0xaa2fc5edb963afb1fa6fdc7327f2e550e0728e1a"
  fn: isValidSignature(bytes32,bytes)
  says: the delegate answers ERC-1271 signature checks
  for:
  - what
  - evidence-1
- id: prec
  bytecode: "0xaa2fc5edb963afb1fa6fdc7327f2e550e0728e1a"
  has: 60019060a0016020604051602081039080840390855afa
  says: the signer is recovered by a staticcall to the 0x01 precompile with all gas
  for:
  - evidence-1
  - notes
- id: own
  bytecode: "0xaa2fc5edb963afb1fa6fdc7327f2e550e0728e1a"
  has: 6001600160a01b03811630146103ce576001600160e01b03196103f0565b7f1626ba7e
  says: isValidSignature returns the magic value only when the recovered address equals the account's own address
  for:
  - what
  - evidence-1
  - justification
  - action
- id: self
  bytecode: "0xaa2fc5edb963afb1fa6fdc7327f2e550e0728e1a"
  has: 33301461041e57
  says: its entry points check that the caller is the account itself
  for:
  - what
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a257b2-5f1e (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a26178-5252-76dd-9d41-c404533f382c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature returns the magic value only when the recovered signer is ADDRESS (check own); the account delegates to it and holds 0.018 ETH"
  claims: "f4bdd3761ece51d5be3c447d8223070b2e860182a4e4ee4b695b7176c30b8c8b"
related: []
---

## What happens

It runs unverified trading logic through an EIP-7702 delegation, which keeps working. Its ERC-1271 answer accepts only a signature by the account's own key; its other entries need its own calls. As real code its key would recover nothing and it could not send, so what it holds locks.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0xaa2fc5edb963afb1fa6fdc7327f2e550e0728e1a#code) answers isValidSignature only when the recovered signer equals the account's own address; it keeps no other key.
- The [account](https://etherscan.io/address/0x94ee8c90e44d5422c6cd69e43fd866a2fdb54c66) delegates to this logic, has sent 26 transactions and holds 0.018 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 26) whose code is the EIP-7702 indicator to unverified logic 0xaa2f...8e1a (8,477 bytes). isValidSignature (0x1626ba7e) takes a 65-byte signature with v 27 or 28 and low s, recovers it through the 0x01 precompile with all gas (pc 0x37e), and returns the magic value only when the result equals ADDRESS (pc 0x3b1). The other entries are self-call functions that check CALLER == ADDRESS (pc 0x3ff, revert 0x29c3b7ee) and callbacks for Morpho Blue (onMorphoFlashLoan, onMorphoSupplyCollateral, onMorphoLiquidate), Uniswap v4 (unlockCallback) and pools it called (uniswapV3SwapCallback, swapCallback, sender kept in transient storage). There is no stored key, owner or module. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending, so its holdings lock.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0xaa2fc5edb963afb1fa6fdc7327f2e550e0728e1a)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x94ee8c90e44d5422c6cd69e43fd866a2fdb54c66: not verified
- Sourcify/Blockscout for 0xaa2fc5edb963afb1fa6fdc7327f2e550e0728e1a: not verified
- value at block 26,590,000: 0.02 ETH + 0 priced tokens = $26
- Ruled out: another key or owner: the only comparison after the recovery is with ADDRESS, and the code compares no other address with a recovered signer.
- Ruled out: breaks-by-itself: the recovery forwards all gas.
- Accounts: XATU code diffs from block 26,438,999 to 26,590,000 show this one account delegating to 0xaa2f...8e1a at the block (the delegate is a post-snapshot row of #465).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the bytecode (task #533, rows 101-200 of the post-snapshot rows of #527).
