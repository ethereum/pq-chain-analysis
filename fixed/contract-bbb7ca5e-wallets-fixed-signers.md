---
id: contract-bbb7ca5e-wallets-fixed-signers
format: 2
title: Two-of-three wallets lock if two key holders move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if two of a wallet's three key holders move to real code; the keys cannot be replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbbb7ca5ed9b118374674497c1a705c9c6eb06514'
  code: bytecode
  code_url: https://etherscan.io/address/0xbbb7ca5ed9b118374674497c1a705c9c6eb06514#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
action: Move a wallet's funds out with two key signatures before a second of its three key holders moves to real
  code.
evidence_level: bytecode
checks:
- id: c-code
  code: '0xbbb7ca5ed9b118374674497c1a705c9c6eb06514'
  is: contract
  bytes: 3548
  says: the factory has code, 3,548 bytes, the code read here
  for:
  - notes
- id: b-recover
  bytecode: '0xbbb7ca5ed9b118374674497c1a705c9c6eb06514'
  has: 60019060a0016020604051602081039080840390855afa
  says: the factory calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: b-first
  bytecode: '0xbbb7ca5ed9b118374674497c1a705c9c6eb06514'
  has: 7f6669727374207369676e6572206973206e6f7420612070617274790000000000
  says: the first recovered address must be one of the three keys ('first signer is not a party')
  for:
  - action
  - evidence-1
  - justification
  - what
- id: b-second
  bytecode: '0xbbb7ca5ed9b118374674497c1a705c9c6eb06514'
  has: 7f7365636f6e64207369676e6572206973206e6f74206120706172747900000000
  says: the second recovered address must be one of the three keys ('second signer is not a party')
  for:
  - action
  - evidence-1
  - justification
  - what
- id: b-same
  bytecode: '0xbbb7ca5ed9b118374674497c1a705c9c6eb06514'
  has: 7073616d65207369676e6572207477696365
  says: the two recovered addresses must differ ('same signer twice')
  for:
  - action
  - evidence-1
  - justification
  - what
- id: b-clone
  bytecode: '0xbbb7ca5ed9b118374674497c1a705c9c6eb06514'
  has: 733d602d80600a3d3981f3363d3d373d3d3d363d7360601b81527f00000000000000000000000049008c840987fc0b86d81eee24f5d72a20b6947b
  says: the factory deploys each wallet as an EIP-1167 clone of 0x49008c84…947b
  for:
  - justification
  - what
- id: b-event
  bytecode: '0xbbb7ca5ed9b118374674497c1a705c9c6eb06514'
  has: 7f16cfaad9ef877ffdcfedd9eae2009b4d27454094546f8fab5fbb10129037afc8
  says: the payout event's topic is in the factory code; its only LOG3 ends the signed payout
  for:
  - evidence-3
- id: b-1271
  bytecode: '0xbbb7ca5ed9b118374674497c1a705c9c6eb06514'
  has: 1626ba7e
  absent: true
  says: the factory has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: b-1271-shifted
  bytecode: '0xbbb7ca5ed9b118374674497c1a705c9c6eb06514'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector in its shifted form
  for:
  - evidence-1
  - what
- id: i-code
  code: '0x49008c840987fc0b86d81eee24f5d72a20b6947b'
  is: contract
  bytes: 873
  says: the wallet implementation has code, 873 bytes
  for:
  - evidence-2
- id: i-dispatch
  bytecode: '0x49008c840987fc0b86d81eee24f5d72a20b6947b'
  has: 80630779afe61461002e57600080fd
  says: the wallet code compares one selector, send(address,address,uint256), and reverts on any other
  for:
  - evidence-2
  - justification
  - what
- id: i-gate
  bytecode: '0x49008c840987fc0b86d81eee24f5d72a20b6947b'
  has: 336001600160a01b037f000000000000000000000000bbb7ca5ed9b118374674497c1a705c9c6eb065141614610085
  says: send reverts unless the caller is this factory
  for:
  - action
  - evidence-2
  - justification
  - what
- id: logs-payout
  logs: '0xbbb7ca5ed9b118374674497c1a705c9c6eb06514'
  topic: '0x16cfaad9ef877ffdcfedd9eae2009b4d27454094546f8fab5fbb10129037afc8'
  from: 26436324
  to: 26436324
  min: 1
  says: the factory emitted its payout event at block 26,436,324
  for:
  - evidence-3
  - what
- id: w-of
  call: '0xbbb7ca5ed9b118374674497c1a705c9c6eb06514'
  fn: walletOf(bytes32)(address)
  args:
  - '0xc66def09ac2c3063119a88669dc820dfd028ae667c5c814a8469e9ef37226073'
  is: '0xc5630b61c9a893becd78ccc5542339911241b6ad'
  says: the wallet whose id the payout at block 26,436,324 logged exists at 0xc563…b6ad
  for:
  - evidence-3
