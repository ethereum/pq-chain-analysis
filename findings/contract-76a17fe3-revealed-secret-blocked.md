---
id: contract-76a17fe3-revealed-secret-blocked
format: 2
title: Whoever sees a revealed swap secret can block this router's claim
status: confirmed
severity: CRITICAL
justification: A blocked claim leaves the deposit to its owner's refund after the deadline, and nothing can change
  the router.
category: voided-by-migration
pattern: PQ-35
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x76a17fe3ed1de2363dc207e8ed836082eef8b978'
  code: bytecode
  code_url: https://etherscan.io/address/0x76a17fe3ed1de2363dc207e8ed836082eef8b978#code
  copies: 1
value:
  usd: 6
  whose: users
  basis: held
activity:
  txs_90d: 21
impact: funds-loss
action: Stop new swaps on this router before EIP-8151 activates, and check claim and refund secrets without ecrecover
  in a new one.
evidence_level: bytecode
checks:
- id: claim-tx
  tx: '0x40037a3c9ed053444fea415ddc13fe8d2e871994798ccc4bccb597d42d087bb3'
  to: '0x76a17fe3ed1de2363dc207e8ed836082eef8b978'
  ok: true
  says: a real claim through 0xc0c0c187 of 2026-11-09 succeeded
  for:
  - evidence-1
  - what
- id: secret-is-key
  call: '0x76a17fe3ed1de2363dc207e8ed836082eef8b978'
  fn: mulVerify(uint256,uint256)(bool)
  args:
  - '0x0f8069d965b0c204a9186a5275a57f38cbfb6a4c41957e21e7040773c00fa532'
  - '0x9364a8540d238473e6542ba5909f68deef7941b540e72460a87a8f40e9e96f4d'
  is: true
  says: the router's own mulVerify says that claim's secret is the key of 0x909f68de, the address its claim commitment
    names
  for:
  - evidence-1
  - what
- id: claim-paid
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000839557566b8f9b12386df9de41422f6f6264ce49'
  - '0x0000000000000000000000008b92dda2944d8963ff1cf44caba5c033b1a97ebd'
  from: 26377931
  to: 26377931
  count: 1
  says: that claim moved USDT from the swap's vault 0x83955756 to the claimant 0x8b92dda2
  for:
  - evidence-1
  - what
  - whose
- id: key-empty
  code: '0x909f68deef7941b540e72460a87a8f40e9e96f4d'
  is: empty
  says: the secret's address holds no code, so whoever has the secret can still give it code
  for:
  - justification
  - what
- id: vault-creator
  storage: '0x839557566b8f9b12386df9de41422f6f6264ce49'
  slot: '0x0'
  is: '0x00000000000000000000000076a17fe3ed1de2363dc207e8ed836082eef8b978'
  says: the vault's creator, the only caller its transfer accepts, is the router
  for:
  - justification
- id: vault-owner
  storage: '0x839557566b8f9b12386df9de41422f6f6264ce49'
  slot: '0x1'
  is: '0x0000000000000000000000001eceb9044cef36db8678444db54068a389f587a6'
  says: the vault records the swap's owner 0x1eceb904, the account whose deposit it held
  for:
  - whose
- id: refund-tx
  tx: '0xcd7ae3e8c66c5a13ce55f8b0c238bfb478c96e4130afd01b67b35424a9181efc'
  to: '0x76a17fe3ed1de2363dc207e8ed836082eef8b978'
  ok: true
  says: a real refund (0x29a3fd95) of 2026-01-20, sent by the swap's owner, succeeded
  for:
  - evidence-2
  - justification
  - what
- id: refund-log
  logs: '0x76a17fe3ed1de2363dc207e8ed836082eef8b978'
  topic: '0x007c875846b687732a7579c19bb1dade66cd14e9f4f809565e2b2b5e76c72b4f'
  from: 24279412
  to: 24279412
  count: 1
  says: that refund emitted the router's refund event
  for:
  - evidence-2
  - justification
  - what
