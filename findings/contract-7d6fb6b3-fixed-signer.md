---
id: contract-7d6fb6b3-fixed-signer
format: 2
title: BallerX reward claims stop if the fixed claim-signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose their reward claim and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d6fb6b38cbb6b893a49984caebe4e7441592ede'
  code: decompiled
  code_url: code/0x3f6998e024b16640da58c1ec77a890c5dc04402679f3e6cd45726ddcb1d98d4f.sol
  copies: 1
  admin: '0x56fb7a0030d8987c9ea46adfe51fa717ced4102a'
value:
  usd: 1923
  whose: operator
  basis: held
activity:
  txs_90d: 3
impact: liveness
unfixed: third-party
action: Keep signing key 0x88b9…6132 out of real code while claims are wanted; no function can replace it.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x7d6fb6b38cbb6b893a49984caebe4e7441592ede'
  has: 63ba2cb23714610b43
  says: claimTokens (0xba2cb237) is in the dispatcher
  for:
  - action
  - what
- id: signer
  storage: '0x7d6fb6b38cbb6b893a49984caebe4e7441592ede'
  slot: '0x11'
  is: '0x000000000000000088b93a33ad07fe970eb3e1b415423b840dd2613201010101'
  says: slot 0x11 packs claimEnabled and the signer address 0x88b9…6132
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: signernonce
  nonce: '0x88b93a33ad07fe970eb3e1b415423b840dd26132'
  is: 0
  says: the signing key has never sent a transaction (still an EOA, no code)
  for:
  - action
- id: claimon
  call: '0x7d6fb6b38cbb6b893a49984caebe4e7441592ede'
  fn: claimEnabled()(bool)
  is: 'true'
  says: claims are enabled at the block
  for:
  - what
- id: sigcheck
  bytecode: '0x7d6fb6b38cbb6b893a49984caebe4e7441592ede'
  has: 01526011602482015270496e76616c6964205369676e617475726560781b60448201526064
  says: the claim reverts with 'Invalid Signature' when the recovered address does not match
  for:
  - evidence-1
  - what
- id: owner
  call: '0x7d6fb6b38cbb6b893a49984caebe4e7441592ede'
  fn: owner()(address)
  is: '0x56fb7a0030d8987c9ea46adfe51fa717ced4102a'
  says: the owner is 0x56fb…4102a
  for:
  - whose
- id: ownerbal
  call: '0x7d6fb6b38cbb6b893a49984caebe4e7441592ede'
  fn: balanceOf(address)(uint256)
  args:
  - '0x56fb7a0030d8987c9ea46adfe51fa717ced4102a'
  is: '882252105146289966'
  says: the owner holds 0.88 tokens of its own, outside the claim path
  for:
  - justification
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7d6fb6b38cbb6b893a49984caebe4e7441592ede'
  is: '1065418355820172922'
  says: the contract holds 1.0654 ETH
  for:
  - what
- id: mkt
  call: '0x7d6fb6b38cbb6b893a49984caebe4e7441592ede'
  fn: marketingBalance()(uint256)
  is: '394204791653463885'
  says: 0.394 ETH booked for marketing
  for:
  - notes
- id: dev
  call: '0x7d6fb6b38cbb6b893a49984caebe4e7441592ede'
  fn: developmentBalance()(uint256)
  is: '575325912142893249'
  says: 0.575 ETH booked for development
  for:
  - notes
- id: cha
  call: '0x7d6fb6b38cbb6b893a49984caebe4e7441592ede'
  fn: charityBalance()(uint256)
  is: '95887652023815532'
  says: 0.096 ETH booked for charity
  for:
  - notes
- id: teamwd
  call: '0x7d6fb6b38cbb6b893a49984caebe4e7441592ede'
  data: '0x7f919373'
  from: '0x6cd54c45a3b37196316f5e7527ef428c4c989085'
  is: 0x
  says: the team address withdraws the marketing ETH to itself without a signature
  for:
  - justification
  - what
- id: devwd
  call: '0x7d6fb6b38cbb6b893a49984caebe4e7441592ede'
  data: '0xfaf0a26f'
  from: '0x6cd54c45a3b37196316f5e7527ef428c4c989085'
  is: 0x
  says: development ETH goes to the fixed wallet 0xcecb…089f unsigned
  for:
  - justification
  - what