- id: n-of
  call: '0xbbb7ca5ed9b118374674497c1a705c9c6eb06514'
  fn: nonceOf(bytes32)(uint256)
  args:
  - '0xc66def09ac2c3063119a88669dc820dfd028ae667c5c814a8469e9ef37226073'
  is: 1
  says: 'that wallet''s nonce is 1: one signed payout so far'
  for:
  - evidence-3
  - what
- id: w-clone
  bytecode: '0xc5630b61c9a893becd78ccc5542339911241b6ad'
  has: 363d3d373d3d3d363d7349008c840987fc0b86d81eee24f5d72a20b6947b5af43d82803e903d91602b57fd5bf3
  says: that wallet is a clone of the wallet implementation
  for:
  - what
- id: b-payout-entry
  bytecode: '0xbbb7ca5ed9b118374674497c1a705c9c6eb06514'
  has: 63a4a646ea1461014e57
  says: the dispatcher routes selector 0xa4a646ea, the signed payout, to its code
  for:
  - what
- id: no-owner
  selector: '0xbbb7ca5ed9b118374674497c1a705c9c6eb06514'
  fn: owner()
  absent: true
  says: the factory has no owner function
  for:
  - what
- id: no-pause
  selector: '0xbbb7ca5ed9b118374674497c1a705c9c6eb06514'
  fn: pause()
  absent: true
  says: the factory has no pause function
  for:
  - what
- id: no-paused
  selector: '0xbbb7ca5ed9b118374674497c1a705c9c6eb06514'
  fn: paused()
  absent: true
  says: the factory has no paused flag getter
  for:
  - what
- id: no-transfer-owner
  selector: '0xbbb7ca5ed9b118374674497c1a705c9c6eb06514'
  fn: transferOwnership(address)
  absent: true
  says: the factory has no ownership or admin transfer
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bbb7ca5e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: the card does not state in words that the signed path is live; it should say so (a payout at
    26,436,324, no later call, no pause or owner in the code) (the card was edited after this answer)'
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Re-rated from LOW to INFORMATIONAL PQ-17 (candidate): Two-of-three wallets lock if two key holders
    move to real code. The refuter agreed and the card check accepted. Moved to wallets-fixed-signers: two of three
    fixed keys must sign each payout and nothing replaces them; funds lock only if key holders migrate, so a migration
    notice, not HIGH. The card was corrected to state the live path after the refuter answered.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Factory bytecode: wallet id = keccak(key1,key2,key3,salt) at 0x017c, two distinct ECDSA signers checked against those keys, no other CALL, no owner or pause; wallet send gated to factory."
  claims: "a92d9089b0d562a22084f89b0327089c851bbff26e9b55ec3df4c15deeda606a"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This factory runs two-of-three wallets: each pays out ETH or tokens when two of its three fixed keys sign with ECDSA. A key whose account takes real code stops counting; if two do, that wallet's funds stay locked. EIP-7702 delegations keep working. The signed payout path is live at the block.

## Evidence

- The [factory code](https://etherscan.io/address/0xbbb7ca5ed9b118374674497c1a705c9c6eb06514#code) recovers two signatures; each must be one of the wallet's three keys. It has no ERC-1271 check.
- The [wallet code](https://etherscan.io/address/0x49008c840987fc0b86d81eee24f5d72a20b6947b#code) has one function, and it reverts unless this factory calls it.
- The factory logged a signed payout at block 26,436,324 ([events](https://etherscan.io/address/0xbbb7ca5ed9b118374674497c1a705c9c6eb06514#events)).

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. Rated as a migration notice: EIP-8151 alone locks nothing, because funds lock only if two key holders move their own accounts to real code. Function 0xa4a646ea takes three keys, a salt, a token, up to four recipients and amounts, and two signatures. The wallet id is keccak256(key1, key2, key3, salt) and the wallet is an EIP-1167 clone made with CREATE2 under that id, so a wallet's keys are fixed when its address is derived; no storage holds them and no function changes them. The digest covers the chain id, the factory, the id, the wallet's nonce (nonceOf, incremented on use), the token and the outputs. Each signature goes to the ecrecover precompile with all gas; the two recovered addresses must differ and each must be one of the three keys. The factory then calls the wallet's only function, send(address,address,uint256), once per output; the wallet reverts unless the caller is this factory. The factory has no owner, pause, window or cap, and never reads the caller: the path is live for every wallet whose two signing keys have no real code, and nothing can close it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct twin (PQ-19, the row's claim): the factory has no CALLER opcode and the wallet obeys only the factory, so no key holder pays out by a plain call; open(bytes32) creates a wallet without any signature.
- Ruled out: an ERC-1271 path: neither 1626ba7e nor its shifted form 0b135d3f is in the factory code.
- Ruled out: fixed gas: the precompile gets all remaining gas.
- Ruled out: a replay: the row's 'a real transaction reverts' has no run in the study's replay record.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
