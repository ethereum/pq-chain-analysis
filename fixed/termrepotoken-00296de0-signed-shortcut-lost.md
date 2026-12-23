---
id: termrepotoken-00296de0-signed-shortcut-lost
format: 2
title: TermRepoToken holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x00296de0ccb74339f7d0107eb83796fdcaaf7b06"
  name: TermRepoToken
  project: term-finance
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f#code
  proxy_of: "0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f"
  copies: 15
  family: "0xb3363c589269afa9591a67926bbcbbbfa3945b472daf4345d40c9a777e6d1210"
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: "0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
  - evidence-1
  - what
- id: permit-src
  source: "0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f"
  file: "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol"
  lines:
  - 66
  - 69
  has: "address signer = ECDSA.recover(hash, v, r, s);"
  says: permit recovers the signer with ECDSA alone and requires it to equal the named owner
  for:
  - notes
  - evidence-1
  - justification
  - what
- id: approve-src
  source: "0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f"
  file: "@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol"
  lines:
  - 149
  - 153
  has: "function approve(address spender, uint256 value) public virtual returns (bool) {"
  says: approve sets the caller's own allowance directly, with no signature
  for:
  - notes
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: "0x00296de0ccb74339f7d0107eb83796fdcaaf7b06"
  fn: name()(string)
  is: TermRepoToken
  says: the token names itself TermRepoToken
  for:
  - notes
  - what
  - name
- id: nonces
  call: "0x00296de0ccb74339f7d0107eb83796fdcaaf7b06"
  fn: nonces(address)(uint256)
  args:
  - "0x0000000000000000000000000000000000000001"
  is: "0"
  says: the account answers EIP-2612 nonces, so permit is live on this address
  for:
  - notes
  - what
- id: team
  source: "0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f"
  file: "contracts/TermRepoToken.sol"
  line: 21
  has: '@author TermLabs'
  says: 'the implementation''s verified source names TermLabs as author'
  for: [notes]
- id: team-line
  source: "0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f"
  file: contracts/TermRepoToken.sol
  line: 21
  has: "/// @author TermLabs"
  says: the verified source names TermLabs as its author
  for: [project]
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the named owner by ECDSA only (ERC20PermitUpgradeable 66-68), no 1271 selector; approve sets the caller's own allowance; checks ok."
  claims: "b26538a122e3da34594bea166e9f82b88d482c55744c651c689dcd3dd7aa62f7"
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok, and the new team check reads the verified source line that names the team."
  claims: "604e6ffed2b3cc6d8b8084f1fda2826906ba343aa0e60a69baf207acee62eb54"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the holder's signature; the verified source names TermLabs as author, which backs the project"
  claims: "6147693661d6af5562b929a807236837714d5c73c0efcedfc963b2bc91688085"
related: []
---

## What happens

This Term Finance repo token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve stays open to anyone.

## Evidence

- [permit](https://etherscan.io/address/0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f#code) recovers the signer with ECDSA and requires it to equal the named owner; the code never asks the owner's account.
- [approve](https://etherscan.io/address/0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy runs OpenZeppelin's ERC20PermitUpgradeable (ERC20PermitUpgradeable.sol): permit (49-72) builds an EIP-712 digest and recovers the signer with ECDSA.recover (66); it reverts unless the recovered signer equals the named owner (67-68) before calling _approve. ERC20Upgradeable's approve (149-153) sets msg.sender's own allowance directly. OpenZeppelin's ECDSA library has no ERC-1271 call, and no isValidSignature selector (0x1626ba7e) is present in the implementation. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit stops for such a holder; a delegated account still recovers, and approve is unaffected either way.

### Checks

- Team: line 21 of contracts/TermRepoToken.sol in the implementation's verified source reads "@author TermLabs"; Term Labs builds Term Finance.
- Header facts: this address alone, at block 26,590,000; 15 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: no such selector exists in the implementation, and ECDSA.recover makes no external call.
- Ruled out: an unused or uninitialized proxy: name() and nonces() both answer, so permit is reachable on this address; its current total supply is zero (a term loan already settled), which does not change whether permit works for whoever holds or later holds the token.
- Ruled out: a stored-key reading (PQ-17): permit recovers the message's own named owner argument, not a fixed operator key; any holder can use it for itself, and the direct call (approve) stays open, so this is a lost shortcut, not a notice about replacing a stored signer.

### History

- 2026-12-09: scaffolded and judged from the verified source and on-chain calls.
- 2026-12-09: team term-finance confirmed from the implementation's verified source. Checked by fradamt-agent:01a25c0f-b79c (task #750).
