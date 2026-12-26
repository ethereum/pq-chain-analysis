---
id: contract-978923b2-7702-own-key-only
format: 2
title: Delegated account's signed path stops if its holder moves it to real code
status: confirmed
severity: INFORMATIONAL
justification: Keeps working under an EIP-7702 delegation; only an account that takes real code loses the signed
  path.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x978923b244cc1e8586104118b55f295b41dbb140'
  code: decompiled
  code_url: code/0x71d7222e07a67f7094afe0a1b880c3d85fcef0a1b7161872612bc90053e422ac.sol
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the EIP-7702 delegation, or switch the account to logic that accepts another signer, before moving
  it to real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x978923b244cc1e8586104118b55f295b41dbb140'
  is: delegation
  target: '0xdaf5eef6f63d749c219fb90d917550fcf4cbfeda'
  says: the account's code is an EIP-7702 delegation to the logic at 0xdaf5...
  for:
  - action
  - evidence-3
  - justification
  - what
- id: selsigned
  says: the logic's dispatcher has the signed function 0xcc9b51b3, the one the latest call used
  bytecode: '0xdaf5eef6f63d749c219fb90d917550fcf4cbfeda'
  has: 8063cc9b51b3146101a7
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xdaf5eef6f63d749c219fb90d917550fcf4cbfeda'
  has: 60019060a0016020604051602081039080840390855afa
  says: the logic recovers a signer with a staticcall to the ecrecover precompile (address 1)
  for:
  - evidence-2
  - justification
  - what
- id: cmp
  bytecode: '0xdaf5eef6f63d749c219fb90d917550fcf4cbfeda'
  has: 5b6001600160a01b0316146104ff57
  says: the recovered address is compared for equality with a value pushed by the ADDRESS opcode, and a mismatch
    reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  absent: true
  says: the logic has no PUSH4 of the ERC-1271 isValidSignature selector 0x1626ba7e
  bytecode: '0xdaf5eef6f63d749c219fb90d917550fcf4cbfeda'
  has: 631626ba7e
  for:
  - action
  - evidence-2
  - what
- id: tx
  tx: '0xa94d020e0df1fb81506cc53e7e589adb850508e0b7fd673359e42d946292824e'
  to: '0x978923b244cc1e8586104118b55f295b41dbb140'
  ok: true
  says: the latest call to the account succeeded
  for:
  - evidence-1
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x978923b244cc1e8586104118b55f295b41dbb140'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x978923b244cc1e8586104118b55f295b41dbb140'
  is: '0'
  says: the account holds no USDC
  for:
  - evidence-3
  - what
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x978923b244cc1e8586104118b55f295b41dbb140'
  is: '0'
  says: the account holds no DAI
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-978923b2, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: card clarity: the card never says what the signed path does; the code calls 0xa0c68c63 (selector
    exit(bytes)) and sends the account''s USDC and DAI to the fixed address 0x0f2be857... (the evidence tx''s sender),
    so title and what-1 should name the action the signature authorises, otherwise a reader cannot tell what stops'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Delegated account''s signed path stops if its holder moves it to real code. This account runs EIP-7702
    logic whose signed function requires the signature to recover to the account itself. If the account takes real
    code, the recovery fails and that path stops; an EIP-7702 delegation keeps working. The account holds no ETH,
    USDC or DAI. Keep the EIP-7702 delegation, or switch the account to logic that accepts another signer, before
    moving INFORMATIONAL PQ-20 (candidate), kept from the old entry. Refuter disagree, objections kept as the reader''s
    notes, none a failing part: card clarity: the card never says what the signed path does; the code calls 0xa0c68c63
    (selector exit(bytes)) and sends the account''s USDC and DAI to the fixed address 0x0f2be857... (the evidence
    tx''s sender), so title and what-1 should name the action the signature authorises, otherwise a reader cannot
    tell what stops.'
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at the block: the signed function reverts unless recovery equals ADDRESS, no ERC-1271 selector, latest call succeeded, ETH/USDC/DAI read as zero; no other finding filed."
  claims: "55ba1e41ff5c46f114cf3675c93f2faf7397f948bdbbc96aa29fb1e82a60c1e7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "9a9e34963d02b090597fbe88cb551b8a3cc53b9ce0d6fdf3673bd036bfe5dc4d"
related: []
---

## What happens

This account runs EIP-7702 logic whose signed function requires the signature to recover to the account itself. If the account takes real code, the recovery fails and that path stops; an EIP-7702 delegation keeps working. The account holds no ETH, USDC or DAI.

## Evidence

- [Latest call](https://etherscan.io/tx/0xa94d020e0df1fb81506cc53e7e589adb850508e0b7fd673359e42d946292824e), block 26,080,385: the signed function was called and the transaction succeeded.
- [The logic](https://etherscan.io/address/0xdaf5eef6f63d749c219fb90d917550fcf4cbfeda#code) is unverified; its bytecode compares the recovered signer with its own address and has no ERC-1271 call.
- The [account](https://etherscan.io/address/0x978923b244cc1e8586104118b55f295b41dbb140) holds no ETH, USDC or DAI; its delegation points at that logic.

## Reviewer notes

### Mechanism

Read from the bytecode (4,444 bytes, unverified) and a decompiler. Selector 0xcc9b51b3 requires msg.sender equal to its first address argument and non-zero, a deadline not passed and the stored nonce to match, then hashes the request, recovers with the ecrecover precompile (address 1, 0xa0-byte input) and reverts unless the result equals ADDRESS. Selector 0xdfe7ace4 needs msg.sender == ADDRESS (a transaction by the account's own key) and does not recover. Nothing else in the dispatch table sets a key.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: erc1271: the selector 0x1626ba7e is not pushed anywhere from the logic; there is no stored key and no setter in the dispatch table (01bd43ef, 0bef1288, 0d9019e1, 89a30271, 8e3caa3d, bc6ca7ec, cc9b51b3, dfe7ace4, e0bab4c4).
- Ruled out: direct-path: 0xdfe7ace4 runs for a call by the account itself without a signature; that needs a transaction from the account, which an account with real code cannot send, and it is not an EIP-8151 effect.
- Ruled out: breaks-by-itself: the one call in 90 days succeeded; the dossier lists no replay that fails under EIP-8151 alone, and the recovery has no fixed gas amount.
- Ruled out: copies: the dossier says one more address runs the same code and names none; this card is this address only.
- Ruled out: key-state: the signer is the account's own key, never unset; who holds it is not shown.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).
