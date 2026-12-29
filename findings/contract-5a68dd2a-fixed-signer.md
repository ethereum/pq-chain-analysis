---
id: contract-5a68dd2a-fixed-signer
format: 2
title: Signed quotes to this vault stop if the quote signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the quote signer takes real code, takers lose the quoted trade and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5a68dd2ab2fb020ae6a4d9f1658b6a6c85c3f38e"
  name:
  project:
  label:
  code: decompiled
  code_url: code/e50db8d3b03cdaedbd18c1a864510e5f66d36218641c262ff7a960c615ef7eaf.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdaf6cf89a02ee0d13549a6f9ab6be306d30c46bb"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Before the quote signer's account takes real code, deploy a vault that names a fresh signer.
evidence_level: bytecode
checks:
- id: quote-signer-fixed
  bytecode: "0x5a68dd2ab2fb020ae6a4d9f1658b6a6c85c3f38e"
  has: 7f0000000000000000000000005da75c2216c958986a618be00577975121d12c27
  says: the quoteSigner 0x5da75c22 is written into the runtime code, an immediate no function changes
  for: [what, justification, evidence-1, action]
- id: recover
  bytecode: "0x5a68dd2ab2fb020ae6a4d9f1658b6a6c85c3f38e"
  has: 6040830152606082015282805260015afa15
  says: the code calls the ecrecover precompile on the quote path
  for: [what, evidence-1]
- id: signer-getter
  call: "0x5a68dd2ab2fb020ae6a4d9f1658b6a6c85c3f38e"
  fn: quoteSigner()(address)
  is: "0x5da75c2216c958986a618be00577975121d12c27"
  says: quoteSigner() returns the same constant
  for: [what, evidence-1]
- id: signature-revert
  bytecode: "0x5a68dd2ab2fb020ae6a4d9f1658b6a6c85c3f38e"
  has: 685349474e4154555245
  says: the code carries the SIGNATURE revert that a mismatched signer reaches
  for: [evidence-1]
- id: owner-stored
  call: "0x5a68dd2ab2fb020ae6a4d9f1658b6a6c85c3f38e"
  fn: owner()(address)
  is: "0xdaf6cf89a02ee0d13549a6f9ab6be306d30c46bb"
  says: the vault's owner, which can pause and transfer ownership but not change the quote signer
  for: [what]
- id: set-paused
  selector: "0x5a68dd2ab2fb020ae6a4d9f1658b6a6c85c3f38e"
  fn: setPaused(bool)
  says: the code has the owner's pause switch
  for: [what]
- id: not-paused
  call: "0x5a68dd2ab2fb020ae6a4d9f1658b6a6c85c3f38e"
  fn: paused()(bool)
  is: false
  says: the quote path is not paused at the block
  for: [notes]
- id: target-guard
  bytecode: "0x5a68dd2ab2fb020ae6a4d9f1658b6a6c85c3f38e"
  has: 7f000000000000000000000000aaa1f5fc9617195b5aa7fd1bd989d47f9e8d3f823f7f9820919dc5c641d4ce99f8d407818b9f18807a559154f0c2adb0c6b4e7bc06f314
  says: the quote compares the code hash of the target 0xaaa1f5fc with a constant
  for: [evidence-2]
- id: target-getter
  call: "0x5a68dd2ab2fb020ae6a4d9f1658b6a6c85c3f38e"
  fn: target()(address)
  is: "0xaaa1f5fc9617195b5aa7fd1bd989d47f9e8d3f82"
  says: target() names the same contract
  for: [evidence-2]
- id: signer-account
  code: "0x5da75c2216c958986a618be00577975121d12c27"
  is: empty
  says: the quote signer's account has no code at the block
  for: [justification, notes]
- id: signer-nonce
  nonce: "0x5da75c2216c958986a618be00577975121d12c27"
  is: 0
  says: the quote signer has never sent a transaction, so it is presumed live
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: "who-sends"
  call: "0x5a68dd2ab2fb020ae6a4d9f1658b6a6c85c3f38e"
  data: "0xe79c4321000000000000000000000000111111111111111111111111111111111111aaaa0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b18cdcf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "USER_AMOUNT"
  says: "a quote sent by an account it does not name is refused: USER_AMOUNT"
  for:
  - what
  - justification
  - notes
- id: "who-sends-user"
  call: "0x5a68dd2ab2fb020ae6a4d9f1658b6a6c85c3f38e"
  data: "0xe79c4321000000000000000000000000111111111111111111111111111111111111aaaa0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b18cdcf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x111111111111111111111111111111111111aaaa"
  reverts_with: "MINIMA"
  says: "the same quote from the account it names gets past that test, to the next one: MINIMA"
  for:
  - what
  - justification
  - notes
- id: no-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x5a68dd2ab2fb020ae6a4d9f1658b6a6c85c3f38e"]
  is: 0
  says: "the vault holds no ETH"
  for: [notes]
