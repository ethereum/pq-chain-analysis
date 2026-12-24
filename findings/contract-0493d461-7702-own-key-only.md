---
id: contract-0493d461-7702-own-key-only
format: 2
title: This account's batch logic stops working if the account takes it as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the holder gives the account this logic as real code; its own signatures then stop
  counting.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0493d461e9b6dc8277fe541f08927c954e82268e'
  code: bytecode
  code_url: https://etherscan.io/address/0x0493d461e9b6dc8277fe541f08927c954e82268e#code
  copies: 84
  family: '0x1a9a976a2e69a5fa2fc159e5b49fe67caa7af872513e604f61e57935e16798c7'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move the tokens out first, before giving this account real code.
evidence_level: bytecode
checks:
- id: delegation
  code: '0x0493d461e9b6dc8277fe541f08927c954e82268e'
  is: delegation
  target: '0x87f35bf0b6b11b502a898018545eb07872d70ae8'
  says: the account is an EIP-7702 delegation to the batch logic
  for:
  - action
  - justification
  - what
  - whose
- id: ecrecover
  bytecode: '0x87f35bf0b6b11b502a898018545eb07872d70ae8'
  has: 6020600160805f60015afa
  says: the logic calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: self-only
  bytecode: '0x87f35bf0b6b11b502a898018545eb07872d70ae8'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610358576040517f8baa579f
  says: the recovered address is compared with the account's own address (ADDRESS) and the call reverts with 0x8baa579f
    otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0x87f35bf0b6b11b502a898018545eb07872d70ae8'
  has: 806306fdde031461003a578063150b7a021461006457806356ce3b23146100a057610038565b5b00
  says: the logic knows only name, onERC721Received and the signed batch function; any other call stops
  for:
  - notes
- id: self-call
  call: '0x0493d461e9b6dc8277fe541f08927c954e82268e'
  data: '0x56ce3b230000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0493d461e9b6dc8277fe541f08927c954e82268e'
  reverts_with: '0x8baa579f'
  says: even a call from the account itself needs a signature that recovers to the account
  for:
  - evidence-1
  - what
- id: rls-balance
  call: '0xb5f7b021a78f470d31d762c1dda05ea549904fbd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0493d461e9b6dc8277fe541f08927c954e82268e'
  is: '5530099999571968'
  says: the account holds about 0.0055 RLS
  for:
  - action
  - what
  - whose
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0493d461e9b6dc8277fe541f08927c954e82268e'
  is: '0'
  says: the account holds no ETH
  for:
  - notes
- id: tx
  tx: '0xc922ec7d43b2d9be3e823ce2080242167cddf270f48b1532b2aa07dab9151350'
  to: '0x0493d461e9b6dc8277fe541f08927c954e82268e'
  ok: true
  says: a relayer's call to the account's signed batch function succeeded
  for:
  - evidence-2
