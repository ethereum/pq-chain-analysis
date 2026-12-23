---
id: contract-888887e2-rotate-signer-before-migrating
format: 2
title: 'TLM token: replace a teleport oracle before its account takes real code'
status: candidate
severity: INFORMATIONAL
justification: Claims need three registered oracles; one that takes real code stops counting, and the owner can
  replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  code: decompiled
  code_url: code/0x7fc8d0e427dfd3b49d213bc6e85edbeb43a27c99f41c3d247e163217f48c4bc1.sol
  copies: 2
  family: 6312e4721c06f91aabd35fbe182dcc9e
  upgradeable: 'no'
  admin: '0x0c09eea3c94c5e6f552fc7a9019e32ebfb9e8815'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Register a replacement oracle with regOracle before any oracle's account takes real code.
evidence_level: bytecode
checks:
- id: claim-tx
  tx: '0xd39b01f8ab88ab90351dd6e59f513cc11a86ecc6255d894921eacf3cd4c59baf'
  to: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  ok: true
  says: a claim on this address succeeded at block 11,897,315
  for:
  - evidence-1
- id: claimed-log
  logs: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  topic: '0xf20fc6923b8057dd0c3b606483fcaa038229bb36ebc35a0040e3eaa39cf97b17'
  from: 11897315
  to: 11897315
  count: 1
  has: 000000000000000000000000000000000000000000000000000002ba7def3000
  says: that claim emitted one Claimed event, and it carries 300 million TLM in its amount field
  for:
  - evidence-1
- id: supply
  call: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  fn: _totalSupply()(uint256)
  is: 10000000000000
  says: the fixed supply is 1 billion TLM at 4 decimals
  for:
  - notes
- id: reserve
  call: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 7000000000000
  says: the zero-address reserve still holds 700 million TLM for claims
  for:
  - evidence-1
  - what
- id: owner-balance
  call: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0C09eeA3C94c5E6F552FC7a9019e32eBfb9e8815'
  is: 3000000000000
  says: the owner holds all 300 million TLM minted so far
  for:
  - evidence-1
- id: self-balance
  call: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  fn: balanceOf(address)(uint256)
  args:
  - '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  is: 0
  says: the contract's own token balance is zero, so its owner sweep has nothing to take
  for:
  - notes
- id: symbol
  call: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  fn: symbol()(string)
  is: TLM
  says: the token's symbol is TLM
  for:
  - what
- id: oracle-1-code
  code: '0xbeef01efe6296ff20c8c4e00a184d50929a816f6'
  is: empty
  says: the first oracle is an account without code
  for:
  - notes
- id: oracle-2-code
  code: '0xc5b629958540a0342b28d74d19d37a9e9e3c74e3'
  is: empty
  says: the second oracle is an account without code
  for:
  - notes
- id: oracle-3-code
  code: '0xbeef0171c52d2f7c8cb59ae5fc9865ef4b9242a7'
  is: empty
  says: the third oracle is an account without code
  for:
  - notes
- id: threshold
  call: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  data: '0x42cde4e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the threshold a claim must reach is 3
  for:
  - evidence-2
  - justification
  - what
- id: chain
  call: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  data: '0xe3d29c5d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the chain id a claim's data must name is 1
  for:
  - notes
- id: oracle-1
  call: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  fn: oracles(address)(bool)
  args:
  - '0xbeef01efe6296ff20c8c4e00a184d50929a816f6'
  is: true
  says: 0xbeef01ef… is a registered oracle at the block
  for:
  - what
- id: oracle-2
  call: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  fn: oracles(address)(bool)
  args:
  - '0xc5b629958540a0342b28d74d19d37a9e9e3c74e3'
  is: true
  says: 0xc5b62995… is a registered oracle at the block
  for:
  - what
- id: oracle-3
  call: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  fn: oracles(address)(bool)
  args:
  - '0xbeef0171c52d2f7c8cb59ae5fc9865ef4b9242a7'
  is: true
  says: 0xbeef0171… is a registered oracle at the block
  for:
  - what