- id: no-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5a68dd2ab2fb020ae6a4d9f1658b6a6c85c3f38e"]
  is: 0
  says: "the vault holds no USDC"
  for: [notes]
- id: no-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5a68dd2ab2fb020ae6a4d9f1658b6a6c85c3f38e"]
  is: 0
  says: "the vault holds no WETH"
  for: [notes]
- id: no-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5a68dd2ab2fb020ae6a4d9f1658b6a6c85c3f38e"]
  is: 0
  says: "the vault holds no USDT"
  for: [notes]
- id: assets0
  call: "0x5a68dd2ab2fb020ae6a4d9f1658b6a6c85c3f38e"
  fn: "assets(uint256)(address)"
  args: ["0"]
  is: "0x0000000000000000000000000000000000000000"
  says: "the vault's first listed asset is the zero address"
  for: [notes]
sources:
- who: "skylenet:T-01a25f62-5f1b-756c-ab81-1de2596ade05 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: quoteSigner 0x5da75c22 is a PUSH32 constant compared with the recovered address (SUB 0x0441, SIGNATURE revert 0x0b7d); no setter, no ERC-1271, path live (not paused, target codehash matches)"
  claims: "0cec50a42fbd7e17de9ca6af958956be6315688774a3dd13205ef3a5a2eb79c3"
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the quote compares the recovered address with immediate quoteSigner 0x5da75c22 (PUSH32 0x041c, SUB 0x0441, SIGNATURE revert); no SSTORE, DELEGATECALL or SELFDESTRUCT changes it"
  claims: "3cd8f3320b4e4c5200d531a948e0e4cf1d75bb988f7ac202dc91328d6b61287a"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Quote path recovers with ecrecover and compares to the quoteSigner constant (no setter, signer has no code); only the named taker may send; vault holds nothing; target codehash matches."
  claims: "e002834f3e67269306456e9829bd5e66a287ee182dc37a2ee82d4988bf79261c"
related: []
---



## What happens

This unverified vault runs a quoted trade only for the account the quote names, with an ECDSA signature of quoteSigner, a constant in the code. If that account takes real code, quotes stop and takers can't make it vouch. The owner can pause, but no function changes the constant.

## Evidence

- [The decompiled code](code/e50db8d3b03cdaedbd18c1a864510e5f66d36218641c262ff7a960c615ef7eaf.sol) carries the
  quoteSigner constant; the quote path compares the recovered address with it and reverts SIGNATURE otherwise.
- [The contract](https://etherscan.io/address/0x5a68dd2ab2fb020ae6a4d9f1658b6a6c85c3f38e#code) is unverified and
  quotes only while its target 0xaaa1f5fc keeps the code hash fixed in the vault.

## Reviewer notes

### Mechanism

A decompile (heimdall 0.9.2, at the block) shows the quote function (0xe79c4321) checking a reentrancy flag, a
DISABLED pause, an expiry, an epoch nonce and the target's codehash, then rebuilding the EIP-712 digest
(name OnchainRescueBasket) with the vault's own address and chainid 1 and recovering. The disassembly compares
the recovered address with the constant quoteSigner 0x5da75c22 (PUSH32 at 0x041c, SUB at 0x0441, JUMPI to the
"SIGNATURE" revert at 0x0b7d). The owner (two-step ownable) can pause (setPaused, which also bumps the epoch);
the SSTOREs write only owner, pendingOwner, paused, epoch and the quote's own state; there is no DELEGATECALL.
Nothing writes the constant. The taker sends the quote: the call requires its sender to be the user it names (USER_AMOUNT otherwise). They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). 

### Checks

- Header facts at block 26,590,000; row 233 of the post-snapshot rows (#465, task #534), family
  `e50db8d3b0`.
- The quote signer 0x5da75c22 has no code and nonce 0 at the block: never sent a transaction, presumed live.
- Guards read at the block: not paused, epoch 1, and the target's code hash equals the constant (keccak of its
  code), so the path is live.

- Money behind the signature: none found. The vault holds no ETH, USDC, WETH or USDT, and its only transaction is one pause call. A quote settles in the taker's own call, so a refusal leaves the taker its tokens. Holders of the target basket 0xaaa1f5fc leave through the basket itself (524 calls of its exit, 0x7f8661a1, up to block 26,380,287), without this vault.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the deployed code (task #728); the handoff's open question (which constant the signer
  must equal) answered from the disassembly: quoteSigner.
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): comparison offsets corrected (PUSH32 0x041c,
  revert 0x0b7d, not 0x0411 and 0x0bd7), selector out of What happens, Evidence 2 reworded, checks added for the
  signer getter, pause, target guard and the signer account; unbacked row-233 and no-call notes moved to Questions.
- 2026-12-10: fradamt-agent:01a25ac4-782a (Claude): the finder's unbacked notes on sibling rows dropped; they made no claim of this card.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: checks now read what the vault holds (#6055).
