---
id: contract-80360bec-fixed-gas-recovery
format: 2
title: Wallet gives signature recovery a fixed 3,072 gas; transfers fail at EIP-8151
status: confirmed
severity: CRITICAL
justification: The precompile gets a fixed 3,072 gas and the code has no upgrade path, so no fix comes without a
  new wallet.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80360bec257b311f143a27e064c7fc6bd0404cd4'
  code: bytecode
  code_url: https://etherscan.io/address/0x80360bec257b311f143a27e064c7fc6bd0404cd4#code
  copies: 17653
  family: 4e0bed60b029b2cb243e9ccaed797d6d
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Stop sending funds to this wallet and use one that forwards enough gas to the recovery; this code has no
  upgrade path.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x80360bec257b311f143a27e064c7fc6bd0404cd4'
  has: 60206000608060006001610c00fa15156100d057fe
  says: STATICCALL to 0x01 with gas 0x0c00 (3,072); a failed call jumps to INVALID
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0x80360bec257b311f143a27e064c7fc6bd0404cd4'
  has: 608060405260e060020a6000350463f063042d811461005c57639d55b53f811461006657637065cb4881146100705763173825d9811461007a57637fb372b0811461008457632f54bf6e811461008e5763c19d93fb811461009857005b
  says: the dispatcher lists seven functions and stops otherwise
  for:
  - action
  - justification
  - what
- id: accepts-eth
  bytecode: '0x80360bec257b311f143a27e064c7fc6bd0404cd4'
  has: 63c19d93fb811461009857005b
  says: a call that matches no function, such as a plain ETH transfer, ends in STOP and succeeds
  for:
  - what
- id: selfonly
  bytecode: '0x80360bec257b311f143a27e064c7fc6bd0404cd4'
  has: 6004356000815414153033141517156101aa57fe5b60018155005b6004356001815414153033141517156101c557fe5b60008155005b600435602435600081541415600383541415303314151717156101ea57fe
  says: the three key-changing functions require msg.sender to be the wallet itself
  for:
  - action
  - justification
- id: first-key
  bytecode: '0x80360bec257b311f143a27e064c7fc6bd0404cd4'
  has: 8054158115171561025457fe
  says: the first recovered address must be non-zero and have a non-zero stored value
  for:
  - what
- id: second-key
  bytecode: '0x80360bec257b311f143a27e064c7fc6bd0404cd4'
  has: 6003815414158115171561028357fe
  says: the second recovered address must have the stored value 3
  for:
  - what
- id: nodelegate
  code: '0x80360bec257b311f143a27e064c7fc6bd0404cd4'
  is: contract
  bytes: 1041
  says: the wallet runs its own 1,041-byte code, not a delegation
  for:
  - justification
- id: no-1967
  storage: '0x80360bec257b311f143a27e064c7fc6bd0404cd4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x80360bec257b311f143a27e064c7fc6bd0404cd4'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x80360bec257b311f143a27e064c7fc6bd0404cd4'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: tx
  tx: '0xb6f6f61266a2f5b3567db08b1b2c21fcb9b305fb8a490893561bf81c45184d3c'
  to: '0x80360bec257b311f143a27e064c7fc6bd0404cd4'
  ok: true
  says: a signed call of 0x9d55b53f at block 22,544,793 (adding key 0xd59bf10f) succeeded
  for:
  - what
- id: rec1
  call: '0x0000000000000000000000000000000000000001'
  data: '0x2fad967c9dc667529a43e8b1a6044899e4227b823c491500bd3838e6390afe74000000000000000000000000000000000000000000000000000000000000001c31462eaf9d7214bd7bcd554d7bd2439f521523b4149cc3337970500c483fdebd507f6d4c75d0f135e9dc534264f12a6701a2820483c8fb06c50836f325606c0e'
  is: '0x000000000000000000000000329f73ce15185e79b5be87bd1f89334784ee0185'
  says: the first signature of that call, over the digest the code hashes, recovers 0x329f73ce
  for:
  - what
