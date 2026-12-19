---
id: contract-e5385102-rotate-signer-before-migrating
format: 2
title: J2TX margin tokens stop opening and closing if the minter moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the minter moves its account to real code; the minter can add a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe5385102abb47514d7ae0f6c6233e07430638316'
  code: bytecode
  code_url: https://etherscan.io/address/0xe5385102abb47514d7ae0f6c6233e07430638316#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf0a736b4503b15ad62b03883b1e108f42a6d48e8'
value:
  usd: 630
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new minter key with addMinter and drop the old one with renounceMinter before moving the minter's
  account to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xe5385102abb47514d7ae0f6c6233e07430638316'
  has: '60018682858560405160008152'
  says: the routine that calls the ecrecover precompile (address 1) with hash, v, r, s
  for:
  - evidence-1
  - what
- id: rolemsg
  bytecode: '0xe5385102abb47514d7ae0f6c6233e07430638316'
  has: 546f6b656e206d757374206265207369676e6564206279206163636f756e742077697468206d696e74657220726f6c65
  says: the revert text 'Token must be signed by account with minter role'
  for:
  - evidence-1
- id: sigbad
  call: '0xe5385102abb47514d7ae0f6c6233e07430638316'
  data: '0x4e3e2f7a7000000019bc200000001a2a1000000000010000077eb5000002016a68e3ed28000000000000000000000000000000000000000000000000000000000000c35000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041b7c4c6775046d2b37efd56fdf70c6c68e8822f20a7ddc70b0e6bf376270e1c8f0a0065527c552eda4e25004e518877da320362ea98244fa2f7f003498e27b4e81b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf0a736b4503b15ad62b03883b1e108f42a6d48e8'
  reverts_with: Token must be signed by account with minter role
  says: the minter's 2019 signature over a changed token id recovers another account and is refused
  for:
  - evidence-1
  - what
- id: sigok
  call: '0xe5385102abb47514d7ae0f6c6233e07430638316'
  data: '0x4e3e2f7a6000000019bc200000001a2a1000000000010000077eb5000002016a68e3ed28000000000000000000000000000000000000000000000000000000000000c35000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041b7c4c6775046d2b37efd56fdf70c6c68e8822f20a7ddc70b0e6bf376270e1c8f0a0065527c552eda4e25004e518877da320362ea98244fa2f7f003498e27b4e81b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf0a736b4503b15ad62b03883b1e108f42a6d48e8'
  reverts_with: Token cannot be opened twice
  says: the minter's 2019 signature over the original request still passes the role check; only the already opened
    token stops it
  for:
  - justification
  - what
- id: no1271
  bytecode: '0xe5385102abb47514d7ae0f6c6233e07430638316'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - what
- id: no1271legacy
  bytecode: '0xe5385102abb47514d7ae0f6c6233e07430638316'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - what
- id: isminter
  call: '0xe5385102abb47514d7ae0f6c6233e07430638316'
  fn: isMinter(address)(bool)
  args:
  - '0xf0a736b4503b15ad62b03883b1e108f42a6d48e8'
  is: true
  says: 0xf0a7… holds the minter role at the block
  for:
  - action
  - evidence-2
- id: owner
  call: '0xe5385102abb47514d7ae0f6c6233e07430638316'
  fn: owner()(address)
  is: '0xf0a736b4503b15ad62b03883b1e108f42a6d48e8'
  says: the same account is the owner
  for:
  - evidence-2
- id: mincode
  code: '0xf0a736b4503b15ad62b03883b1e108f42a6d48e8'
  is: empty
  says: the minter account has no code
  for:
  - notes
- id: addminter
  call: '0xe5385102abb47514d7ae0f6c6233e07430638316'
  from: '0xf0a736b4503b15ad62b03883b1e108f42a6d48e8'
  is: 0x
  says: the minter can add another minter key
  data: '0x983b2d56000000000000000000000000000000000000000000000000000000000000dead'
  for:
  - action
  - justification
- id: addother
  call: '0xe5385102abb47514d7ae0f6c6233e07430638316'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: an account without the role cannot add a minter
  data: '0x983b2d56000000000000000000000000000000000000000000000000000000000000dead'
  for:
  - notes
- id: renounce
  call: '0xe5385102abb47514d7ae0f6c6233e07430638316'
  from: '0xf0a736b4503b15ad62b03883b1e108f42a6d48e8'
  is: 0x
  says: the minter can drop its own role
  data: '0x98650275'
  for:
  - action
