---
id: statechannel-dff7fd4e-signature-rechecked
format: 2
title: Server loses player-signed losses if a player's key takes real code
status: confirmed
severity: MEDIUM
justification: 'No update path, and only the operator''s own winnings are at stake: a player key moving to code
  voids its signed losses.'
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  name: StateChannel
  code: verified
  code_url: https://etherscan.io/address/0xdff7fd4e290b2a033e788ab21adccd3b3df31674#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 52
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
evidence_level: source
checks:
- id: recover
  source: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  file: StateChannel.sol
  line: 620
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery goes to the ecrecover precompile with all gas
  for:
  - evidence-1
  - what
- id: srvsig
  source: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  file: StateChannel.sol
  lines:
  - 1221
  - 1222
  has: return (addr == _signer);
  says: the server signature must recover to the session's stored server key
  for:
  - evidence-1
  - what
- id: plsig
  source: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  file: StateChannel.sol
  lines:
  - 1209
  - 1210
  has: return playerPublicKeyToPlayerAddress[addr] == playerAddr;
  says: the player signature must recover to a key registered to the player
  for:
  - evidence-1
  - justification
  - what
- id: seq0
  source: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  file: StateChannel.sol
  line: 1238
  has: require(bet == 0);
  says: a player close with seq 0 takes no signature and zero bet
  for:
  - what
- id: srvzero
  source: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  file: StateChannel.sol
  line: 1314
  has: cannot close before player
  says: the server's seq 0 close needs no signature after the player closed
  for:
  - what
- id: timeout
  call: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  fn: getCounterCloseTimeout()(uint32)
  is: 604800
  says: the counter-close timeout is 7 days
  for:
  - what
- id: selfbatch
  source: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  file: StateChannel.sol
  line: 961
  has: address to = address(this);
  says: the owner's batch only calls this contract itself
  for:
  - justification
- id: paymin
  source: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  file: StateChannel.sol
  line: 1391
  has: uint128 payAmount = min(serverBalances[session.serverPublicKey], session.win - session.bet);
  says: a player's win is paid only up to the server's balance
  for:
  - whose
- id: withdraw
  source: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  file: StateChannel.sol
  line: 1462
  has: serverBalances[serverPublicKey] -= amount;
  says: the server withdraws its balance at will
  for:
  - justification
  - whose
- id: pkey
  source: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  file: StateChannel.sol
  line: 1166
  has: playerPublicKeyToPlayerAddress[playerPublicKey] = msg.sender;
  says: player keys are only added
  for:
  - justification
  - what
- id: open-6306004b
  call: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  data: '0x00f4d7ac0000000000000000000000006306004b4cf010f961107648bc7da6b827f7aee000000000000000000000000086f573f16b7b15a161d4e3ce832c39ad51c6123700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000320000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000009b2eba83ca0000000000000000000000000000000000000000000000000000009b2eba83ca0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000000000000006848763b00000000000000000000000000000000000000000000000000000000683f3bbb00000000000000000000000000000000000000000000000000000000683f3bbbe1589ec54d998b462ff2828882b2f813da402af746b16f3c849a3fe0733b9feb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000086f573f16b7b15a161d4e3ce832c39ad51c612370000000000000000000000006306004b4cf010f961107648bc7da6b827f7aee000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: player 0x6306004b has one OPEN session with server key 0x86f573f1, holding 0.00273 ETH at seq 0
  for:
  - notes
- id: open-b129ca27
  call: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  data: '0x00f4d7ac000000000000000000000000b129ca270f1f032face0a7def94f58d488c9085f00000000000000000000000086f573f16b7b15a161d4e3ce832c39ad51c6123700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000320000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000004bbe6d529c8000000000000000000000000000000000000000000000000000005bb20ee9a720000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000038d7ea4c6800000000000000000000000000000000000000000000000000000000000679f74c200000000000000000000000000000000000000000000000000000000679448b70000000000000000000000000000000000000000000000000000000067944d37869502cef8a105627f9307289a63925e8ec243565243eb914548a673498be619000000000000000000000000000000000000000000000000000000000000000000000000000000000000000086f573f16b7b15a161d4e3ce832c39ad51c61237000000000000000000000000b129ca270f1f032face0a7def94f58d488c9085f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: player 0xb129ca27 has one OPEN session with server key 0x86f573f1, holding 0.02581 ETH at seq 0
  for:
  - notes
