---
id: ondomarket-760728c3-rotate-signer-before-migrating
format: 2
title: Ondo market swaps stop if the CoinList signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the CoinList key's account takes real code; the owner can set a fresh address first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x760728c38a987923bf4942dee33dbeb284b77bd0'
  name: OndoMarket
  project: ondo
  code: verified
  code_url: https://etherscan.io/address/0x760728c38a987923bf4942dee33dbeb284b77bd0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x78c7ab5b34d779d1fee5928963ac426eb5a17b1d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell the CoinList signer not to put real code on its account, or have the market's owner set a fresh address
  first.
evidence_level: executed
checks:
- id: swap-verify
  source: '0x760728c38a987923bf4942dee33dbeb284b77bd0'
  file: src/ondo/OndoBase.sol
  line: 187
  has: require(ECDSA.recoverCalldata(digest, sig) == coinList, Unauthorized());
  says: each swap's request signature must recover to the stored coinlist address, or the swap reverts Unauthorized
  for:
  - evidence-1
  - justification
  - what
- id: coinlist
  call: '0x760728c38a987923bf4942dee33dbeb284b77bd0'
  fn: coinList()(address)
  is: '0x07dda92f3e581073c17bd310880c2e36bb7f5372'
  says: 'the stored coinlist address at the block: the account the swap signature must recover to'
  for:
  - what
- id: setter
  source: '0x760728c38a987923bf4942dee33dbeb284b77bd0'
  file: src/ondo/OndoBase.sol
  lines:
  - 137
  - 143
  has: function setCoinListAddress(address addr) external onlyOwner returns (bool)
  says: only the contract's owner can replace the coinlist address
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x760728c38a987923bf4942dee33dbeb284b77bd0'
  fn: owner()(address)
  is: '0x78c7ab5b34d779d1fee5928963ac426eb5a17b1d'
  says: the owner that can call setCoinListAddress at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-safe
  call: '0x78c7ab5b34d779d1fee5928963ac426eb5a17b1d'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe 1.4.1 multisig proxy
  for:
  - evidence-3
- id: owner-threshold
  call: '0x78c7ab5b34d779d1fee5928963ac426eb5a17b1d'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs two approvals to act
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0x07dda92f3e581073c17bd310880c2e36bb7f5372'
  is: empty
  says: the coinlist account holds no code at the block, so its signatures work today
  for:
  - what
- id: signer-nonce
  nonce: '0x07dda92f3e581073c17bd310880c2e36bb7f5372'
  is: 0
  says: the coinlist account has never sent a transaction
  for:
  - notes
- id: no-erc1271
  selector: '0x760728c38a987923bf4942dee33dbeb284b77bd0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: 'the market''s code has no ERC-1271 check: a signer with code has no other way to count'
  for:
  - notes
- id: replay-alone
  replay: '0x8c063e007055d6e7966c69611a7d169e7d0f584815958fd0aaa05e3e23eb0265'
  run: eip8151
  ok: true
  says: the real swap still succeeds under the change with nobody's account migrated
  for:
  - justification
- id: replay-code
  replay: '0x8c063e007055d6e7966c69611a7d169e7d0f584815958fd0aaa05e3e23eb0265'
  run: eip8151_signer_code
  ok: false
  says: rerunning the real swap with real code at the coinlist account reverts
  for:
  - evidence-2
  - justification
  - what
- id: replay-delegated
  replay: '0x8c063e007055d6e7966c69611a7d169e7d0f584815958fd0aaa05e3e23eb0265'
  run: eip8151_signer_delegated
  ok: true
  says: the same swap succeeds when the coinlist account holds only an EIP-7702 delegation
  for:
  - evidence-2
  - what
- id: used-tx
  tx: '0x18606b4f88573c72c55054cace2f0f050ac7c4b1f7ea09936450f33cf1378d88'
  to: '0x760728c38a987923bf4942dee33dbeb284b77bd0'
  ok: true
  says: a user's swap through this market succeeded in the study's window
  for:
  - what
- id: sender-bound
  call: '0x760728c38a987923bf4942dee33dbeb284b77bd0'
  data: '0x01b3ea62000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000b9d40552378444cdbee96e584715e1aa474d000000000000c54898226c6fd616000000000000000000000000000000000000000000000000000000000c1f3412a44ff99e40bf14e06e5ea321ae7b393800000000000000000000000000000000000000000000001c20ea348d818d8000000000000000000000000000000000000000000000000000001464c8757a2734000000000000000000000000000000000000000000000000000000006af3afdb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000002d6d160000000000000000000000000000000001a1c7e67b3372238e56a2b1af9c28750000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000000000000000041f536158aa9e0d644f28bbddff5d6636ce10953795332938329973c7f8d4d9a394ed7ea9e38dcba0028a7eb9905a86130d379e1dca243e73a80a007965cebafc41c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b3b50186dce6aff8a61775d029c1d818df2d7c29b9f7f5e7204e3faaefa44b2b68e765de997812514720a73b8987d78ebfefe8b8b140985551f5e18ba31e88ed1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: 'the request signature is bound to the caller: the same swap from another sender reverts'
  for:
  - what
- id: project
  source: '0x760728c38a987923bf4942dee33dbeb284b77bd0'
  file: src/ondo/OndoBase.sol
  line: 15
  has: Ondo swap integration
  says: the verified source names the Ondo swap integration
  for:
  - project
