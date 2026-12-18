---
id: handleregistry-cdcf986d-rotate-signer-before-migrating
format: 2
title: HandleRegistry's attestor must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when the attestor's account takes real code; the owner can name a new attestor with setAttestor.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcdcf986d970425d8aa686119a27fe22e016594c7'
  name: HandleRegistry
  code: verified
  code_url: https://etherscan.io/address/0xcdcf986d970425d8aa686119a27fe22e016594c7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf0415a2f4194cea1efb037f9a0a0cfc6defcc381'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Name a new attestor with setAttestor before the attestor key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xcdcf986d970425d8aa686119a27fe22e016594c7'
  file: src/HandleRegistry.sol
  lines:
  - 144
  - 153
  has: return ecrecover(digest, v, r, s);
  says: _recover returns ecrecover's result for a 65-byte signature, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: link-check
  source: '0xcdcf986d970425d8aa686119a27fe22e016594c7'
  file: src/HandleRegistry.sol
  line: 119
  has: if (_recover(digest, sig) != attestor) revert BadSignature();
  says: link reverts unless the recovered address is the stored attestor
  for:
  - evidence-1
  - justification
  - what
- id: link-writes
  source: '0xcdcf986d970425d8aa686119a27fe22e016594c7'
  file: src/HandleRegistry.sol
  lines:
  - 104
  - 125
  has: walletFor[h] = wallet;
  says: link, callable by anyone, writes the handle's wallet after the attestor check
  for:
  - what
- id: unlink-check
  source: '0xcdcf986d970425d8aa686119a27fe22e016594c7'
  file: src/HandleRegistry.sol
  line: 137
  has: if (_recover(digest, sig) != attestor) revert BadSignature();
  says: unlink reverts unless the recovered address is the stored attestor
  for:
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0xcdcf986d970425d8aa686119a27fe22e016594c7'
  file: src/HandleRegistry.sol
  line: 52
  has: if (next == address(0)) revert ZeroWallet();
  says: setAttestor refuses the zero address, so a zero recovery never matches
  for:
  - what
- id: setattestor
  source: '0xcdcf986d970425d8aa686119a27fe22e016594c7'
  file: src/HandleRegistry.sol
  lines:
  - 51
  - 55
  has: attestor = next;
  says: setAttestor, owner only, replaces the stored attestor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyowner
  source: '0xcdcf986d970425d8aa686119a27fe22e016594c7'
  file: src/HandleRegistry.sol
  line: 49
  has: modifier onlyOwner() { require(msg.sender == owner, "not owner"); _; }
  says: owner-only functions check msg.sender, not a signature
  for:
  - action
  - evidence-1
  - justification
- id: attestor
  call: '0xcdcf986d970425d8aa686119a27fe22e016594c7'
  fn: attestor()(address)
  args: []
  is: '0xF0415a2f4194CEA1EfB037F9A0a0cFC6dEfCc381'
  says: the stored attestor is 0xf0415a2f
  for:
  - action
  - evidence-2
- id: owner
  call: '0xcdcf986d970425d8aa686119a27fe22e016594c7'
  fn: owner()(address)
  args: []
  is: '0xF0415a2f4194CEA1EfB037F9A0a0cFC6dEfCc381'
  says: the owner is the same account as the attestor
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0xf0415a2f4194cea1efb037f9a0a0cfc6defcc381'
  is: empty
  says: the attestor and owner account has no code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xf0415a2f4194cea1efb037f9a0a0cfc6defcc381'
  is: 16
  says: the attestor and owner account has sent 16 transactions
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcdcf986d970425d8aa686119a27fe22e016594c7'
  is: '0'
  says: the registry holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-cdcf986d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HandleRegistry 0xcdcf986d (verified, not a proxy). link and unlink accept a 65-byte signature,
    call ecrecover with all remaining gas, and revert with BadSignature unless the result equals the stored attestor
    (lines 119, 137). There is no ERC-1271 branch. The attestor can never be zero (lines 42, 52), so if the attestor''s
    account takes real code, the zero address ecrecover then returns never matches and every link and unlink fails.
    setAttestor (lines 51-55) is owner only and checks msg.sender. At block 26,438,999 the attestor and the owner
    are the same account, 0xf0415a2f, which has no code and nonce 16. So the path is live, and the owner can replace
    the attestor by a direct call. The registry holds no ETH. It was deployed at block 26,069,903. Rating: INFORMATIONAL,
    PQ-17 rotate-signer-before-migrating, impact liveness, whose null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms link/unlink require the replaceable attestor's ECDSA signature with no alternate path; pinned reads show a live, code-free attestor. No duplicate is listed."
  claims: "78d13d9d8eb22c95e4c416d02a8119bc9a278c49330905ba23737608111ed600"
related: []
---

## What happens

HandleRegistry links an X handle to a wallet when anyone submits the attestor's ECDSA signature; unlinking needs it too. If the attestor's account takes real code, link and unlink fail until the owner names a new attestor; an EIP-7702 delegation keeps working.

## Evidence

- [link and unlink](https://etherscan.io/address/0xcdcf986d970425d8aa686119a27fe22e016594c7#code) revert unless ecrecover returns the stored attestor; setAttestor, owner only, replaces it.
- The attestor and the owner are the same account, [0xf0415a2f](https://etherscan.io/address/0xf0415a2f4194cea1efb037f9a0a0cfc6defcc381), which has no code.

## Reviewer notes

### Mechanism

link (lines 104-125) normalizes the handle, requires a nonce above the last one, builds an Ethereum signed-message digest over (handle hash, wallet, chain id, this contract, nonce) and reverts with BadSignature unless _recover returns the stored attestor (line 119); it then writes walletFor, nonceOf and canonHandle. unlink (lines 128-142) does the same with a zero wallet (line 137). _recover (lines 144-153) takes a 65-byte signature and returns ecrecover's result (line 152), with no ERC-1271 branch. The attestor is never zero: the constructor (line 42) and setAttestor (line 52) refuse it, so the zero address that ecrecover returns under EIP-8151 for an attestor with real code never matches and every link and unlink reverts. setAttestor (lines 51-55) is owner only (line 49) and checks msg.sender, so the owner can replace the attestor by a direct call even if its own account has taken code. At block 26,438,999 attestor() and owner() both return 0xf0415a2f, an account with no code that has sent 16 transactions. The registry holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an attestor with code: _recover calls ecrecover only (lines 144-153).
- Ruled out: a path that writes a link without the attestor's signature: the only writers of walletFor are link and unlink (lines 104-142); the owner functions set only attestor and owner (lines 51-61).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover builtin (line 152), which forwards all remaining gas.
- Ruled out: an unset key or a dead owner: attestor and owner are 0xf0415a2f, with no code and nonce 16 (attestor, owner, owner-code, owner-nonce).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
