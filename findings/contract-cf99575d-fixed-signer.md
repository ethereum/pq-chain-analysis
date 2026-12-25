---
id: contract-cf99575d-fixed-signer
format: 2
title: FastHand's signed buy stops if its fixed signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the swap and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf99575d5a8d1801307ba9827d689ac9fe56c149'
  code: bytecode
  code_url: https://etherscan.io/address/0xcf99575d5a8d1801307ba9827d689ac9fe56c149#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7b29f3278655dddc2a39233d9934c86aa780786e'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a replacement with a new signer before moving account 0x7b29f3278655dddc2a39233d9934c86aa780786e
  to real code.
evidence_level: bytecode
checks:
- id: buy
  selector: '0xcf99575d5a8d1801307ba9827d689ac9fe56c149'
  fn: buyToken(uint256,bytes32,bytes)
  says: the signed buy function is in the dispatcher
  for:
  - what
- id: cmp
  bytecode: '0xcf99575d5a8d1801307ba9827d689ac9fe56c149'
  has: 7f0000000000000000000000007b29f3278655dddc2a39233d9934c86aa780786e73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is masked and compared for equality with the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: nosetter
  bytecode: '0xcf99575d5a8d1801307ba9827d689ac9fe56c149'
  has: 4661737448616e643a3a627579546f6b656e3a20696e76616c6964207369676e
  says: 'a failed comparison reverts with ''FastHand::buyToken: invalid sign…'''
  for:
  - justification
- id: signer
  call: '0xcf99575d5a8d1801307ba9827d689ac9fe56c149'
  fn: signer()(address)
  is: '0x7B29F3278655DdDC2A39233d9934c86AA780786E'
  says: the fixed signer
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: owner
  call: '0xcf99575d5a8d1801307ba9827d689ac9fe56c149'
  fn: owner()(address)
  is: '0x7B29F3278655DdDC2A39233d9934c86AA780786E'
  says: the owner is the same address as the signer
  for:
  - action
  - evidence-1
  - notes
  - what
  - whose
- id: eoa
  code: '0x7b29f3278655dddc2a39233d9934c86aa780786e'
  is: empty
  says: the signer has no code at the block
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcf99575d5a8d1801307ba9827d689ac9fe56c149'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcf99575d5a8d1801307ba9827d689ac9fe56c149'
  is: '0'
  says: the contract holds no WETH
  for:
  - what
- id: kmoon
  call: '0x2abaf5860dff52ab1adc69554d4db69a0dcd30a1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcf99575d5a8d1801307ba9827d689ac9fe56c149'
  is: '0'
  says: the contract holds no KMOON
  for:
  - what
- id: pair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0x2abaf5860dff52ab1adc69554d4db69a0dcd30a1'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0x196BBa49Cd45Ac1f87FB77A57034C9E84e5f46cC'
  says: the KMOON/WETH pair already exists on the Uniswap V2 factory
  for:
  - notes
- id: quickshot-dead
  call: '0xcf99575d5a8d1801307ba9827d689ac9fe56c149'
  data: '0x858136670000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7b29f3278655dddc2a39233d9934c86aa780786e'
  reverts_with: 'UniswapV2: PAIR_EXISTS'
  says: the owner's quickShot (0x85813667) creates the pair before it buys, so a call from the owner reverts
  for:
  - notes
- id: "who-sends"
  tx: "0xd2cbdf9bc7a6a4d623347c3726954ecb36711c22198c2ab048edd419e2919dc6"
  to: "0xcf99575d5a8d1801307ba9827d689ac9fe56c149"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-cf99575d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified FastHand bot: its signed buyToken swaps the contract''s own WETH for KMOON only when
    the recovered signer equals a constant that is also owner(); no setter, no proxy, no ERC-1271, precompile called
    with all gas. Re-rated MEDIUM -> INFORMATIONAL PQ-17 (migration notice: the operator''s own key must move to
    code first; it holds nothing). Fix: a replacement with a new signer before that account takes code. Candidate:
    whether the owner-only selector 0x85813667 does the same buy directly (then a lost signed shortcut, PQ-19),
    not settled from bytecode. Refuter agreed; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyToken compares ecrecover with constant 0x7b29\u2026786e in bytecode (no setter, no proxy); signer() and owner() return it on node"
  claims: "d7441402bde0130aaf29c494c40f3ede6f42793c2ea8a36c4d8df929a57b6e4c"
- who: "CPerezz:01a25132"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyToken compares ecrecover with the constant signer 0x7b29\u2026786e (cmp, signer ok); no setter; owner's quickShot reverts PAIR_EXISTS, so no direct path and PQ-17 holds"
  claims: "7648008608b71db6741182a78c5d5d88e09164cde0e29820522c2cb6207ae725"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers hold the key's signature and lose the swap; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "b4f0b17126fbb237c8c5e2848fc281d91fc125e0992341c548202f60a13e33ee"
related: []
---

## What happens

This contract swaps its own WETH for KMOON when someone sends a buy signed by one key fixed in its code. That key is also the owner. If its account takes real code, signed buys fail. Buyers cannot make it vouch; an EIP-7702 delegation keeps working. It holds no ETH, WETH or KMOON now.

## Evidence

- The [bytecode](https://etherscan.io/address/0xcf99575d5a8d1801307ba9827d689ac9fe56c149#code) compares the recovered address with the fixed signer 0x7b29…786e, which is also owner().

## Reviewer notes

### Mechanism

Unverified bytecode, read from a disassembly (a decompiler output was used only as a lead). Selector 0xa94685b8 (revert strings name it buyToken) takes an amount, a hash and a signature. It rejects a hash already marked in usedHashes, marks it, builds an Ethereum Signed Message hash, recovers the signer with the ecrecover precompile (all gas forwarded), and requires the result to equal the constant 0x7b29f3278655dddc2a39233d9934c86aa780786e pushed inline at offset 0xcf8 ('FastHand::buyToken: invalid signature'). It then sends WETH from the contract to the Uniswap V2 WETH/KMOON pair and swaps. The signer is an immutable: it appears only in the signer() getter and in that comparison, and no function writes it. The same address is owner() (Ownable, slot 0), and it holds no code at the block. Amended text: buyers send the key's signature and lose the swap when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: the only check after recovery is the equality with the constant (no call to the signer).
- Ruled out: a setter for the signer: the value is pushed inline from the code; no selector beyond the 13 in the dispatcher, none of which writes it.
- Ruled out: an upgrade: no DELEGATECALL and no proxy slots (tool facts).
- Ruled out: the key state: the signer has no code and nonce 18, so it can sign today.
- Ruled out: a direct path for the key holder (PQ-19): owner() is the signer, but the owner-only quickShot (0x85813667) calls the factory's createPair(KMOON, WETH) before any swap, and the pair exists, so it reverts with PAIR_EXISTS at the block and for good; the other owner functions only withdraw tokens or hand off ownership.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: open question settled by CPerezz:01a25132 (#857): quickShot cannot buy (it creates the existing pair first), so PQ-17 stays; checks added.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