- id: tx-logs
  logs: '0xb5f7b021a78f470d31d762c1dda05ea549904fbd'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000493d461e9b6dc8277fe541f08927c954e82268e'
  from: 23926099
  to: 23926099
  count: 2
  says: in that block the account sent two RLS transfers
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0493d461, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EOA delegated by EIP-7702 to unverified code at 0x87f35bf0 whose only signed path runs a batch
    when the signature recovers to the account itself; even a call from the account needs that signature, and there
    is no ERC-1271 path. Re-rated LOW to INFORMATIONAL (PQ-20, funds-locked): the delegation keeps working under
    EIP-8151; taking the logic as real code would stop the batches and lock its RLS. Bytecode evidence, so the card
    stays a candidate. Fix: keep the delegation or move the tokens out first. Author and refuter agree; no correction
    by the reader.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegate disassembly: three selectors, useNonce on 0xcb07 (unguarded per-sender counter), eth-signed hash, ecrecover == ADDRESS else 0x8baa579f, and no CALLER use, as claimed."
  claims: "7fee8f9f835508bd0cfbc917d45eba4b8022763e9804d7e7ab95451546edf9f0"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegate code recovers the signer with ecrecover and reverts unless it is the account's own address. All 9 checks re-ran ok on the node at block 26,438,999."
  claims: "93027b8cadc1ffa5526863e91917865af30dc30ea44ebf349e548f9445ec102b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: self-only bytes require ecrecover's result to equal ADDRESS; self-call from the account reverts 0x8baa579f; dispatch knows only 3 selectors; tx and tx-logs show the relayed RLS batch."
  claims: "7f9d33084e1173ffd38f4ce7db9df4bde98dbbb7e643f93bae3cf7add6654b9e"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (9 ok). The only change is impact, to liveness: value.usd is 0, and the account's token (about 0.0055 RLS, by its balanceOf check) has no market the card shows, which the lead's ruling on #3895 rates liveness. The no-pool search is provenance in History and no claim rests on it. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "80c012d2a4221dadf5bb48d8a4818979b38627672329e72e1a3025baa8be7ebb"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 41 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "0a4793c0945b33645488f1daf1731a82ecaaeab2f3a87394fd8686684ef80ee6"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 84, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "3b2e4e68e98f7d640e20cc12c6b49a5b24da0ff70dcfa2877b1212fb6a300c2c"
related: []
---

## What happens

This account delegates to logic that runs a batch of calls only when a signature recovers to the account's own address. As a delegation it keeps working. If the account takes this logic as real code, its signatures stop counting and the RLS tokens it holds stay locked.

## Evidence

- [The delegate code](https://etherscan.io/address/0x87f35bf0b6b11b502a898018545eb07872d70ae8#code) recovers the signer with ecrecover and reverts unless it is the account's own address.
- [A relayed batch](https://etherscan.io/tx/0xc922ec7d43b2d9be3e823ce2080242167cddf270f48b1532b2aa07dab9151350) moved this account's RLS tokens on the account's own signature.

## Reviewer notes

### Mechanism

The address holds an EIP-7702 delegation to unverified code (no verified source). Its dispatcher knows three selectors: name() (returns 'Zun2025 Whitehat'), onERC721Received, and 0x56ce3b23, which takes a list of (target, value, data) calls and a signature; any other call stops. 0x56ce3b23 calls useNonce() (0x69615a4c) on 0xcb072ffba2f17e58e950c90eb1f07bf838208799, hashes the nonce with the calls, wraps it in the Ethereum Signed Message prefix, recovers with the ecrecover precompile (all gas forwarded), and reverts with 0x8baa579f unless the result equals ADDRESS. It then performs each call. There is no branch on CALLER: a call from the account itself with a bad signature reverts the same way. Under EIP-8151 an account that holds this logic as real code recovers nothing, so every batch reverts, and EIP-3607 stops it sending transactions; the RLS balance would stay. With the delegation, recovery still works.

### Checks

- Header facts: this address alone, at block 26,438,999; 85 addresses run this code.
- Ruled out: a direct path from the account itself: an eth_call from the account with a bad signature reverts with 0x8baa579f (self-call); the dispatcher has no CALLER check.
- Ruled out: an ERC-1271 path: the only signature check is the ecrecover precompile call compared with ADDRESS.
- Ruled out: a fixed gas amount: the precompile call forwards all gas (GAS STATICCALL), so nothing breaks under EIP-8151 with nobody migrating; the dossier lists no replays.
- Ruled out: ETH: the account holds 0 ETH at the block (eth-balance); only the RLS balance read here is claimed, other unpriced tokens were not listed.
- Ruled out: the 83 other accounts on this code are separate accounts with their own state and are not described here.
- Copies (#3670): 84 accounts delegate to this code at the card's block; the copies list names them all.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-19: copies 85 -> 41, in use (#3670).
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0, and the RLS it holds has no Uniswap V2 or V3 pool against WETH at the block, so no market shows it is worth something; the lead's ruling on #3895 (#3895).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
- 2026-12-24: copies 41 -> 84, every account on the delegate at the block (#4188).