- id: not-oracle
  call: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  data: '0x6426d53d000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000455a5a5a5a5a5a5a5a870ffd6a010000000000000040420f000000000004544c4d000000000111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041fb224fc450d62cfbdf92d7ac9ec530b784bd370e5559659a4145547a20e4340e54fcc89e3a1ca956445bc4ec54e8b5d654690a5d43d968b11636cf8cfbbcb0d01c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041729eb8e5410395a8e10ef4c1614733d1842ca832b031bea21e2d639713a9ad862fdd14ad1f4cec8c233682a22d44332deb96746154cc65b241c45b6fc9e597761b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7bb7683d37f8ea3837f1d014da84fc82c2f679dd1fc900971d88e07aa85ec926e5e9f9a0c54233ef0bf3b0ebbc0c06854c5b322307aba18fcc15e5191ab7f5f1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Not enough valid signatures provided
  says: three signatures from accounts outside the oracle set are refused, so the recovered address is compared
    with that set
  for:
  - evidence-2
  - justification
  - what
- id: two-not-enough
  call: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  data: '0x6426d53d000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000455a5a5a5a5a5a5a5a870ffd6a010000000000000040420f000000000004544c4d000000000111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041fb224fc450d62cfbdf92d7ac9ec530b784bd370e5559659a4145547a20e4340e54fcc89e3a1ca956445bc4ec54e8b5d654690a5d43d968b11636cf8cfbbcb0d01c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041729eb8e5410395a8e10ef4c1614733d1842ca832b031bea21e2d639713a9ad862fdd14ad1f4cec8c233682a22d44332deb96746154cc65b241c45b6fc9e597761b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x888887e2d0e716ba1ecf857fe0f2a49125655288':
      stateDiff:
        '0x8790c3214e827aff5791142cef58005e820af178c6a72561557a8a28621a0977': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x96042d6ae635435865132c8e3997f535d694e30b22299f6e641d48b8395f0e99': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Not enough valid signatures provided
  says: 'with two of the signers registered as oracles (a stubbed state) the same call still fails: two are not
    enough'
  for:
  - evidence-2
- id: three-enough
  call: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  data: '0x6426d53d000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000455a5a5a5a5a5a5a5a870ffd6a010000000000000040420f000000000004544c4d000000000111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041fb224fc450d62cfbdf92d7ac9ec530b784bd370e5559659a4145547a20e4340e54fcc89e3a1ca956445bc4ec54e8b5d654690a5d43d968b11636cf8cfbbcb0d01c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041729eb8e5410395a8e10ef4c1614733d1842ca832b031bea21e2d639713a9ad862fdd14ad1f4cec8c233682a22d44332deb96746154cc65b241c45b6fc9e597761b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7bb7683d37f8ea3837f1d014da84fc82c2f679dd1fc900971d88e07aa85ec926e5e9f9a0c54233ef0bf3b0ebbc0c06854c5b322307aba18fcc15e5191ab7f5f1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x888887e2d0e716ba1ecf857fe0f2a49125655288':
      stateDiff:
        '0x8790c3214e827aff5791142cef58005e820af178c6a72561557a8a28621a0977': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x96042d6ae635435865132c8e3997f535d694e30b22299f6e641d48b8395f0e99': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xc0c3f6f076c9293cf072232064cd44952308305ea1418bce5bc9b6d9d3335365': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000001111111111111111111111111111111111111111'
  says: with the three signers registered as oracles (a stubbed state) the same call mints to the address in its
    data
  for:
  - evidence-2
  - what
- id: expired
  call: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  data: '0x6426d53d000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000455b5b5b5b5b5b5b5b0731d46a010000000000000040420f000000000004544c4d000000000111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000411d81b9bfe543c1ece2d11c642462edd971c5cdc5493f1b2078b5cec9b5ca2b705c4a260fda14298d8e1d993bca2444d2659b147401add41afb19b2c4ec7f0acf1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f837a3a3413a21ef70fd3dcbd01097c59ad96a2dd014b8b19060734e6d921c33290e27d2b01fa9acb1eaed718eb097381300fc8ce78ac09f93a95703a6c7758f1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041244f4e4749c811d0e50c4b1fe43ffddba22bec647898c0d22df531dfd877c4465d7c8694720e5023d3819758f4f9f147e410972c90fd41e5285b662fb319dbb81b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x888887e2d0e716ba1ecf857fe0f2a49125655288':
      stateDiff:
        '0x8790c3214e827aff5791142cef58005e820af178c6a72561557a8a28621a0977': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x96042d6ae635435865132c8e3997f535d694e30b22299f6e641d48b8395f0e99': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xc0c3f6f076c9293cf072232064cd44952308305ea1418bce5bc9b6d9d3335365': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Teleport has expired
  says: a claim whose timestamp is 31 days old is refused
  for:
  - notes