- id: rec2
  call: '0x0000000000000000000000000000000000000001'
  data: '0x2fad967c9dc667529a43e8b1a6044899e4227b823c491500bd3838e6390afe74000000000000000000000000000000000000000000000000000000000000001c4b630de886ff7f424ee5594117e5742519ef4c6d3b56c93c542caebd4bb4d5803e82c337ac27a4607ad0e5f3162b156fd560c0355812304fc2698e7dfad5cb59'
  is: '0x0000000000000000000000003876295c3fff77163067432e1a864f0fdcca7ad6'
  says: the second signature of that call recovers 0x3876295c
  for:
  - what
- id: slot1
  storage: '0x80360bec257b311f143a27e064c7fc6bd0404cd4'
  slot: '0x000000000000000000000000329f73ce15185e79b5be87bd1f89334784ee0185'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0x329f73ce is a stored key with value 3
  for:
  - what
- id: slot2
  storage: '0x80360bec257b311f143a27e064c7fc6bd0404cd4'
  slot: '0x0000000000000000000000003876295c3fff77163067432e1a864f0fdcca7ad6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0x3876295c is a stored key with value 3
  for:
  - what
- id: code1
  code: '0x329f73ce15185e79b5be87bd1f89334784ee0185'
  is: empty
  says: key 0x329f73ce has no code
  for:
  - notes
- id: code2
  code: '0x3876295c3fff77163067432e1a864f0fdcca7ad6'
  is: empty
  says: key 0x3876295c has no code
  for:
  - notes
- id: no-owner
  selector: '0x80360bec257b311f143a27e064c7fc6bd0404cd4'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - action
  - justification
- id: no-pause
  selector: '0x80360bec257b311f143a27e064c7fc6bd0404cd4'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - action
  - justification
- id: tel
  call: '0x467bccd9d29f223bce8043b84e8c8b282827790f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x80360bec257b311f143a27e064c7fc6bd0404cd4'
  is: '287222286'
  says: the wallet holds 2,872,222.86 TEL (2 decimals)
  for:
  - what
  - evidence-2
  - whose
- id: tok-85e07636
  call: '0x85e076361cc813a908ff672f9bad1541474402b2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x80360bec257b311f143a27e064c7fc6bd0404cd4'
  is: '287434786'
  says: the wallet holds 2,874,347.86 of the earlier TEL token
  for:
  - what
  - notes
- id: tok-525fc44c
  call: '0x525fc44cbe181c1108c209091b5eec5a5028190d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x80360bec257b311f143a27e064c7fc6bd0404cd4'
  is: '40000'
  says: the wallet holds 40000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-d3597a23
  call: '0xd3597a23737a48a29f8560525699267213a41af7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x80360bec257b311f143a27e064c7fc6bd0404cd4'
  is: '1000000000000000000'
  says: the wallet holds 1000000000000000000 raw units of an unsolicited airdrop token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: STATICCALL(0x0c00, 0x01) then INVALID at 0xc5-0xcf on both payout paths, no upgrade path; keys 0x329f73ce/0x3876295c stored as 3, replay counters in slot 0 far from max: live"
  claims: "29e98f17d8d747db216cff6440fa527a3af8cbfec76b76548ba758ac916f5ad9"
- who: "skylenet:T-01a263d4-69e6-73c7-ab16-b85da9a46238, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The runtime gives STATICCALL to 0x01 gas 0x0c00 and reverts on failure; both payout paths recover two stored keys with no code, the fallback accepts ETH, and no owner, pause or upgrade exists."
  claims: "31ac472781e0391d823726470725162ec57509fdb4acd69dd9f8998159a97dcc"
- who: "skylenet:T-01a263d4-69e6-73c7-ab16-b85da9a46238, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The runtime gives STATICCALL to 0x01 gas 0x0c00 and reverts on failure; both payout paths recover two stored keys with no code, the wallet holds 2,872,222.86 TEL and no owner, pause or upgrade exists."
  claims: "07ea71784dd63dee69e85ac2c3e848d4776a0b6481b87352999732951698cc2f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gas check shows a fixed 3,072-gas recovery call ending in INVALID; dispatch has no owner or sweep exit; level-3 keys set without code, signed call in 2025; both TEL tokens read"
  claims: "1a7af21a17202e127d2563d8393a23436f2b1c96606556485f58e40bdd3834d3"
