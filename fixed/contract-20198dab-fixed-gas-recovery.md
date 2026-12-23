---
id: contract-20198dab-fixed-gas-recovery
format: 2
title: Wallet gives recovery a fixed 3,072 gas; its TEL is stuck after EIP-8151
status: confirmed
severity: CRITICAL
justification: The precompile gets a fixed 3,072 gas and the wallet has no upgrade path, so every signed call fails.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20198dab3fda24b6a5aff6ed560ecc49168f186e'
  code: bytecode
  code_url: https://etherscan.io/address/0x20198dab3fda24b6a5aff6ed560ecc49168f186e#code
  copies: 17653
  family: 4e0bed60b029b2cb243e9ccaed797d6d
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Sign a transfer of the 1,226,359 TEL to a new wallet before EIP-8151 activates; this code has no upgrade
  path.
evidence_level: executed
checks:
- id: gas
  bytecode: '0x20198dab3fda24b6a5aff6ed560ecc49168f186e'
  has: 60206000608060006001610c00fa15156100d057fe
  says: STATICCALL to 0x01 with gas 0x0c00 (3,072); a failed call jumps to INVALID
  for:
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0x20198dab3fda24b6a5aff6ed560ecc49168f186e'
  has: 608060405260e060020a6000350463f063042d811461005c57639d55b53f811461006657637065cb4881146100705763173825d9811461007a57637fb372b0811461008457632f54bf6e811461008e5763c19d93fb811461009857005b
  says: the dispatcher lists seven functions and stops otherwise
  for:
  - justification
  - what
- id: selfonly
  bytecode: '0x20198dab3fda24b6a5aff6ed560ecc49168f186e'
  has: 6004356000815414153033141517156101aa57fe5b60018155005b6004356001815414153033141517156101c557fe5b60008155005b600435602435600081541415600383541415303314151717156101ea57fe
  says: the three key-changing functions require msg.sender to be the wallet itself
  for:
  - justification
- id: exec
  bytecode: '0x20198dab3fda24b6a5aff6ed560ecc49168f186e'
  has: 6000808a61010684865af115156102a857fe
  says: after both signatures pass, the wallet CALLs the signed target with the signed value and data, forwarding
    all gas
  for:
  - what
- id: nodelegate
  code: '0x20198dab3fda24b6a5aff6ed560ecc49168f186e'
  is: contract
  bytes: 1041
  says: the wallet runs its own 1,041-byte code, not a delegation
  for:
  - action
  - justification
- id: noproxy
  storage: '0x20198dab3fda24b6a5aff6ed560ecc49168f186e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: k1
  storage: '0x20198dab3fda24b6a5aff6ed560ecc49168f186e'
  slot: '0x000000000000000000000000843e28555be4231e0312976ee8e2e02527b47ad1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0x843e2855 is a stored key of weight 3
  for:
  - action
  - evidence-3
  - what
  - whose
- id: k2
  storage: '0x20198dab3fda24b6a5aff6ed560ecc49168f186e'
  slot: '0x00000000000000000000000036ceb881642f34ce9ef99007a8344f8744777d0d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0x36ceb881 is a stored key of weight 3
  for:
  - action
  - evidence-3
  - what
  - whose
- id: k3
  storage: '0x20198dab3fda24b6a5aff6ed560ecc49168f186e'
  slot: '0x000000000000000000000000c7d83791ed2125879bbbde6c025cb75b5bf2b2b3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xc7d83791 is a stored key of weight 1
  for:
  - evidence-3
- id: c1
  code: '0x843e28555be4231e0312976ee8e2e02527b47ad1'
  is: empty
  says: key 0x843e2855 has no code
  for:
  - action
  - evidence-3
  - whose
- id: c2
  code: '0x36ceb881642f34ce9ef99007a8344f8744777d0d'
  is: empty
  says: key 0x36ceb881 has no code
  for:
  - action
  - evidence-3
  - whose
- id: lasttx
  tx: '0xed071f3cd1e5a1bd067413938ee640714d57ad8467e4e93999f61e2c016631f5'
  to: '0x20198dab3fda24b6a5aff6ed560ecc49168f186e'
  ok: true
  says: the wallet's last signed call succeeded
  for:
  - evidence-3