- id: owner
  call: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  fn: owner()(address)
  is: '0x0C09eeA3C94c5E6F552FC7a9019e32eBfb9e8815'
  says: the owner is 0x0C09eeA3… at the block
  for:
  - evidence-3
  - what
- id: owner-eoa
  code: '0x0c09eea3c94c5e6f552fc7a9019e32ebfb9e8815'
  is: empty
  says: 'the owner''s account has no code: a key controls it'
  for:
  - action
  - evidence-3
- id: owner-nonce
  nonce: '0x0c09eea3c94c5e6f552fc7a9019e32ebfb9e8815'
  min: 1
  says: the owner has sent transactions, so it can call the setters
  for:
  - notes
- id: reg-owner
  call: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  data: '0x825540c70000000000000000000000002222222222222222222222222222222222222222'
  from: '0x0C09eeA3C94c5E6F552FC7a9019e32eBfb9e8815'
  is: 0x
  says: 'the owner can register an oracle: the call does not revert'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: reg-stranger
  call: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  data: '0x825540c70000000000000000000000002222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: an account that is not the owner cannot register an oracle
  for:
  - action
  - what
- id: unreg-owner
  call: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  data: '0x769c8d90000000000000000000000000beef01efe6296ff20c8c4e00a184d50929a816f6'
  from: '0x0C09eeA3C94c5E6F552FC7a9019e32eBfb9e8815'
  is: 0x
  says: 'the owner can unregister an oracle: the call does not revert'
  for:
  - evidence-3
- id: unreg-stranger
  call: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  data: '0x769c8d90000000000000000000000000beef01efe6296ff20c8c4e00a184d50929a816f6'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: an account that is not the owner cannot unregister an oracle
  for:
  - notes
- id: no-1271
  bytecode: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so an oracle with code is never asked
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector either
  for:
  - notes
- id: twin-replay
  tx: '0xa0e5abc69770832a101ce259af737e0187cc87996779c0d05e93316c4db99e34'
  to: '0x888888848b652b3e3a0f34c96e00eec0f3a23f72'
  ok: true
  says: the study's replay transaction calls the other deployment, not this address
  for:
  - notes
- id: twin-tight
  tx: '0xb228cb3887d39232acb42ff5436b40dffff33c180c0b2a63006609a856343c18'
  to: '0x888888848b652b3e3a0f34c96e00eec0f3a23f72'
  ok: true
  says: the study's tight transaction calls the other deployment, not this address
  for:
  - notes
- id: twin-oracle
  call: '0x888887e2d0e716ba1ecf857fe0f2a49125655288'
  fn: oracles(address)(bool)
  args:
  - '0x51e5f1572616425b3ec5e2177ef3fc92dd9868f4'
  is: false
  says: the signer of that replay is not an oracle of this address
  for:
  - notes
- id: twin-supply
  call: '0x888888848b652b3e3a0f34c96e00eec0f3a23f72'
  fn: _totalSupply()(uint256)
  is: 100000000000000
  says: the other deployment's fixed supply is 10 billion TLM at 4 decimals
  for:
  - notes