- id: chawd
  call: '0x7d6fb6b38cbb6b893a49984caebe4e7441592ede'
  data: '0x2cb88ba4'
  from: '0x6cd54c45a3b37196316f5e7527ef428c4c989085'
  is: 0x
  says: charity ETH goes to the fixed wallet 0xbd78…c9f7b unsigned
  for:
  - justification
  - what
- id: notteam
  call: '0x7d6fb6b38cbb6b893a49984caebe4e7441592ede'
  data: '0x7f919373'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Caller not in Team
  says: another address cannot withdraw
  for:
  - notes
- id: no1271
  selector: '0x7d6fb6b38cbb6b893a49984caebe4e7441592ede'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call in the code
  for:
  - what
- id: no1271b
  selector: '0x7d6fb6b38cbb6b893a49984caebe4e7441592ede'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor the legacy ERC-1271 selector
  for:
  - what
- id: "who-sends"
  tx: "0xd8ece91efe174b91a541b0ebb9030724be439f1d274493d1cb12275d00b00219"
  to: "0x7d6fb6b38cbb6b893a49984caebe4e7441592ede"
  ok: true
  says: "a claimant, not the signer, sent this claim, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-7d6fb6b3-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified BallerX: claimTokens pays reward claims from the owner''s token balance on the fixed
    signer''s signature; the owner moves its own tokens directly, and the 1.0654 ETH (marketing, development, charity)
    goes unsigned to the team''s wallets: liveness. Re-rated MEDIUM to INFORMATIONAL, PQ-17. The first refuter''s
    objection (ETH, not BNB; recipients) was applied by the author; a second round agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants send the key's signature and lose the reward; slot 0x11 has no setter; a claimant sent the cited claim; they cannot make the key vouch"
  claims: "20ace6021952adfafd01d812a76321ad06c1472f04cd9bdcc3f3d9ea6125c4aa"
related: []
---

## What happens

BallerX pays reward claims from the owner's balance only on a signature from the key fixed in slot 0x11, with no setter. If its account takes real code, claimants lose their claims and cannot make it vouch; an EIP-7702 delegation still works. The 1.07 ETH held moves unsigned to the team's wallets.

## Evidence

- [The token's code](https://etherscan.io/address/0x7d6fb6b38cbb6b893a49984caebe4e7441592ede#code) requires the recovered address to equal the stored signer, 'Invalid Signature' otherwise.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and decompiler. claimTokens 0xba2cb237(address,uint256,uint256,bytes) requires claimEnabled (the low byte of slot 0x11, true at the block), recovers a 65-byte signature with ecrecover and requires it to equal the address packed into slot 0x11 (0x88b93a33ad07fe970eb3e1b415423b840dd26132), then enforces a per-claimant cooldown and a per-claim-id replay guard before releasing from the owner's (store_n, slot 0x00) token balance. The decompiled source never assigns store_f (slot 0x11): no function can replace the signer. The owner is 0x56fb7a0030d8987c9ea46adfe51fa717ced4102a (a live account), holding 0.88 tokens itself and movable by an ordinary transfer, unrelated to the claim path. The contract holds 1.0654 ETH, booked in three named balances (marketing, development, charity; slots 0x18-0x1a, summing to the held balance less 256 wei); each TeamWithdraw*BNB function requires the caller to be the team address 0x6cd54c45a3b37196316f5e7527ef428c4c989085 (or the owner), not the signer, and sends its booked ETH unsigned to the marketing wallet (the team address itself, 0x6cd5…9085), the development wallet (0xcecb75f40a62eac754f772a4b1e1ef826c4f089f) and the charity wallet (0xbd78bb5c978d072de28ec898e704231b897c9f7b) respectively, none of them the owner. Amended text: claimants send the key's signature and lose their reward claim when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector is in the code.
- Ruled out: a signed voucher the claimant holds that the operator cannot take back: each claim's signature is checked in the same call that pays it, and the owner can still move its own token balance and the team can send the ETH to its wallets without this signature, so it is a notice, not a rated finding.
- Ruled out: a way to replace the signer: the decompiled source has no assignment to slot 0x11 anywhere.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
