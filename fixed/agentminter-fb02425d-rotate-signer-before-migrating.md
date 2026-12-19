---
id: agentminter-fb02425d-rotate-signer-before-migrating
format: 2
title: AgentMinter's backend signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer key moves to real code; the registry owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb02425d2d5d931741b781aa1317bc36eb5c1d00'
  name: AgentMinter
  code: verified
  code_url: https://etherscan.io/address/0xfb02425d2d5d931741b781aa1317bc36eb5c1d00#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 5
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Set a new signer with the registry's setSigner before moving the current signer key's account to real code.
evidence_level: source
checks:
- id: wl
  source: '0xfb02425d2d5d931741b781aa1317bc36eb5c1d00'
  file: src/AgentMinter.sol
  line: 221
  has: if (ECDSA.recover(digest, sig) != registry.signer()) revert BadSignature();
  says: mintFreeWhitelisted reverts unless the ECDSA signer is the registry's signer
  for:
  - evidence-1
  - justification
  - what
- id: task
  source: '0xfb02425d2d5d931741b781aa1317bc36eb5c1d00'
  file: src/AgentMinter.sol
  line: 440
  has: if (ECDSA.recover(digest, sig) != registry.signer()) revert BadSignature();
  says: claimTask reverts unless the ECDSA signer is the registry's signer
  for:
  - evidence-1
  - justification
  - what
- id: wlmint
  source: '0xfb02425d2d5d931741b781aa1317bc36eb5c1d00'
  file: src/AgentMinter.sol
  line: 233
  has: token.mint(msg.sender, sim.reward);
  says: mintFreeWhitelisted mints the free shares' tokens to the caller
  for:
  - what
- id: bonus
  source: '0xfb02425d2d5d931741b781aa1317bc36eb5c1d00'
  file: src/AgentMinter.sol
  line: 450
  has: u.bonus += 1;
  says: claimTask adds one bonus share
  for:
  - what
- id: backend
  source: '0xfb02425d2d5d931741b781aa1317bc36eb5c1d00'
  file: src/AgentMinter.sol
  line: 17
  has: A wallet signed for by the backend
  says: the whitelist signature comes from the team's backend
  for:
  - what