- id: twin-threshold
  call: '0x888888848b652b3e3a0f34c96e00eec0f3a23f72'
  data: '0x42cde4e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000005'
  says: the other deployment's threshold is 5
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-888887e2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified TeleportToken (TLM) that mints from a 700M-TLM zero-address reserve when three
    registered oracles sign a claim. The claim (0x6426d53d) recovers each signature with ecrecover and counts it
    only when oracles[signer] is set; threshold() is 3 and the three registered oracles are the signers of the February
    2021 claim, all accounts without code. Under EIP-8151 an oracle whose account takes real code stops counting,
    so a claim with no replacement falls below three and every claim reverts; regOracle/unregOracle are owner-only
    and the owner (0x0C09eeA3…) is a codeless account with a nonce. Dormant, not closed: no call in the 90 days
    and no claim since February 2021, and a live owner can register a replacement. PQ-17, INFORMATIONAL (re-rated
    from LOW), a migration notice. The address is in use, not a retired copy: its 1B supply sits 700M in the reserve
    and 300M in the owner''s balance, and a claim with the three oracles registered re-ran at the block (a stubbed
    oracle set, since the real keys are not ours). The study''s replay and tight transaction call the twin 0x88888884…,
    a later version with a different code hash, threshold 5 and its own oracles, so no replay is cited here. Read
    by the reader; the refuter agreed with no objection. One open question: whether the team still issues teleports
    into this deployment.'
- who: "reader-56"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The claim counts a signature only when it recovers a registered oracle and needs 3 of 3; the owner is a codeless account that can register a replacement, so an oracle taking real code stops claims until it does."
  claims: "64d252f0ce94c2f5fa6b9329ab3c2774684727f4ab4d24b4562054a01c302ab2"
related: []
---

## What happens

This TLM token mints from a reserve of 700 million TLM when three registered oracles sign a claim. An oracle whose account takes real code stops counting; an EIP-7702 delegation still works. The owner can register a replacement before that happens.

## Evidence

- [A February 2021 claim](https://etherscan.io/tx/0xd39b01f8ab88ab90351dd6e59f513cc11a86ecc6255d894921eacf3cd4c59baf) minted 300 million TLM to the owner; 700 million TLM stays in the reserve.
- [The claim function](https://etherscan.io/address/0x888887e2d0e716ba1ecf857fe0f2a49125655288#code) counts only signatures that recover a registered oracle, and needs three of them.
- [The owner](https://etherscan.io/address/0x0C09eeA3C94c5E6F552FC7a9019e32eBfb9e8815) is an account without code and can register or remove oracles.

## Reviewer notes

### Mechanism

claim(bytes,bytes[]) takes 69 bytes of teleport data (id, timestamp, quantity, chain id 1, recipient) and up to 10 signatures. Each signature is recovered and counted only when oracles[signer] is set and that signer has not signed this id; the count must reach threshold, 3 at the block. A counted claim moves the quantity from the zero-address reserve to the recipient. regOracle and unregOracle write the oracle set and are owner-only. The code is unverified: this is the decompiled reading, and each step was re-run as a call at the block (three registered signers mint to the named address, two do not, a signature outside the set does not count, a 31-day-old timestamp is refused, the setters are owner-only). Under EIP-8151 ecrecover returns no address for an account with real code, so an oracle that takes real code is not counted and the claim falls below three unless a replacement was registered.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: The twin 0x888888848b652b3e3a0f34c96e00eec0f3a23f72 runs a later version of this token: different code hash, 10 billion supply, threshold 5, its own oracles. The study's replay and tight transaction call the twin, and the replay's signer is not an oracle here, so no replay is cited for this address.
- Ruled out: Not an unused implementation: this address holds 300 million TLM in the owner's balance, three oracles are registered, and the reserve still pays claims.
- Ruled out: No ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: Not a signature rechecked later: the claim checks the signatures in the same call that uses them, the data expires 30 days after its timestamp, and the owner can unregister an oracle at any time.
- Ruled out: The owner's sweep has nothing to take: this contract's own token balance is zero, so only a claim moves the reserve.
- Ruled out: Dormant, not closed: no call in the 90 days to the block and the only recoveries on record are the three of the February 2021 claim; the owner has a nonce and can register an oracle at any time.
- Ruled out: No gas finding here: the study's tight transaction calls the twin.
- Ruled out: The three registered oracles are accounts without code today, so nothing breaks on activation day by itself; the notice starts only when one takes real code.

### Questions

- Whether the team still issues teleports into this deployment: no claim is on record after February 2021 and the twin carries the live activity; the code path here is open either way.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
