---
id: contract-829dae33-rotate-signer-before-migrating
format: 2
title: Price-signed swaps stop if this contract's price signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the admin Safe can set another signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x829dae331f263d3d64a31e9f97e34bc4f1dd5445"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x829dae331f263d3d64a31e9f97e34bc4f1dd5445#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have the admin Safe set a fresh price signer before the current signer key's account takes real code.
evidence_level: onchain
checks:
- id: recover
  bytecode: "0x829dae331f263d3d64a31e9f97e34bc4f1dd5445"
  has: "60015afa"
  says: the code calls the ecrecover precompile
  for: [what, evidence-1]
- id: signed-tx
  tx: "0xdc3f234cd0db5c1ab26d600d24dd9db9f90148564a7587cac0055ee284539d0b"
  to: "0x4cffd7bc4bbe8f8ef645bd612d749c6eebb72782"
  ok: true
  says: a real call of 0x14be5146 succeeded; in its trace the precompile returned the signer
  for: [what, evidence-1]
- id: signer
  call: "0x829dae331f263d3d64a31e9f97e34bc4f1dd5445"
  fn: "priceSigner()(address)"
  is: "0xff7e615701a578f48daf956b8c0ccf08a9fc2c48"
  says: the signer is 0xff7e...2c48
  for: [evidence-2]
- id: signer-code
  code: "0xff7e615701a578f48daf956b8c0ccf08a9fc2c48"
  is: "empty"
  says: the signer is a plain key
  for: [justification]
- id: setter-other
  call: "0x829dae331f263d3d64a31e9f97e34bc4f1dd5445"
  data: "0x63323ddd000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xe2517d3f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  says: setPriceSigner is refused to an outside caller
  for: [evidence-2]
- id: setter-owner
  call: "0x829dae331f263d3d64a31e9f97e34bc4f1dd5445"
  data: "0x63323ddd000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xe6568007db6e9188798ae0b65e5532f14a1abcbb"
  is: "0x"
  says: and accepted from the admin Safe 0xe656...bcbb
  for: [justification, action, evidence-2]
- id: no-1271
  bytecode: "0x829dae331f263d3d64a31e9f97e34bc4f1dd5445"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: signed-other-key
  call: "0x829dae331f263d3d64a31e9f97e34bc4f1dd5445"
  data: "0x14be5146000000000000000000000000a28fd28deeca9fdbcc88ae840427a7763a812b3400000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000121020000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a28fd28deeca9fdbcc88ae840427a7763a812b3400000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000006b18cd6b00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4cffd7bc4bbe8f8ef645bd612d749c6eebb72782"
  reverts_with: "0x7ba5ffb500000000000000000000000098b959315facb4fb761c5232d2deb70a7f37670f000000000000000000000000ff7e615701a578f48daf956b8c0ccf08a9fc2c48"
  says: a fresh price signed by another key is refused, the error naming the recovered key and the price signer it expected
  for: [what, evidence-1]
- id: caller-role
  call: "0x829dae331f263d3d64a31e9f97e34bc4f1dd5445"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x710dfe6512a9a822be86269f7b26cc9bc6bfdfc7c3ef3d6c4f78e042e17c40dc", "0x4cffd7bc4bbe8f8ef645bd612d749c6eebb72782"]
  is: true
  says: the contract 0x4cff...2782 holds the role 0x14be5146 requires
  for: [what, evidence-1, notes]
- id: caller-count
  call: "0x829dae331f263d3d64a31e9f97e34bc4f1dd5445"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0x710dfe6512a9a822be86269f7b26cc9bc6bfdfc7c3ef3d6c4f78e042e17c40dc"]
  is: 1
  says: and is its only holder
  for: [what, notes]
- id: caller-other
  call: "0x829dae331f263d3d64a31e9f97e34bc4f1dd5445"
  data: "0x14be5146000000000000000000000000a28fd28deeca9fdbcc88ae840427a7763a812b3400000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000020100000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xe2517d3f000000000000000000000000000000000000000000000000000000000000dead710dfe6512a9a822be86269f7b26cc9bc6bfdfc7c3ef3d6c4f78e042e17c40dc"
  says: any other caller of 0x14be5146 is refused for lacking that role
  for: [notes]
- id: no-feed
  call: "0x829dae331f263d3d64a31e9f97e34bc4f1dd5445"
  fn: "pythFeedIds(address)(uint32)"
  args: ["0xa28fd28deeca9fdbcc88ae840427a7763a812b34"]
  is: 0
  says: the token of the cited swap has no Pyth feed set
  for: [what, notes]
