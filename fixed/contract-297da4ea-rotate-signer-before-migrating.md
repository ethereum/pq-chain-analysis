---
id: contract-297da4ea-rotate-signer-before-migrating
format: 2
title: Stored signer key must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the stored signer's account takes real code; a setter for the admin role replaces
  the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x297da4eab709abaaececcc5facd92ebbe9d883d3'
  code: bytecode
  code_url: https://etherscan.io/address/0x297da4eab709abaaececcc5facd92ebbe9d883d3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
evidence_level: bytecode
checks:
- id: slot9
  storage: '0x297da4eab709abaaececcc5facd92ebbe9d883d3'
  slot: '0x9'
  is: '0x000000000000000000000001917d6be55d512eeea6c3ca78b8af67b19f353f16'
  says: slot 9 holds the signer's address in its low 20 bytes and the market status in the byte above
  for:
  - what
- id: f-signer-code
  code: '0x917d6be55d512eeea6c3ca78b8af67b19f353f16'
  is: empty
  says: the stored signer's account has no code at the block, so its key signs today
  for:
  - what
- id: sigfn
  bytecode: '0x297da4eab709abaaececcc5facd92ebbe9d883d3'
  has: 5b346102aa5760e03660031901126102aa5760843560643560ff821682036102aa5742811115610b9e57610b2e6042610b379260405160208101917f52abca1df14458b2ef11f0f6d548860685c97fd7967e72842565f094845e59b9835260043560408301526024356060830152604435608083015260a082015260a08152610afc60c08261162a565b519020610b07611bf1565b906040519161190160f01b835260028301526022820152209260c4359060a4359085611d0d565b90929192611d96565b6001600160a01b038060095416911603610b8d5780600052600b60205260ff60406000205416610b7c576000908152600b60205260409020805460ff1916600117905500
  says: function 0x9631f930 checks the deadline, builds the EIP-712 digest, recovers, requires slot 9's address
    and marks the digest used
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x297da4eab709abaaececcc5facd92ebbe9d883d3'
  has: 5b91907f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a08411611d8a579160209360809260ff60009560405194855216868401526040830152606082015282805260015afa1561029e576000516001600160a01b03811615611d7e579060009060009056
  says: the recovery routine calls the precompile at address 1 with all remaining gas and refuses a zero address
  for:
  - evidence-1
  - justification
  - what
- id: accept
  call: '0x297da4eab709abaaececcc5facd92ebbe9d883d3'
  data: '0x9631f930000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b1fbf71277875eb275723dc879e69f053269da4f88f990a9f207e57f75bde56043e922218c1f480827e753ef830cd57ae1619d63821a8b1040f15d87d23b15bf8'
  is: 0x
  override:
    '0x297da4eab709abaaececcc5facd92ebbe9d883d3':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: with slot 9 replaced by the address of test key 1, a message signed by that key is accepted; no other guard
    stops it
  for:
  - evidence-2
  - what
- id: refuse
  call: '0x297da4eab709abaaececcc5facd92ebbe9d883d3'
  data: '0x9631f930000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b1fbf71277875eb275723dc879e69f053269da4f88f990a9f207e57f75bde56043e922218c1f480827e753ef830cd57ae1619d63821a8b1040f15d87d23b15bf8'
  reverts_with: '0x6e526f46'
  says: with the stored slot 9 the same signed message is refused, since the recovered address is not the stored
    signer
  for:
  - evidence-2
  - what
- id: setter
  bytecode: '0x297da4eab709abaaececcc5facd92ebbe9d883d3'
  has: 5b346102aa5760203660031901126102aa577fdfe44d56289081ebc3272b04b08299f58faa9d94dcaa85511a6380cba057711660206001600160a01b03610c5f61153e565b610c676117c5565b168073ffffffffffffffffffffffffffffffffffffffff196009541617600955604051908152a100
  says: function 0x8c6a244c checks the caller's admin role, then overwrites the 20 address bytes of slot 9 and logs
    the new address
  for:
  - evidence-3
  - justification
  - what
- id: setguard
  call: '0x297da4eab709abaaececcc5facd92ebbe9d883d3'
  fn: setTransferAgent(address)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xe2517d3f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  says: setTransferAgent refuses a caller without role 0x00 with AccessControlUnauthorizedAccount(caller, 0x00)
  for:
  - evidence-3
  - justification
  - what
- id: name
  bytecode: '0x297da4eab709abaaececcc5facd92ebbe9d883d3'
  has: 7f42726f6b65726167654465736b0000000000000000000000000000000000000d
  says: the EIP-712 domain name compiled into the code is the short string BrokerageDesk
  for:
  - notes