- id: claim-sel
  bytecode: '0x76a17fe3ed1de2363dc207e8ed836082eef8b978'
  has: 63c0c0c187
  says: the claim selector 0xc0c0c187 is dispatched in the runtime code
  for:
  - notes
- id: ecrec-gx
  bytecode: '0x76a17fe3ed1de2363dc207e8ed836082eef8b978'
  has: 60015f601b7f79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798
  says: the recovery call is set up with precompile 1, hash 0, v 27 and r the secp256k1 generator's x
  for:
  - evidence-3
  - justification
  - what
- id: ecrec-mulmod
  bytecode: '0x76a17fe3ed1de2363dc207e8ed836082eef8b978'
  has: 7f79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817988909
  says: s is the generator's x times the revealed value modulo the group order
  for:
  - evidence-3
  - what
- id: no-proxy
  storage: '0x76a17fe3ed1de2363dc207e8ed836082eef8b978'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x76a17fe3ed1de2363dc207e8ed836082eef8b978'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
  - justification
- id: no-upgrade-call
  selector: '0x76a17fe3ed1de2363dc207e8ed836082eef8b978'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - action
  - justification
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-15, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'moved: An unverified swap router with one vault per swap: claim 0xc0c0c187 checks a revealed secret with
    ecrecover(0, 27, gx, secret*gx) against a committed address (its mulVerify confirms the real claim''s secret),
    so whoever sees the secret first can give that address real code and the claim fails for good. Moved from PQ-19
    to PQ-35, rated CRITICAL: the claimant and the swap''s owner are different users, a blocked claim leaves the
    deposit to the owner''s refund after the deadline (simulated on block 26,542,268), and nothing can change the
    router. The author left severity, whose and action open; the refuter was unsure about an owner-gated delegatecall
    and the vault. Resolved by the reader: that delegatecall and setOwner are in the vault''s code, which the router
    creates; the vault''s transfer accepts only its creator, the router (slot 0), and slot 1 only records the swap''s
    owner, so nothing pays the claimant without the secret, and the router has no owner or upgrade function. Fix:
    stop new swaps on this router and check claim and refund secrets without ecrecover in a new one. Reader''s corrections:
    severity, impact, whose users and action filled; checks for the secret, the vault''s creator and owner, the
    claim''s payment, a real refund and no upgrade path added.'
- who: "reader-15"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode has ecrecover(0,27,Gx,Gx*secret) vs commitment; mulVerify shows claim 0x40037a3c's secret is the key of empty 0x909f68de, vault paid; refund tx works; no upgrade path"
  claims: "8ce9cf27b547096b8829e84a5f86cbaba71b45912f3ea66c0d26038a3f0d392a"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The secret is checked as a key through ecrecover against a committed address (the generator and key checks); whoever gives that address code first gains from the failed reveal and will not vouch, and the empty answer comes from code, not gas. The rating is unchanged."
  claims: "b0c90a1bf76b651f6fc6cac98264079a0f32ac58f73874849c740909a4acafa3"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Real claim paid the claimant from its vault after the router's ecrecover(0,27,Gx,secret*Gx) matched the commitment, the key's address is empty, and no upgrade path exists: every claim checks out."
  claims: "f659d6953263e21292a3256bb60b3f62162fd48e5f2715b6707b763a6f79450e"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Real claim 0x40037a3c paid the claimant from its vault after ecrecover(0,27,Gx,secret*Gx) matched the commitment; the key's address is empty, refund works, no upgrade path."
  claims: "0bfeca5e033ca56410b8e99880d04a2672246a872539b32a9d60af7acec6bb9a"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settled: a real claim paid the claimant from its vault after ecrecover(0,27,Gx,s*Gx) matched the commitment, the key's address is empty, the refund returns the deposit, no upgrade path."
  claims: "aa04f11baabb81e057a069184ba524fadb64da40651a3a452c9a4fb4c1bf35d3"