- id: server-bal
  call: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  fn: getServerBalance(address)(uint256)
  args:
  - '0x86f573f16b7b15a161d4e3ce832c39ad51c61237'
  is: '0'
  says: that server key holds no balance of its own in the contract
  for:
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dff7fd4e-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: severity/justification: MEDIUM, only the server operator''s own winnings are newly at stake (player-key
    migration voids the losses it holds); what-2/title: the server-key half is not a migration effect; the server
    can already drain the balance that pays a player''s win; whose: operator; the card should also state the contract
    is dormant (the card was edited after this answer)'
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'moved: Moved to signature-rechecked (PQ-15), MEDIUM: this payment channel settles a session from a balance
    both the player''s key and the server''s key signed, checked on chain at close; player keys can only be added.
    If a player''s key moves to real code, the losses it signed, which the server holds, stop counting and the session
    closes at the deposit: the operator''s own winnings, with no update path (MEDIUM). The author had rated it CRITICAL
    for both sides; the refuter showed the server-key side is no migration effect (a player''s win is paid only
    from the server''s balance, which the server can withdraw at will), and the card now says so, with whose = operator.
    Its call to describe the contract as dormant was declined: no check at the block backs it.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines confirm the server needs a player signature recovered by ecrecover to close with a signed seq>0, the player cannot void it without migrating, and a seq-0 close ends at the deposit. PQ-15 and MEDIUM (no update path, operator money only) follow the rules."
  claims: "7c5cd15c026a0a2c4dd03af2827464bd75ed2edaae7eae64a8efb162a150578d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: "tools/verify_card.py, another model, from --prepare: Source re-read at 26,438,999: both close paths recover the player key and server key with ECDSA; a migrated player key voids the losses it signed, which the server holds (operator's own money: MEDIUM). Question answered: two OPEN sessions hold all 0.02854 ETH, server balance 0."
  claims: "4e65bc3b0a5328fcb63a9cc0ef4fc42db9cdc1636de1cb221d47117a3b759303"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both close paths compare ecrecover results with the session's keys (StateChannel.sol:620,1209-1210,1221-1222); only the player key's code could vouch, which the server cannot force"
  claims: "9e0f3e02e9d2556c6ba1c2a09e36b4e9fc097754bc960d6f7fd664ec336a20ab"
related: []
---

## What happens

This payment channel's sessions settle from a balance both keys signed off chain. If the player's key moves to real code, the losses it signed stop counting and the session closes at the deposit after a 7-day timeout. Only the key's own code could vouch, which the server cannot make it do.

## Evidence

- [playerClosesSession and serverClosesSession](https://etherscan.io/address/0xdff7fd4e290b2a033e788ab21adccd3b3df31674#code) recover both signatures on the balance with ECDSA and compare them with the session's stored keys.

## Reviewer notes

### Mechanism

Both close functions (lines 1229-1340) check the signed hash of (session, balance, seq) against the server key stored in the session (_verifySignature, line 1221-1222) and the player key registered to the player (_verifyPlayerSignature, line 1209-1210), via OpenZeppelin ECDSA, whose tryRecover calls ecrecover with all gas (line 620). A player may close with seq 0 and no signatures (line 1238), and the server may then close the same session with seq 0 and no signatures (line 1314-1315), or the player ends it after the counter-close timeout (line 1280; 604,800 seconds at the block). A player key that cannot sign any more therefore leaves the session at its deposit, and the losses the player signed, which the server holds, are lost to the operator. The server-key side is not a migration effect: a player's win is paid only up to the server's balance (line 1391), which the server can withdraw at any time (line 1462). Player keys are only ever added (line 1166). The owner's batch only calls this contract itself (line 961), and nothing replaces a session's keys.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Open sessions: two players hold an OPEN ETH session with server key 0x86f573f1, at seq 0 with 0.00273 and 0.02581 ETH; that server key's own balance is 0.
- Ruled out: an ERC-1271 path for keys with code: the recovery compares the recovered address directly (lines 1209-1210, 1221-1222).
- Ruled out: a fixed gas amount: ecrecover is called as a builtin with all gas (line 620).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