- id: rec1
  call: '0x0000000000000000000000000000000000000001'
  data: '0x38430daa58ffc9a87b95ebff02f1bf553c30e2026f4bfcce0f99a60471a5cb75000000000000000000000000000000000000000000000000000000000000001b59366e080d605cc71c6613a330b405739d362673b26a7529eac1c82acbd8d8384955007a0a0ede28fcc2365887b60fc79e2fb050b54ae8db3751b3bbeffbb438'
  is: '0x000000000000000000000000843e28555be4231e0312976ee8e2e02527b47ad1'
  says: the first signature of the last signed call recovers 0x843e2855
  for:
  - evidence-3
- id: rec2
  call: '0x0000000000000000000000000000000000000001'
  data: '0x38430daa58ffc9a87b95ebff02f1bf553c30e2026f4bfcce0f99a60471a5cb75000000000000000000000000000000000000000000000000000000000000001b44df8f907bd61ae74ed017a6ca42e0660409a2de369062813045b117de8d463b44cdf52d9977916e7df89aa78e6049fde01a4749e4e31a5b6a24cf3e5d3f276f'
  is: '0x00000000000000000000000036ceb881642f34ce9ef99007a8344f8744777d0d'
  says: the second signature of the last signed call recovers 0x36ceb881
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x20198dab3fda24b6a5aff6ed560ecc49168f186e'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: tel
  call: '0x467bccd9d29f223bce8043b84e8c8b282827790f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x20198dab3fda24b6a5aff6ed560ecc49168f186e'
  is: '122635900'
  says: the wallet holds 1,226,359.00 TEL (2 decimals)
  for:
  - action
  - what
- id: copy-code
  code: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  is: contract
  bytes: 1041
  says: the replayed wallet runs 1,041 bytes of code too
  for:
  - evidence-2
- id: copy-gas
  bytecode: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  has: 60206000608060006001610c00fa15156100d057fe
  says: the copy has the same 3,072-gas precompile call
  for:
  - evidence-2
- id: copy-tx
  tx: '0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba'
  to: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  ok: true
  says: the replayed transaction calls the copy directly and succeeded
  for:
  - evidence-2
- id: replays
  ref: https://github.com/ethereum/pq-chain-analysis/blob/64447d1e475d990e158f5f1a64b108de30e360d5/studies/eip-8151-impact/results/replays.tsv#L399-L404
  says: 'the study''s replay record: the copy''s transaction passes under today''s rules and fails under EIP-8151'
  for:
  - evidence-2
  - what
- id: no-owner
  selector: '0x20198dab3fda24b6a5aff6ed560ecc49168f186e'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x20198dab3fda24b6a5aff6ed560ecc49168f186e'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: no-pause
  selector: '0x20198dab3fda24b6a5aff6ed560ecc49168f186e'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - action
  - justification
- id: tok-85e07636
  call: '0x85e076361cc813a908ff672f9bad1541474402b2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x20198dab3fda24b6a5aff6ed560ecc49168f186e'
  is: '122635900'
  says: the wallet holds 1,226,359.00 of the earlier TEL token
  for:
  - notes
- id: tok-d3597a23
  call: '0xd3597a23737a48a29f8560525699267213a41af7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x20198dab3fda24b6a5aff6ed560ecc49168f186e'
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
  note: "tools/verify_card.py, another model, from --prepare: Bytecode has STATICCALL(0x0c00, 0x01) then INVALID on failure, below the 3,200 EIP-8151 cost; no proxy slot, self-only key changes; keys and TEL balance read at block; path stated live."
  claims: "f8df5d2e93a45eb9792d7122297529e2b921c9c53191753fa87928af6dd6dbe4"
- who: "skylenet:T-01a263d4-69e6-73c7-ab16-b85da9a46238, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The runtime gives STATICCALL to 0x01 gas 0x0c00 and reverts on failure; both value paths recover two stored keys with no code, and no owner, pause or upgrade exists."
  claims: "cf707008de490548719cc9fb7a43b1f4305cbddb0eb289a1596814b9b0454550"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode STATICCALL(0x0c00, 0x01) then INVALID on failure; dispatcher has only seven functions, key changes self-only, no proxy; node: 1,226,359 TEL held, keys set, path live"
  claims: "91370d14aeb3cf14ba162b8a0c4645d6554c552731b4d63e685a2ac570a540ed"