- id: lasttx
  tx: '0xc7a965574e926f58564c6d5317fd8808205a11276a60fd857af5a2d95d4d5260'
  to: '0xe5385102abb47514d7ae0f6c6233e07430638316'
  ok: true
  says: the latest opening, at block 8,086,013 (2019-07-04)
  for:
  - notes
- id: counterbefore
  storage: '0xe5385102abb47514d7ae0f6c6233e07430638316'
  slot: 8
  at: 8086012
  is: '0x00000000000000000000000000000000000000000000000000000000000000ea'
  says: the guard counter every opening increments, before the latest opening
  for:
  - what
- id: counternow
  storage: '0xe5385102abb47514d7ae0f6c6233e07430638316'
  slot: 8
  is: '0x00000000000000000000000000000000000000000000000000000000000000eb'
  says: 'the counter at the block: one more, so no opening succeeded since block 8,086,013'
  for:
  - what
- id: obligations
  storage: '0xe5385102abb47514d7ae0f6c6233e07430638316'
  slot: 12
  is: '0x00000000000000000000000000000000000000000000000002aacf2ec28356e1'
  says: about 0.19 ETH of the balance is recorded as owed to token holders
  for:
  - whose
- id: withdrawmsg
  bytecode: '0xe5385102abb47514d7ae0f6c6233e07430638316'
  has: 776974686472617720616d6f756e74206d757374206265206c657373206f7220657175616c207468616e205b62616c616e6365202d206f626c69676174696f6e735d
  says: the owner withdraws only the balance above the obligations
  for:
  - whose
- id: close-ok-2019
  call: '0xe5385102abb47514d7ae0f6c6233e07430638316'
  data: '0x04fcabc670000000960b200000000af90000000000010000012511000004016b51523b4c00000000000000000000000000000000000000000000000000000000000061a80000000000000000000000000000000000000000000000000000200000000b5600000000000000000000000000000000000000000000000000007000000084380000000000000000000000000000000000000000000000000000016bb8c7980e00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004101ac4c1dbef29182747398a8c4e6190ffe65a87fe5e788e761430e27add865713d2b2c060ff3f01a8ec7a2fe07a8bdcb210eaa8ea61fb0915fdac0eeff109fa51c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x76bd48a99c8d017cebcc71c1a740bf31bdf6b8f8'
  at: 8086012
  is: 0x
  says: the July 2019 transaction (selector 0x04fcabc6, sent by the token holder) succeeds the block before it ran
  for:
  - evidence-2
- id: close-needs-minter-2019
  call: '0xe5385102abb47514d7ae0f6c6233e07430638316'
  data: '0x04fcabc671000000960b200000000af90000000000010000012511000004016b51523b4c00000000000000000000000000000000000000000000000000000000000061a80000000000000000000000000000000000000000000000000000200000000b5600000000000000000000000000000000000000000000000000007000000084380000000000000000000000000000000000000000000000000000016bb8c7980e00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004101ac4c1dbef29182747398a8c4e6190ffe65a87fe5e788e761430e27add865713d2b2c060ff3f01a8ec7a2fe07a8bdcb210eaa8ea61fb0915fdac0eeff109fa51c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x76bd48a99c8d017cebcc71c1a740bf31bdf6b8f8'
  at: 8086012
  reverts_with: Token must be signed by account with minter role
  says: the same close with one byte of the token id changed is refused by the minter-role check
  for:
  - evidence-2
  - what
- id: close-needs-minter-now
  call: '0xe5385102abb47514d7ae0f6c6233e07430638316'
  data: '0x04fcabc671000000960b200000000af90000000000010000012511000004016b51523b4c00000000000000000000000000000000000000000000000000000000000061a80000000000000000000000000000000000000000000000000000200000000b5600000000000000000000000000000000000000000000000000007000000084380000000000000000000000000000000000000000000000000000016bb8c7980e00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004101ac4c1dbef29182747398a8c4e6190ffe65a87fe5e788e761430e27add865713d2b2c060ff3f01a8ec7a2fe07a8bdcb210eaa8ea61fb0915fdac0eeff109fa51c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x76bd48a99c8d017cebcc71c1a740bf31bdf6b8f8'
  reverts_with: Token must be signed by account with minter role
  says: at the block, closing still runs through the minter-role signature check
  for:
  - what
