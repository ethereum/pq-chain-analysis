---
id: contract-54324733-entry-by-own-signature-only
format: 2
title: Gasless USDC bridging here stops for users whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until a user's account takes real code; that user can then no longer bridge here. Nothing held
  is locked.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x543247332ba9e21c14d71f885dd223cd63ea6e07'
  code: decompiled
  code_url: code/0x26b9d047ee492eb95dcac679ae8c83d78c0bb1dfc6e54e38344e678a8cac62ab.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x414efa922b196efadc110eeb85613ce60865c296'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 649
impact: liveness
action: Tell users, before they move their accounts to real code, that this router then stops accepting their bridge
  intents.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0x543247332ba9e21c14d71f885dd223cd63ea6e07'
  has: 6001600160a01b036105ce8a610b53565b166001600160a01b0390911603610a0057
  says: the recovered address is compared with the intent's user and a mismatch jumps to the InvalidSignature revert
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invsig
  bytecode: '0x543247332ba9e21c14d71f885dd223cd63ea6e07'
  has: 638baa579f60e01b5f5260045ffd
  says: the InvalidSignature() revert the mismatch reaches
  for:
  - notes
- id: no1271
  selector: '0x543247332ba9e21c14d71f885dd223cd63ea6e07'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: usdc
  call: '0x543247332ba9e21c14d71f885dd223cd63ea6e07'
  data: '0x3e413bee'
  is: '0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the router's token is USDC
  for:
  - what
- id: messenger
  call: '0x543247332ba9e21c14d71f885dd223cd63ea6e07'
  fn: tokenMessenger()(address)
  is: '0x28b5a0e9c621a5badaa536219b3a228c8168cf5d'
  says: the router burns through Circle's CCTP TokenMessenger at this address
  for:
  - evidence-2
  - what
- id: permit
  selector: '0x543247332ba9e21c14d71f885dd223cd63ea6e07'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the router calls USDC's permit
  for:
  - evidence-2
  - what
- id: pull
  selector: '0x543247332ba9e21c14d71f885dd223cd63ea6e07'
  fn: transferFrom(address,address,uint256)
  says: the router pulls the user's USDC with transferFrom
  for:
  - evidence-2
  - whose
- id: burn
  selector: '0x543247332ba9e21c14d71f885dd223cd63ea6e07'
  fn: depositForBurnWithHook(uint256,uint32,bytes32,address,bytes32,uint256,uint32,bytes)
  says: the router calls the TokenMessenger's depositForBurnWithHook
  for:
  - notes
- id: tx
  tx: '0x6a184a74089bc4c8b734b14088c49621b64540622e3bbf52b1a8abd35df69164'
  to: '0x543247332ba9e21c14d71f885dd223cd63ea6e07'
  ok: true
  says: 'a relayer''s bridge transaction for signer 0xa2c0...535f succeeded: USDC permit, transfer to the router,
    burn through the TokenMessenger'
  for:
  - evidence-2
  - what
  - whose
- id: nonce-used
  call: '0x543247332ba9e21c14d71f885dd223cd63ea6e07'
  fn: usedNonces(address,uint256)(bool)
  args:
  - '0xa2c003d0333ffaaf62c4fa50c8bcbabf0de3535f'
  - 1794274145260
  is: true
  says: the intent's nonce in that transaction is recorded as used for its user
  for:
  - notes
- id: owner
  call: '0x543247332ba9e21c14d71f885dd223cd63ea6e07'
  fn: owner()(address)
  is: '0x414efa922b196efadc110eeb85613ce60865c296'
  says: the owner at the block
  for:
  - notes
- id: owner-live
  nonce: '0x414efa922b196efadc110eeb85613ce60865c296'
  is: 4
  says: the owner is an account that has sent transactions
  for:
  - notes