- who: "skylenet:T-01a26539-eecd-71bf-a9a1-6366c9a4b260, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixed 3,072-gas recovery that reverts on failure, with no owner or upgrade path; keys live, TEL reads at 2 decimals and the old TEL is in the notes."
  claims: "fe9b463a459b647744e2efe079791e078d2d57cc26bb81411d32005dc2a4a97a"
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the wallet''s key holders, or a relayer they choose, send the signed payout (no caller check); the sender warms both recovered signer addresses with an access list, and the fixed 3,072 gas then covers the 3,000-gas warm recovery.'
related: []
---

## What happens

This wallet makes a call or token transfer only when two stored keys sign, and checks each signature through a call that gives the recovery precompile exactly 3,072 gas. Under EIP-8151 a recovery costs at least 3,200 gas, so every check fails and its 1,226,359 TEL can never leave.

## Evidence

- [Bytecode](https://etherscan.io/address/0x20198dab3fda24b6a5aff6ed560ecc49168f186e#code): the precompile call has gas 0x0c00 (3,072), and a failed call hits an invalid opcode.
- [A transfer](https://etherscan.io/tx/0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba) by a copy of this code succeeds today and fails when replayed under EIP-8151.
- [Its last signed call](https://etherscan.io/tx/0xed071f3cd1e5a1bd067413938ee640714d57ad8467e4e93999f61e2c016631f5) succeeded: two keys with no code signed it, and it added a third key.

## Reviewer notes

### Mechanism

Runtime of 1,041 bytes, unverified, no proxy slot and no DELEGATECALL. The subroutine at 0xa2 writes (hash, v+27, r, s) and runs STATICCALL(gas 0x0c00, 0x01); if it fails, ISZERO ISZERO JUMPI falls to INVALID and the call reverts. 0x9d55b53f hashes 0x1900, the wallet address, the first 0x64 calldata bytes and the call data, recovers two signatures: the first signer's storage slot (its address) must be non-zero, the second's must be 3; it then checks a wallet prefix, a nonce slot and an expiry from the first word, and CALLs (target, value, data) with all gas. 0xf063042d does the same for up to two ERC-20 transfers. The key functions 0x7065cb48, 0x173825d9 and 0x7fb372b0 require msg.sender to be the wallet, so they run only through a signed call; the fallback is STOP. At block 26,438,999 the slots of 0x843e2855 and 0x36ceb881 hold 3 and that of 0xc7d83791 holds 1; none has code. The signed path is live: keys are set, nothing pauses it, and the nonce and expiry checks are met by any fresh signed call. The last one (block 23,942,087, 2025-12-04) recovered 0x843e2855 and 0x36ceb881 and called addOwner(0xc7d83791) on the wallet itself. Under EIP-8151 a successful recovery costs 3,200 (warm) or 6,100 (cold), above 3,072, for every signer, so no call and no key change can pass.

### Checks

- Header facts: this address alone, at block 26,438,999; 17,653 addresses run this code.
- Ruled out: an update path: the dispatcher lists seven functions and stops otherwise (no owner, pause or upgrade entry point), key changes need the wallet itself as caller, the EIP-1967 slot is empty and the runtime has no DELEGATECALL.
- Ruled out: another exit: the fallback stops, and both value-moving functions go through the same 3,072-gas recovery; the wallet holds no ETH.
- Ruled out: a migration notice: the failure needs nobody to migrate; the copy's replay fails under EIP-8151 alone.
- Ruled out: value: the wallet also shows 1,226,359 on the old TEL contract 0x85e07636 and one spam airdrop voucher; TEL is not a priced token, so the held value in dollars is 0 and the board's earlier figure was this unpriced TEL.
- Ruled out: other copies: 17,653 addresses run this code; this card covers this address only.
- Every token it received has a balanceOf check; the other non-zero ones are unsolicited airdrops.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: read and confirmed by a reader of another model family (DeepSeek); the fixed 3,072 gas and the absent update path hold.
- 2026-12-11: rule #1764 (lead, #1471): balanceOf checks for every token it received; no claim changed; checked again and confirmed by another model family (DeepSeek).
