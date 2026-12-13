---
id: dogecoin-42069313-sender-gas-limits
format: 2
title: DOGE bridge mints sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: Mints sent with a tight limit fail under EIP-8151; the instruction stays open and a resend with more
  gas fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4206931337dc273a630d328da6441786bfad668f'
  name: Dogecoin
  code: verified
  code_url: https://etherscan.io/address/0x4206931337dc273a630d328da6441786bfad668f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x35ae5a983217f52652d038611c28ea7303fc8143'
value:
  usd: 26
  whose: users
  basis: held
activity:
  txs_90d: 16535
impact: liveness
action: 'Tell joinParty senders to re-estimate gas limits under EIP-8151: a real mint sent with 845 gas to spare
  runs out of gas.'
evidence_level: executed
checks:
- id: jp-open
  source: '0x4206931337dc273a630d328da6441786bfad668f'
  file: Dogecoin.sol
  line: 23
  has: function joinParty(address _to, uint256 _amount, uint256 _instructionId, uint8 _v, bytes32 _r, bytes32 _s)
    public override
  says: 'joinParty is public: anyone can send a signed instruction'
  for:
  - what
- id: jp-recover
  source: '0x4206931337dc273a630d328da6441786bfad668f'
  file: Dogecoin.sol
  line: 27
  has: address signer = ecrecover(hash, _v, _r, _s);
  says: the signer is recovered with a plain ecrecover, no gas amount set in code
  for:
  - evidence-1
  - justification
  - what
- id: jp-minter
  source: '0x4206931337dc273a630d328da6441786bfad668f'
  file: Dogecoin.sol
  line: 28
  has: require(minters[signer], "Not signed by a minter");
  says: the recovered signer must be a minter
  for:
  - evidence-1
  - what
- id: jp-mint
  source: '0x4206931337dc273a630d328da6441786bfad668f'
  file: Dogecoin.sol
  line: 30
  has: mintCore(_to, _amount);
  says: joinParty mints to the recipient named in the instruction
  for:
  - evidence-1
  - what
  - whose
- id: jp-once
  source: '0x4206931337dc273a630d328da6441786bfad668f'
  file: Dogecoin.sol
  lines:
  - 25
  - 32
  has: instructionFulfilled[_instructionId] = true;
  says: an instruction is marked fulfilled only after the mint, so a failed send can be resent
  for:
  - justification
- id: minter
  call: '0x4206931337dc273a630d328da6441786bfad668f'
  fn: minters(address)(bool)
  args:
  - '0x420693133795e8a8022691a047585afbeff4127d'
  is: true
  says: the recovered signer of recent mints is a minter at the block
  for:
  - what
- id: tx
  tx: '0x505347f43996314b2fea98080f1897edf08bd58565406c41d8bbe17aefdbb7cd'
  to: '0x4206931337dc273a630d328da6441786bfad668f'
  ok: true
  says: a real joinParty sent directly to this address succeeds today (limit 67,007, used 66,162)
  for:
  - action
  - evidence-2
  - what
- id: mint-log
  logs: '0x4206931337dc273a630d328da6441786bfad668f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00000000000000000000000029ffcd598123eba08839e10cb9ad23dc28f2dfee'
  from: 26416153
  to: 26416153
  count: 1
  says: in that block this token minted DOGE to 0x29ff...dfee, the instruction's recipient, not the sender
  for:
  - evidence-2
  - whose
- id: sender
  code: '0x1e450f876eb84cca8984eede6c651293fd4e7aa9'
  is: empty
  says: the mint's sender is an account without code, which sets its own gas limit
  for:
  - action
- id: r-today
  replay: '0x505347f43996314b2fea98080f1897edf08bd58565406c41d8bbe17aefdbb7cd'
  run: today
  ok: true
  says: replayed today the mint reproduces its receipt (66,162 gas)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0x505347f43996314b2fea98080f1897edf08bd58565406c41d8bbe17aefdbb7cd'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its 67,007 limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 raises the price of a recovery
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This token mints bridged DOGE when anyone sends an instruction signed by a minter, recovered with ecrecover. Under EIP-8151 each recovery costs more, and a real mint sent with a tight gas limit runs out of gas replayed under it.

## Evidence

- [joinParty](https://etherscan.io/address/0x4206931337dc273a630d328da6441786bfad668f#code) recovers the signer with ecrecover and mints only if it is a minter.
- [A real mint](https://etherscan.io/tx/0x505347f43996314b2fea98080f1897edf08bd58565406c41d8bbe17aefdbb7cd) sent directly here succeeds today and runs out of gas replayed under EIP-8151.

## Reviewer notes

### Mechanism

joinParty (Dogecoin.sol 23-34) is public: it refuses a fulfilled instruction (25), hashes the JoinParty message, recovers the signer with Solidity's ecrecover (27), which gives the precompile all remaining gas, requires minters[signer] (28), mints to _to (30) and marks the instruction fulfilled (32). multiJoinParty (36-58) does the same in a loop. The recovered minter 0x4206...127d is a minter at the block (minters() true, no code). Tx 0x5053...b7cd (block 26,416,153) was sent directly to this address by 0x1e45...7aa9 (no code, not a minter) with limit 67,007 and used 66,162 today, 845 to spare; it minted to 0x29ff...dfee. Replayed under EIP-8151 it runs out of gas at its limit (dossier: OutOfGasError, 67,007 used). A failed send leaves the instruction unfulfilled, so anyone can resend it with a higher limit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code (fixed-gas-recovery): line 27 is a plain Solidity ecrecover given all gas, and the scan records no gas constant for the recovery.
- Ruled out: tx 0x3747...20a4 (block 26,353,542): sent to 0xdb9b...7db3, another contract (selector 0xcef6d209), with 40,285 gas to spare; it fails under EIP-8151 alone, which a 3,100-per-recovery rise at this address does not explain from its sender's limit. It is not this address's own sender limit and is not cited; that contract should be looked at as its own row.
- Ruled out: the minter's migration notice (a minter key moving to real code stops minting; the owner can replace minters with setMinter): a separate row, not folded here.
- Ruled out: a lasting stop: instructionFulfilled is set only after a successful mint (lines 25, 32), so an out-of-gas send can be resent.

### Questions

- No replay of 0x505347f4...b7cd with more gas (run eip8151_more_gas) is on record: does it pass with 300,000 more gas? The card rests on joinParty giving ecrecover all remaining gas (line 27).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