- who: "skylenet:T-01a26539-eecd-71bf-a9a1-6366c9a4b260, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixed STATICCALL gas 0x0c00 to 0x01 then INVALID, with no owner, pause or upgrade path; both keys are stored without code and both TEL balances read at 2 decimals."
  claims: "e9fa2a30908f32db1f936b729c79c495262273ff236e7fa1b994f8642be6a226"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the wallet holds 2,872,222.86 TEL (2 decimals), and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "4089bf703826dc19045a1003179e8b31e145580c09803faecd3bc5b97edc926a"
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the wallet''s key holders, or a relayer they choose, send the signed payout (no caller check); the sender warms both recovered signer addresses with an access list, and the fixed 3,072 gas then covers the 3,000-gas warm recovery.'
related: []
---

## What happens

This wallet pays out only when two stored keys sign, giving the recovery precompile a fixed 3,072 gas per signature; its keys are set. Under EIP-8151 a recovery costs at least 3,200 gas, so every transfer fails, and its 2,872,222 TEL and 2,874,347 of the earlier TEL token can never leave.

## Evidence

- [Bytecode](https://etherscan.io/address/0x80360bec257b311f143a27e064c7fc6bd0404cd4#code): the precompile call has gas 0x0c00 (3,072), and a failed call hits an invalid opcode.
- The wallet holds 2,872,222.86 [TEL](https://etherscan.io/token/0x467bccd9d29f223bce8043b84e8c8b282827790f?a=0x80360bec257b311f143a27e064c7fc6bd0404cd4), a token without a price in the registry's list, and no ETH.

## Reviewer notes

### Mechanism

Runtime of 1,041 bytes, unverified, the same code hash as the filed copy 0xfd1e02b4. The subroutine at 0xa2 runs STATICCALL(gas 0x0c00, 0x01), then ISZERO ISZERO JUMPI, else INVALID: a failed precompile call reverts the whole transaction. 0x9d55b53f (send ETH with data) and 0xf063042d (send tokens) both recover two signatures: the first recovered address must have a non-zero value at the storage slot equal to the address, the second must hold 3. Then a replay counter in slot 0 must grow and the signed expiry must not have passed; both come from the signed message. The ETH payout CALL and the token transfer CALL forward all gas. The three key-changing functions require msg.sender to be the wallet, so they run only through the signed path. The last two functions are views; any other call, including a plain ETH transfer, hits STOP and succeeds. Under EIP-8151 a recovery costs 3,200 (warm) or 6,100 (cold) gas, above 3,072, for every signer, so every payout and every key change reverts and nothing leaves.

### Checks

- Header facts: this address alone, at block 26,438,999; 17,653 addresses run this code.
- Ruled out: an update path: the dispatcher lists seven functions and stops otherwise (no owner, pause or upgrade entry point), key changes need the wallet itself as caller, the EIP-1967 slot is empty and the disassembly has no DELEGATECALL or SELFDESTRUCT.
- Ruled out: another exit for funds: both payout functions go through the two recoveries; no owner-only or unsigned withdrawal exists.
- Ruled out: the board's earlier $4,208: the wallet holds 2,872,222.86 TEL and 2,874,347.86 of the earlier TEL token, both unpriced, and 0 ETH, so its value reads $0.
- Ruled out: a migration notice: the failure needs nobody to migrate, since the fixed gas is below the new price for every signer. A copy's transfer fails in the study's replay record; it is not cited for this row.
- Ruled out: a closed or dormant signed path: the last signed call (block 22,544,793) recovers 0x329f73ce and 0x3876295c, both stored with value 3 and without code at the block, so either can sign first and the second check needs value 3; the path has no pause, flag or window, only a replay counter and an expiry the signers set, so it is live.
- Every token it received has a balanceOf check; the other non-zero ones are unsolicited airdrops.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: confirmed by a reader of another model family (DeepSeek); the fixed gas and the absent update path hold.
- 2026-12-11: corrected after reader-66 (#1764): it holds 2,872,222.86 TEL, not nothing; balance check added.
- 2026-12-11: rule #1764: balanceOf checks added; it also holds 2,874,347.86 of the earlier TEL token, now named.
- 2026-12-12: value.whose set to users and backed by the call of the wallet's TEL balance held for its stored keys (task #2225).