- id: owner-eoa
  code: '0x414efa922b196efadc110eeb85613ce60865c296'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: today
  replay: '0x6a184a74089bc4c8b734b14088c49621b64540622e3bbf52b1a8abd35df69164'
  run: eip8151
  ok: true
  says: the bridge transaction still succeeds under EIP-8151 with nobody migrating
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-54324733, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''an EIP-7702 delegation keeps working'' is contradicted by the dossier''s delegated-signer
    replay (reverts): the router passes a delegated user, but USDC''s permit then asks the delegate code through
    ERC-1271 and the router does not catch a failed permit; the card should say a delegated account can bridge only
    if its delegate code answers ERC-1271 for the account''s key (the card was edited after this answer)'
- who: reader-59, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice from bytecode: the router bridges only on the named user''s ECDSA signature,
    no ERC-1271 path. LOW to INFORMATIONAL; stays a candidate. Refuter''s objection resolved: the claim that an
    EIP-7702 delegation keeps working was dropped, since the delegated replay reverts in USDC''s permit (SignatureChecker
    asks any account with code through ERC-1271).'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the bytecode compares the recovered address with the intent's user and never calls isValidSignature (cmp, no1271); the bridge tx shows the flow"
  claims: "44462c993d46a7549366acf57c69aaf606c7dbafbd24de43bc97e0a2168a9137"
related: []
---

## What happens

This router bridges a user's USDC through Circle's CCTP when a relayer submits a bridge intent the user signed with ECDSA, with a USDC permit. The signer must be the user the intent names, with no ERC-1271 path, so accounts with real code can no longer bridge here.

## Evidence

- The [contract's code](https://etherscan.io/address/0x543247332ba9e21c14d71f885dd223cd63ea6e07#code) compares the recovered address with the intent's user and reverts otherwise; it never calls isValidSignature.
- [A bridge transaction](https://etherscan.io/tx/0x6a184a74089bc4c8b734b14088c49621b64540622e3bbf52b1a8abd35df69164) takes the signer's USDC by permit and burns it through Circle's TokenMessenger.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode and a decompilation. Function 0x601a092d takes an intent (user, amount, destination domain, recipient, destination caller, max fee, finality threshold, hook data, deadline, nonce), an intent signature and a permit signature. It checks the deadline (ExpiredDeadline), that usedNonces[user][nonce] is unset (NonceAlreadyUsed), recovers the EIP-712 digest of the intent with OpenZeppelin ECDSA (a STATICCALL to the precompile; an empty answer reverts ECDSAInvalidSignature) and compares the result with intent.user, reverting InvalidSignature on mismatch (offset 0x5bd-0x5df). It then requires a 65-byte permit signature, calls USDC permit(user, router, ...), transferFrom(user, router), approves TokenMessenger 0x28b5...cf5d and calls depositForBurnWithHook. USDC and TokenMessenger are constants. The only other functions are owner functions (transferOwnership, renounceOwnership, a token rescue) and views; no pause, no setter of any signer. The owner is an EOA (nonce 4) and cannot submit an intent for a user.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with real code: the isValidSignature selector 0x1626ba7e is absent from the code.
- Ruled out: a closed or dormant path: no pause or phase flag exists; the only guards are the intent's own deadline and per-user nonce, and the address was called in 649 transactions in the 90 days to the block.
- Ruled out: breaks by itself: the replay of 0x6a184a74... under EIP-8151 alone succeeds (196,853 gas used against a 391,037 limit); the recovery forwards all gas.
- Ruled out: the replays with code or a delegation at the signer are not cited: the same transaction also runs USDC's permit for the same signer, which asks a signer with code through ERC-1271, so those reverts do not isolate this contract (the delegated run reverts although this contract's recovery still works for a delegation).
- Ruled out: a direct-call path in this contract: none; whether users can bridge by calling Circle's TokenMessenger directly was not checked and is not claimed.
- Ruled out: copies: the dossier lists no other address running this code and no dependents.
- Ruled out: project: no source or on-chain line names a team; the EIP-712 domain name is CCTPGaslessRouter, which names the contract, not a team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
