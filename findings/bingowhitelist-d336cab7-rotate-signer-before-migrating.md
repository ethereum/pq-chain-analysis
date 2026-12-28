---
id: bingowhitelist-d336cab7-rotate-signer-before-migrating
format: 2
title: Bingo whitelist claims stop if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer account moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd336cab7bf00b905f891594e10586cef452c1f17'
  name: BingoWhitelist
  code: verified
  code_url: https://etherscan.io/address/0xd336cab7bf00b905f891594e10586cef452c1f17#code
  copies: 1
  upgradeable: 'no'
  admin: '0x00d8f3f3754bb7ac393326b464a5a44c1f629f83'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer key with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd336cab7bf00b905f891594e10586cef452c1f17'
  file: contracts/BingoWhitelist.sol
  line: 56
  has: address recovered = ECDSA.recover(digest, signature);
  says: the claim's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xd336cab7bf00b905f891594e10586cef452c1f17'
  file: contracts/BingoWhitelist.sol
  line: 57
  has: require(recovered == signer, "bad sig");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mark
  source: '0xd336cab7bf00b905f891594e10586cef452c1f17'
  file: contracts/BingoWhitelist.sol
  line: 60
  has: isWhitelisted[msg.sender] = true;
  says: a valid claim whitelists the caller
  for:
  - what
- id: setter
  source: '0xd336cab7bf00b905f891594e10586cef452c1f17'
  file: contracts/BingoWhitelist.sol
  lines:
  - 35
  - 37
  has: function setSigner(address _signer) external onlyOwner
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xd336cab7bf00b905f891594e10586cef452c1f17'
  fn: owner()(address)
  is: '0x00d8f3f3754bb7ac393326b464a5a44c1f629f83'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd336cab7bf00b905f891594e10586cef452c1f17'
  fn: signer()(address)
  is: '0x00d8f3f3754bb7ac393326b464a5a44c1f629f83'
  says: the signer at the block is the owner's account
  for:
  - action
  - what
- id: signer-eoa
  code: '0x00d8f3f3754bb7ac393326b464a5a44c1f629f83'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: signer-live
  nonce: '0x00d8f3f3754bb7ac393326b464a5a44c1f629f83'
  is: 13
  says: the signer account has sent 13 transactions
  for:
  - notes
- id: claim-tx
  tx: '0x05c82746f2e541a237e139770fe6c492d2c19f045fc7473a3d5ed5e345d60f00'
  to: '0xd336cab7bf00b905f891594e10586cef452c1f17'
  ok: true
  says: a claimWhitelist call to this contract succeeded
  for:
  - evidence-3
- id: claimed
  call: '0xd336cab7bf00b905f891594e10586cef452c1f17'
  fn: isWhitelisted(address)(bool)
  args:
  - '0x9bead547b9a2cd2bebf932e4334a6e02b185c12e'
  is: true
  says: the sender of that claim is whitelisted
  for:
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
- who: r-d336cab7, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BingoWhitelist takes claims signed by one stored key; owner and signer are the same live account,
    which replaces the key with a direct call. It moves no funds. PQ-17, INFORMATIONAL. The refuter agreed without
    objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimWhitelist requires the recovered signer to equal the stored one; the owner, the same live account, replaces it by a direct call: PQ-17."
  claims: "c90a60ddf4b571cb40ee98aaaac435de803c9e4109fefabbc07bc45f56249b78"
related: []
---

## What happens

BingoWhitelist adds an account to its whitelist when it sends a claim signed with ECDSA by one stored backend signer key. If the signer's account moves to real code, claims fail; an EIP-7702 delegation keeps working. The owner, the same account, can replace the signer.

## Evidence

- [claimWhitelist](https://etherscan.io/address/0xd336cab7bf00b905f891594e10586cef452c1f17#code) recovers the signature with ECDSA and requires it to match the stored signer.
- [setSigner](https://etherscan.io/address/0xd336cab7bf00b905f891594e10586cef452c1f17#code) lets the owner replace the signer key.
- [A whitelist claim](https://etherscan.io/tx/0x05c82746f2e541a237e139770fe6c492d2c19f045fc7473a3d5ed5e345d60f00) went through with a backend signature.

## Reviewer notes

### Mechanism

claimWhitelist (BingoWhitelist.sol, lines 44-62) checks the deadline, the nonce and that the caller is not yet listed, builds an EIP-712 digest over the caller, nonce and deadline, recovers it with OpenZeppelin ECDSA.recover (line 56) and requires the result to equal the stored signer (line 57); it then marks the nonce used and the caller whitelisted. setSigner (lines 35-37, onlyOwner) replaces the signer. At the block, signer() and owner() are both 0x00d8f3f3754bb7ac393326b464a5a44c1f629f83, an account without code with nonce 13. The contract has no payable function and moves no funds; it only records whitelist claims and card commits. Under EIP-8151, once the signer account has real code, ecrecover returns nothing for it and every claim reverts with bad sig. Because the signer is also the owner, it can still call setSigner from its account after migrating, if its new code can make calls.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: claimWhitelist has none (lines 44-62), only ECDSA.recover.
- Ruled out: a direct path to the whitelist without a signature: no function other than claimWhitelist sets isWhitelisted (lines 44-62).
- Ruled out: an unset or contract signer: signer() is an account with no code and nonce 13 at the block.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA.recover, which forwards all gas; nothing breaks with nobody migrating.
- Ruled out: a signature held by another party and rechecked later: each claim is checked once, in the transaction that uses it, and its nonce is then spent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