- id: no1271
  bytecode: '0x297da4eab709abaaececcc5facd92ebbe9d883d3'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the runtime code
  for:
  - notes
- id: no1271s
  bytecode: '0x297da4eab709abaaececcc5facd92ebbe9d883d3'
  has: 0b135d3f
  absent: true
  says: the shifted form of the ERC-1271 selector that newer compilers emit is not in the code either
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-297da4ea, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A contract whose signed function accepts only an ECDSA signature from one stored signer key,
    which a setter behind role 0x00 replaces; the path is live at the block and the signer has no code. Re-rated
    from LOW to INFORMATIONAL (PQ-17), a migration notice. Who holds role 0x00 needs logs and stays a question,
    so the action stays empty and the card a candidate at bytecode level. The refuter agreed; no correction by the
    reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: slot 9 signer with no code (slot9, f-signer-code), the recovery and compare (recover, accept, refuse) and the admin setter (setter, setguard) hold"
  claims: "845388f98e55de2c7694af8315e8fef630f33d854b7c1a7544d39ea34a7bd085"
related: []
---

## What happens

This contract marks a message used when its stored signer signed it with ECDSA. If that signer's account takes real code, its signatures fail; an EIP-7702 delegation still works. The admin role can set a new key. At the block the signer has no code and no other guard stops the function; it is live.

## Evidence

- [Function 0x9631f930](https://etherscan.io/address/0x297da4eab709abaaececcc5facd92ebbe9d883d3#code) recovers an EIP-712 signature with ecrecover and requires the address stored in slot 9.
- A [simulated call](https://etherscan.io/address/0x297da4eab709abaaececcc5facd92ebbe9d883d3#code) signed by a test key succeeds when slot 9 holds its address, and reverts with the stored one.
- [setTransferAgent](https://etherscan.io/address/0x297da4eab709abaaececcc5facd92ebbe9d883d3#code) overwrites the address in slot 9 and refuses a caller without the admin role.

## Reviewer notes

### Mechanism

No verified source: read from the 7,742-byte runtime code. Function 0x9631f930 (name unknown) takes seven words: three signed values, a deadline, v, r, s. It reverts (0xb5c7d8fa) unless the deadline is later than the block time, hashes the type hash 0x52abca1d…, the three values and the deadline under the EIP-712 domain BrokerageDesk, version 1, recovers the signer with ecrecover (all gas, low s, zero address refused) and reverts (0x6e526f46) unless it equals the low 20 bytes of slot 9. It reverts (0x021b1d5d) if the mapping at slot 11 already holds the digest, else sets it and stops: no event, no call, no other write. It reads no caller, role, market status or pause flag. At the block slot 9 holds signer 0x917d6be55d512eeea6c3ca78b8af67b19f353f16, an account with no code, and status byte 1. Byte 20 of slot 9 is the market status; openMarket and haltMarket rewrite only that byte. setTransferAgent(address) (0x8c6a244c, the name matches the selector) overwrites the 20 address bytes after the caller's role 0x00 (default admin) is checked; it accepts zero. grantRole and revokeRole change role holders, not the key. The code has no DELEGATECALL, CREATE or SELFDESTRUCT, and unknown selectors revert.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a signer with real code: the one STATICCALL goes to address 1, the two CALLs are the admin sweeps, and 0x1626ba7e and its shifted form are absent.
- Ruled out: A fixed gas amount for the recovery: the precompile gets all remaining gas.
- Ruled out: A direct call that does the same: only 0x9631f930 writes the mapping at slot 11, and it never reads the caller.
- Ruled out: A signature someone relied on that is checked later (a rated issue): success only sets the used flag, and nothing in this code pays, releases or reads it.
- Ruled out: The old note's grantRole and revokeRole as the key's setters: they change role holders; setTransferAgent writes the key.

### Questions

- Who holds role 0x00 (default admin) at the block? Only this address's RoleGranted and RoleRevoked logs show it. Until a live holder is shown, nobody is known to be able to call setTransferAgent and the action stays empty; with no holder the key cannot be replaced and the issue is fixed-signer.
- Who holds the stored signer key, the team or an outside transfer agent? It decides whom the action addresses.
- Was 0x9631f930 ever called, and what relies on a message being marked used? It emits no event and nothing in this code reads the record; the traced transactions made no recovery here.
- Which team runs this contract? No verified source; the only name in the code is the EIP-712 domain, BrokerageDesk.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