- who: "siriusthemaster:reader-5441, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL holds: the runnable checks pass; the claim checks the revealed secret by ecrecover, so code at that address blocks the claim."
  claims: "aa04f11baabb81e057a069184ba524fadb64da40651a3a452c9a4fb4c1bf35d3"
related: []
---

## What happens

Swaps pay the claimant from a vault when it reveals a secret key, checked with ecrecover. Whoever sees the secret first can give its address code: the claim fails and the deposit returns to its owner. No amendment helps: who gave it code gains, and code, not gas, empties the answer.

## Evidence

- [A real claim](https://etherscan.io/tx/0x40037a3c9ed053444fea415ddc13fe8d2e871994798ccc4bccb597d42d087bb3) reveals the key of its committed address and is paid from the swap's vault.
- [A real refund](https://etherscan.io/tx/0xcd7ae3e8c66c5a13ce55f8b0c238bfb478c96e4130afd01b67b35424a9181efc) by a swap's owner succeeded and emitted the router's refund event.
- The [bytecode](https://etherscan.io/address/0x76a17fe3ed1de2363dc207e8ed836082eef8b978#code) calls recovery with hash 0, v 27, r the generator's x and s the secret times x.

## Reviewer notes

### Mechanism

Unverified bytecode. Claim 0xc0c0c187 takes a swap (owner, claimant, claim and refund commitments whose low 20 bytes are addresses, two timestamps, token, vault, amount, nonce) and a secret; it requires the caller to be the claimant (0x1382), checks the stored state and the second timestamp (0x14f4-0x1599), and the helper at 0x1283 staticcalls 0x01 with hash 0, v 27, r = Gx and s = mulmod(Gx, secret, n), compared with the commitment (0x1378). In claim 0x40037a3c (2026-11-09) the recovered address 0x909f68de is the commitment, the secret is logged, and the vault 0x83955756 pays the claimant 0x8b92dda2. Each vault is created by the router (bytes 8,655-9,902 of its code are the vault's creation code): its transfer (0xbeabacc8) is callable only by its creator, the router (caller compared with slot 0 at offsets 427-504 of the vault's code), and delegatecalls a fixed library for the token transfer; slot 1 holds the swap's owner, shown only. Calls simulated by the reader on the state before a claim of 2026-12-02 (block 26,542,268) with a time override: a claim after the second timestamp reverts 0xe13b638b; the owner's refund after it reaches only the secret check (0xabab6bd7, InvalidSecret), and reverts 0x4ae064c4 between the two timestamps. So a blocked claim leaves the deposit to the owner's refund. Under EIP-7851 whoever learns the claim secret before the claim lands (the owner, the mempool, a builder) can give its address real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch on the recovered address: the helper compares the precompile's result directly (0x134a-0x1378).
- Ruled out: a plain signature by a key holder: the recovered key is the revealed scalar itself, so this is not a signed shortcut and not a migration notice.
- Ruled out: another way to pay the claimant or an admin path: the router's own functions are 0x5e7dcee0, 0xb32d1b4f (mulVerify), 0xc0c0c187 (claim), 0xf480b7af, 0x02869794, 0x28c9b05e, 0x29a3fd95 (refund) and 0x3391a69b; it has no owner function, and its one DELEGATECALL (offset 9,343) lies in the vault's code, which only the router can call; the router calls the vault's setOwner (offset 4,213) only to record the swap's owner.
- Ruled out: an update path: no EIP-1967 implementation slot, no upgradeTo or upgradeToAndCall.
- Ruled out: parties: the claimant 0x8b92dda2 and the swap's owner 0x1eceb904 are neither the router's deployer (0xf0197a25) nor funded by one another (Blockscout).

- Not established: what the claimant delivers in return (off this contract); the two commitments suggest a swap with another chain's key.
- Not established: who runs this router (project): the code is unverified and no clean check names a team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