- id: pyth-closed
  call: "0x829dae331f263d3d64a31e9f97e34bc4f1dd5445"
  data: "0x14be5146000000000000000000000000a28fd28deeca9fdbcc88ae840427a7763a812b3400000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000020100000000000000000000000000000000000000000000000000000000000000"
  from: "0x4cffd7bc4bbe8f8ef645bd612d749c6eebb72782"
  reverts_with: "0x856e68e50000000000000000000000000000000000000000000000000000000000000000"
  says: so a Pyth price proof for that token is refused (feed 0)
  for: [what, notes]
- id: feed-setter-other
  call: "0x829dae331f263d3d64a31e9f97e34bc4f1dd5445"
  data: "0xfc7afd35000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xe2517d3f000000000000000000000000000000000000000000000000000000000000deadf45c97b23e2beeefda80e1ce5cb3e234aa7b6888ad5cbabb75bfd654dd8e102d"
  says: the function that writes the feed ids needs the configurer role
  for: [notes]
- id: checked-event
  logs: "0x829dae331f263d3d64a31e9f97e34bc4f1dd5445"
  topic: "0x9c354b34a15396e617c06d5bcd9ffabee81fd21d1d9af15c1fdd37fdd10ff2da"
  from: 26505645
  to: 26505645
  count: 1
  has: "a28fd28deeca9fdbcc88ae840427a7763a812b34"
  says: in the cited swap's block this contract logged one signed-price check for that token
  for: [evidence-1, notes]
- id: swap-paid
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000053252d2a771ae927d9db183b9845f973266bb31d"]
  from: 26505645
  to: 26505645
  count: 1
  says: in that block the buyer paid USDC once
  for: [evidence-1, notes]
- id: swap-minted
  logs: "0xa28fd28deeca9fdbcc88ae840427a7763a812b34"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000004cffd7bc4bbe8f8ef645bd612d749c6eebb72782"]
  from: 26505645
  to: 26505645
  count: 1
  says: and the token was minted to the caller contract, which passed it on
  for: [evidence-1, notes]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25d0c-d6be, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed-price path settled: wrong-key price reverts 0x7ba5ffb5 naming priceSigner 0xff7e (no code), sole caller 0x4cffd7bc, token has no Pyth feed, setPriceSigner only by admin Safe"
  claims: "487d7206fe2395ec469a1aaeabcb37f902b2fedd4e88a0ef4360a0fc1629f857"
related: []
---

## What happens

This unverified price checker confirms the price of each swap its one caller contract runs. For a token with no Pyth
feed it accepts only a price signed by its price signer key, recovered with ECDSA. If that key's account takes real
code, those swaps stop until the admin Safe sets another signer.

## Evidence

- [A real swap](https://etherscan.io/tx/0xdc3f234cd0db5c1ab26d600d24dd9db9f90148564a7587cac0055ee284539d0b) took the
  buyer's USDC and minted the token after this contract checked its signed price; another key's price is refused.
- [The contract](https://etherscan.io/address/0x829dae331f263d3d64a31e9f97e34bc4f1dd5445#readContract) names its signer, a plain key, which the admin Safe alone can replace.

## Reviewer notes

### Mechanism

The code is unverified. 0x14be5146 (token, price, proof) moves nothing itself: only the holder of one role, the
contract 0x4cffd7bc, may call it, to check the price of a swap it runs. The proof's first byte picks the source: 1, a
Pyth Lazer update for the token's feed; 2, a price and timestamp signed (EIP-712) by the stored price signer, recovered
with the ecrecover precompile and refused (0x7ba5ffb5) for any other key. In the cited swap the buyer paid USDC, this contract logged its signed-price check, and the token was
minted to 0x4cffd7bc and passed on. setPriceSigner needs the default admin role, held by a 3-of-n Safe. Under EIP-8151
a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 261 of the post-snapshot rows (#465, task #534), family `0x050010ef`.
- The price signer has nonce 0; the configurer role holds a plain key, the default admin a Safe.
- The traded token has no Pyth feed, so its Pyth path is refused today; the configurer could set one (fc7afd35). That
  is another operator fix, not a path users have: the card stays a migration notice.
- Not checked: which other tokens 0x4cffd7bc trades, and what that contract's own signed order (0x801e6da3) checks.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #534).
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): 0x14be5146 moves nothing; it is the price check of 0x4cffd7bc's swaps.