- id: last-is-burn
  logs: '0xe5385102abb47514d7ae0f6c6233e07430638316'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000076bd48a99c8d017cebcc71c1a740bf31bdf6b8f8'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 8086013
  to: 8086013
  count: 1
  says: 'the July 2019 transaction burns the holder''s token (Transfer to zero): it closes a token, it does not
    open one'
  for:
  - evidence-2
  - what
- id: holder-token
  call: '0xe5385102abb47514d7ae0f6c6233e07430638316'
  fn: balanceOf(address)(uint256)
  args:
  - '0x76bd48a99c8d017cebcc71c1a740bf31bdf6b8f8'
  is: 1
  says: that holder still holds an open token
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e5385102, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: tx 0xc7a9… is the latest closing (0x04fcabc6 burns the holder''s token and pays out
    0.044 ETH), not an opening; link it as the latest closing; title: closing also needs the minter''s signature;
    say margin tokens can neither open nor close (holders cannot be paid out) if the minter moves to real code;
    what-1: true but incomplete; add that closing a token, which pays the holder its margin, needs the same minter
    signature; impact: funds-locked, not liveness: the ~0.19 ETH owed to holders  (the card was edited after this
    answer)'
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified J2TX margin-token contract (read from the bytecode): tokens open and close only
    on an ECDSA signature by a minter-role account (''Token must be signed by account with minter role''; no ERC-1271),
    and closing is how holders get paid. A minter that takes real code stops both: a migration notice (PQ-17), re-rated
    from the old LOW to INFORMATIONAL. The refuter objected that the cited July 2019 transaction is a close, not
    an opening, that closing needs the same signature, and that the impact should be funds-locked, since about 0.19
    ETH owed to a holder with an open token leaves only through a signed close. The reader agreed on the first two
    and rewrote the title, What happens, the second Evidence bullet and the notes with the refuter''s checks. Impact
    stays liveness: addMinter checks only the caller, so even a minter that migrated unprepared can still name a
    new ECDSA minter by a direct call and closes resume. Dormant: the guard counter both functions increment is
    unchanged since July 2019. A candidate: unverified code.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Open/close revert unless ecrecover gives a minter (sigbad, close-needs-minter-now); no ERC-1271; minter EOA can addMinter/renounce; 2019 close paid holder"
  claims: "d71d21105fcf5e783396913cd562a02a2c6ee9d9e4cb9f2bedca54dda7a53b40"
related: []
---

## What happens

It opens and closes margin tokens only on an ECDSA signature by a minter-role account; closing is how holders get paid. If the minter takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. No token has opened since July 2019; one holder still has one open.

## Evidence

- The [bytecode](https://etherscan.io/address/0xe5385102abb47514d7ae0f6c6233e07430638316#code) recovers the signer with ecrecover and reverts "Token must be signed by account with minter role" otherwise.
- [A close](https://etherscan.io/tx/0xc7a965574e926f58564c6d5317fd8808205a11276a60fd857af5a2d95d4d5260) in July 2019 paid its holder on the minter's signature; the owner holds the minter role.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and a decompiler. The opening function 0x4e3e2f7a (payable) and the closing function 0x04fcabc6 (which burns the holder's token, pays its margin and also asks an owner-set contract for it) hash the token id and parameters, recover the signer with an OpenZeppelin-style ECDSA routine (the ecrecover precompile, all remaining gas), and require isMinter(recovered), else revert 'Token must be signed by account with minter role'. A token id can be opened once. The minter set is a role mapping: any minter can addMinter, and a minter can renounceMinter. At the block the owner's account 0xf0a7… holds the role, is an EOA and is also the owner (withdraw, settlement, the margin source setter, transferOwnership). The guard counter in slot 8 that both increment moved from 0xea to 0xeb at block 8,086,013 and is still 0xeb at the pinned block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: neither ERC-1271 selector is in the bytecode, and the recovered address goes straight to the role check.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (GAS then STATICCALL).
- Ruled out: a direct path: no function opens a token without a minter signature; the owner's other functions settle or withdraw, a different act.
- Ruled out: a signature re-checked later: the minter's signature is checked in the same call that opens the token.
- Ruled out: the key unset or a contract: isMinter of 0xf0a7… is true and that account has no code; the minter's 2019 signature still passes the role check today and fails only because that token is already open.
- Ruled out: the owner role: transferOwnership can replace it; withdraw pays the owner with a 2,300-gas transfer, so an owner moving to real code would need code that accepts it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