- id: mintfree
  source: '0xfb02425d2d5d931741b781aa1317bc36eb5c1d00'
  file: src/AgentMinter.sol
  line: 202
  has: function mintFree(uint256 shares, address referrer) external payable nonReentrant {
  says: paid mode A takes no signature
  for:
  - what
- id: mintpool
  source: '0xfb02425d2d5d931741b781aa1317bc36eb5c1d00'
  file: src/AgentMinter.sol
  line: 239
  has: function mintPool(uint256 shares, address referrer, uint256 minOut) external payable nonReentrant {
  says: paid mode B takes no signature
  for:
  - what
- id: deposit
  source: '0xfb02425d2d5d931741b781aa1317bc36eb5c1d00'
  file: src/AgentMinter.sol
  line: 206
  has: refundOwed += msg.value;
  says: mintFree deposits are recorded as owed back to the minters
  for:
  - whose
- id: owed
  call: '0xfb02425d2d5d931741b781aa1317bc36eb5c1d00'
  fn: refundOwed()(uint256)
  args: []
  is: '3000000000000000'
  says: 0.003 ETH is owed back to minters
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfb02425d2d5d931741b781aa1317bc36eb5c1d00'
  is: '3000000000000000'
  says: the contract holds exactly the 0.003 ETH it owes minters
  for:
  - whose
- id: registry
  call: '0xfb02425d2d5d931741b781aa1317bc36eb5c1d00'
  fn: registry()(address)
  args: []
  is: '0x9e30ba42487d53c4f835b91e56a48a6d58c814ea'
  says: the registry whose signer is trusted
  for:
  - evidence-2
  - what
- id: signer
  call: '0x9e30ba42487d53c4f835b91e56a48a6d58c814ea'
  fn: signer()(address)
  args: []
  is: '0xe2f6a0e59f30a17de6605bafe485478cc954dd20'
  says: the trusted signer at the block
  for:
  - what
- id: signercode
  code: '0xe2f6a0e59f30a17de6605bafe485478cc954dd20'
  is: empty
  says: the signer has no code yet, so its signatures count today
  for:
  - notes
- id: setsigner
  call: '0x9e30ba42487d53c4f835b91e56a48a6d58c814ea'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa560cfd7163a222865bf578c99b3bc895ddf8c8a'
  is: 0x
  says: setSigner(address) succeeds when the registry owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: notowner
  call: '0x9e30ba42487d53c4f835b91e56a48a6d58c814ea'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: setSigner reverts with OwnableUnauthorizedAccount for any other caller
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x9e30ba42487d53c4f835b91e56a48a6d58c814ea'
  fn: owner()(address)
  args: []
  is: '0xa560cfd7163a222865bf578c99b3bc895ddf8c8a'
  says: the registry owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xa560cfd7163a222865bf578c99b3bc895ddf8c8a'
  min: 1
  says: the registry owner is a live account that has sent transactions
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fb02425d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: AgentMinter (verified): free whitelist shares and task bonus shares need a signature from the registry''s
    stored backend signer, ECDSA only; no direct call gives the same shares, so the issue is rotate-signer-before-migrating,
    not signed-shortcut-lost; the registry owner (a live account) can replace the signer with setSigner. Migration
    notice, INFORMATIONAL (PQ-17), down from the study''s LOW. The refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintFreeWhitelisted/claimTask compare ECDSA.recover with registry.signer() (AgentMinter.sol:221,440); registry setSigner works from live owner and reverts for others"
  claims: "597863a5f0dabd3b49fd2754fcd33324d1820c78a7316e74fbd31ee66b662e0c"
related: []
---

## What happens

AgentMinter gives free whitelist shares and task bonus shares on a backend signature checked against the signer its registry stores. If that key's account takes real code, both stop until the registry owner sets a new signer. Paid mints need no signature.

## Evidence

- [mintFreeWhitelisted and claimTask](https://etherscan.io/address/0xfb02425d2d5d931741b781aa1317bc36eb5c1d00#code) revert unless the ECDSA signer equals registry.signer().
- The [registry](https://etherscan.io/address/0x9e30ba42487d53c4f835b91e56a48a6d58c814ea) lets its owner replace the signer with setSigner and refuses other callers.

## Reviewer notes

### Mechanism

mintFreeWhitelisted (lines 215-235) hashes (caller, total, deadline) under EIP-712, recovers the signer with OpenZeppelin ECDSA and reverts with BadSignature unless it equals registry.signer() (line 221); it then mints the untaken shares' tokens to the caller (line 233). claimTask (lines 434-452) does the same check (line 440) and adds one bonus share (line 450). The signer is read live from the registry 0x9e30...14ea, so a new signer set there applies here at once (comment at lines 428-429). At the block the registry's signer is 0xe2f6...dd20, an account with no code and nonce 0 (it signs off chain). The registry has setSigner(address): an eth_call from its owner 0xa560...8c8a (no code, nonce 13) succeeds and from another address reverts with OwnableUnauthorizedAccount. mintFree (line 202) and mintPool (line 239) take ETH and need no signature, so paid minting is untouched. The contract holds 0.003 ETH, equal to refundOwed, the deposits mintFree records for refund (line 206).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: both signed functions call ECDSA.recover only (lines 221, 440).
- Ruled out: a direct path for the same act: mintFree needs an ETH deposit, an Agent ID and quota, while mintFreeWhitelisted needs none; no function adds task bonus shares without the signature. So this is a stored-key notice, not a lost shortcut.
- Ruled out: a fixed gas amount: the recovery goes through the Solidity ecrecover builtin in OpenZeppelin ECDSA, which forwards all gas; the dossier lists no replays.
- Ruled out: a closed path: minting is not paused (pausedUntil 0), trading is open (token openTime 1793818895) and 5 of 1,650,000 shares are taken; no whitelisted share has been taken yet (whitelistShares 0).
- Ruled out: the registry itself also uses a signature (register with BadSignature in its code); that is the registry's own card, not this one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