- id: holder
  source: '0x760728c38a987923bf4942dee33dbeb284b77bd0'
  file: src/ondo/OndoBase.sol
  line: 72
  has: valid CoinList signature for request verification
  says: the verified source names the signature's holder CoinList
  for:
  - action
- id: market-active
  call: '0x760728c38a987923bf4942dee33dbeb284b77bd0'
  fn: status()(uint32,uint8,uint8)
  is:
  - 0
  - 0
  - 0
  says: both buy and sell are active at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-760728c3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OndoMarket (verified source; runtime code hashes to the dossier''s code hash): both swap branches
    check the request signature with ECDSA.recoverCalldata and require it to recover the single stored coinList
    address (OndoBase.sol:187) before any token moves; the coinList key (0x07dda92f..., codeless, nonce 0, presumed
    live — it signed real swaps on 2026-11-10) is replaceable only by the owner-gated setCoinListAddress, and the
    owner is a live 2-of-4 Safe. Re-rated LOW to INFORMATIONAL: PQ-17 migration notice — swaps revert once the coinList
    account takes real code, until the owner sets a fresh address; an EIP-7702 delegation keeps working. The cited
    replay is this contract''s own check (the swap verifies the CoinList signature before any token movement; the
    other signature in the quote belongs to the manager contract, which has its own filed finding). State at the
    block: market active on both sides, ~/bin/bash.03 USDC held, nothing fails under the change by itself (the plain
    eip8151 replay succeeds; the sender''s gas limit is far above use). A source/bytecode curiosity is noted in
    the Reviewer notes: the stored domain separator does not match a rebuild from the EIP-5267 metadata, but the
    check''s semantics are confirmed behaviorally. Author and refuter agree; no correction to the draft.'
- who: "reader-88"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Line 187 recovers to the stored coinList and node reads confirm it; replays show real code reverts, delegation succeeds, EIP-8151 alone ok; owner Safe can set a fresh address."
  claims: "371690582f295baebfb57f0db140f80476af2cf431339f0a940f52137152d4bc"
related: []
---

## What happens

Users buy and sell tokenized funds through this market, and a swap carries a request signature. The signature must recover to one stored coinlist address, or the swap reverts. If that account takes real code, swaps revert until the owner sets a fresh address; an EIP-7702 delegation still works.

## Evidence

- [verify](https://etherscan.io/address/0x760728c38a987923bf4942dee33dbeb284b77bd0#code) reverts a swap unless its request signature recovers to the stored coinlist address.
- A [real swap](https://etherscan.io/tx/0x8c063e007055d6e7966c69611a7d169e7d0f584815958fd0aaa05e3e23eb0265) rerun with real code at the signer's account reverts; with an EIP-7702 delegation it succeeds.
- The owner that can replace the address is a [Safe multisig](https://etherscan.io/address/0x78c7ab5b34d779d1fee5928963ac426eb5a17b1d) needing two approvals.

## Reviewer notes

### Mechanism

swap (OndoBase.sol lines 74-128) verifies the request signature before any token movement, in both its buy (lines 92-104) and sell (lines 111-123) branches. verify (lines 170-188) hashes a VerifyRequest struct with EIP-712 and requires ECDSA.recoverCalldata(digest, sig) == coinList (line 187); recoverCalldata (solady ECDSA.sol lines 80-113) staticcalls the ecrecover precompile and reverts InvalidSignature when the precompile returns nothing, which under EIP-8151 happens once the recovered account holds real code. An EIP-7702 delegation still recovers. coinList is storage (line 28), set at deployment (line 44) and replaceable only by setCoinListAddress (lines 138-143), which is onlyOwner. At block 26,438,999 the owner is a Safe multisig proxy (Safe 1.4.1, four signers, threshold two) and coinList is 0x07dda92f…372, an account with no code that has never sent a transaction; status() is Active on both sides. A rerun of a real sell (0x8c063e00…265, block 26,387,951) succeeds today and under EIP-8151 alone, reverts with real code at that account and succeeds with an EIP-7702 delegation; the same swap called from another sender reverts Unauthorized, confirming the check binds the caller. The quote's other signature (oSig) is verified by the manager 0x2c158bc4…c8c, a separate row. The contract's cached EIP-712 domain separator does not match a rebuild from its own EIP-5267 metadata; the check's behavior is confirmed by the reverts above.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 fallback: the market's runtime code has no isValidSignature selector, and the swap's signature check asks only the ecrecover precompile; a signer with code has no other way to count.
- Ruled out: The quote's other signature (oSig) is verified by the manager 0x2c158bc456e027b2affccadf1bdbd9f5fc4c5c8c, a separate address with its own filed finding; this card covers only the coinlist check here.
- Ruled out: The signed path is open, not closed: both sides are active at the block, the coinlist account holds no code and has never sent a transaction, and a real swap succeeded in the study's window.
- Ruled out: Nothing fails under the change by itself: the rerun under EIP-8151 alone succeeds, and the transaction's own gas limit (733,931) is far above the 551,206 its rerun used; only real code at the signer breaks it.
- Ruled out: Not implementation code behind a proxy or clone: the address is a standalone market that users call directly (a real swap succeeded in the window), and no other address runs this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
