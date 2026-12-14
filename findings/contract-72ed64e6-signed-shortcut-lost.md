---
id: contract-72ed64e6-signed-shortcut-lost
format: 2
title: NOVA holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x72ed64e6cdb256d1e88b95d980ad81c4ea3923f2'
  code: bytecode
  code_url: https://etherscan.io/address/0x72ed64e6cdb256d1e88b95d980ad81c4ea3923f2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe5779f6d6761528211be31e4b6b3e1cb903f6021'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 330
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: symbol
  call: '0x72ed64e6cdb256d1e88b95d980ad81c4ea3923f2'
  fn: symbol()(string)
  is: NOVA
  says: the token's symbol is NOVA
  for:
  - what
- id: supply
  call: '0x72ed64e6cdb256d1e88b95d980ad81c4ea3923f2'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - notes
- id: name-call
  call: '0x72ed64e6cdb256d1e88b95d980ad81c4ea3923f2'
  fn: name()(string)
  is: Nova - claim at novawallet.club
  says: the token's own name advertises a claim site
  for:
  - notes
- id: permit-fn
  selector: '0x72ed64e6cdb256d1e88b95d980ad81c4ea3923f2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - action
  - what
- id: approve-fn
  selector: '0x72ed64e6cdb256d1e88b95d980ad81c4ea3923f2'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - what
- id: ecdsa
  bytecode: '0x72ed64e6cdb256d1e88b95d980ad81c4ea3923f2'
  has: 5f6001828686866040515f815260200160405260405161097d949392919061197b565b6020604051602081039080840390855afa
  says: permit calls the ecrecover precompile at address 1 with all remaining gas (offset 0x98e)
  for:
  - evidence-1
  - what
- id: sig-compare
  bytecode: '0x72ed64e6cdb256d1e88b95d980ad81c4ea3923f2'
  has: 158015610a1057508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b610a4f57
  says: permit requires the recovered address to be non-zero and equal to the holder (offsets 0x9d9-0xa14)
  for:
  - justification
  - what
- id: sig-revert
  bytecode: '0x72ed64e6cdb256d1e88b95d980ad81c4ea3923f2'
  has: 7f4e4f56413a207369670000000000000000000000000000000000000000000000
  says: 'the failed comparison reverts with NOVA: sig'
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0x72ed64e6cdb256d1e88b95d980ad81c4ea3923f2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x10B9EFEfb02Ce1b32bEdaf052Eca3E10d15E8C55'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000000000000000000
  - 1099511627776
  - 28
  - '0xf8bf1961efd6be82e712c3ccff0d31be71299a03d116eb868054aebc3297b9a5'
  - '0x579fbb67552a41ce42da64fe9bf05332472a7a7e290887408f0230c2eacb2a07'
  from: '0x10B9EFEfb02Ce1b32bEdaf052Eca3E10d15E8C55'
  is: ''
  says: a permit signed by a test key is accepted when the call names that key as the holder
  for:
  - evidence-3
- id: permit-wrong
  call: '0x72ed64e6cdb256d1e88b95d980ad81c4ea3923f2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '0x10B9EFEfb02Ce1b32bEdaf052Eca3E10d15E8C55'
  - 1000000000000000000
  - 1099511627776
  - 28
  - '0xf8bf1961efd6be82e712c3ccff0d31be71299a03d116eb868054aebc3297b9a5'
  - '0x579fbb67552a41ce42da64fe9bf05332472a7a7e290887408f0230c2eacb2a07'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: 'NOVA: sig'
  says: 'the same signature is refused with NOVA: sig when the call names another holder'
  for:
  - evidence-3
  - what
- id: approve-call
  call: '0x72ed64e6cdb256d1e88b95d980ad81c4ea3923f2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x000000000000000000000000000000000000bEEF'
  is: true
  says: approve succeeds for any caller, with no signature and no owner check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-write
  bytecode: '0x72ed64e6cdb256d1e88b95d980ad81c4ea3923f2'
  has: 5f8160045f3373
  says: approve builds the allowance key from CALLER and slot 4 (offsets 0x382-0x388)
  for:
  - evidence-2
- id: permit-write
  bytecode: '0x72ed64e6cdb256d1e88b95d980ad81c4ea3923f2'
  has: 8660045f8b
  says: permit writes an allowance at slot 4 after the signature check (offsets 0xa50-0xa54)
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x72ed64e6cdb256d1e88b95d980ad81c4ea3923f2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x72ed64e6cdb256d1e88b95d980ad81c4ea3923f2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-72ed64e6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified code, 6,956 bytes, not a proxy, holds nothing. Its permit recovers with ecrecover and
    refuses any address but the holder (revert NOVA: sig); the only call-like opcode in the code is one STATICCALL
    to precompile 0x01 forwarding all gas, and no ERC-1271 selector is present. approve writes the caller''s own
    allowance with no signature. A holder whose account takes real code loses permit and keeps approve. PQ-19, INFORMATIONAL,
    liveness. The refuter re-ran 19 checks and confirmed a real EIP-712 permit accepted with the allowance and nonce
    written, and approve writing the allowance unsigned. Evidence level bytecode, so the card stays a candidate.
    The token''s name() advertises an off-chain claim site; the author recorded it as a check and left it off the
    header per the rules.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit makes one ecrecover call and reverts \"NOVA: sig\" unless the recovered address is the holder (no ERC-1271), while approve writes the same allowance slot unsigned; both were re-run at the block."
  claims: "3146712fc8f5ec787a97d36aada45070ea0ce22fad09091b7e11a6fbbc01b01c"
related: []
---

## What happens

The NOVA token lets a holder grant an allowance by signed permit or by direct approve. The permit takes only the holder's own ECDSA signature and never asks the holder's account. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x72ed64e6cdb256d1e88b95d980ad81c4ea3923f2#code) calls the ecrecover precompile and reverts with "NOVA: sig" unless the recovered address is the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x72ed64e6cdb256d1e88b95d980ad81c4ea3923f2#code) writes the caller's own allowance, at the same storage slot permit writes, without a signature.
- A [permit](https://etherscan.io/address/0x72ed64e6cdb256d1e88b95d980ad81c4ea3923f2#code) signed for this exact call is accepted when the call names its signer as the holder, and refused with "NOVA: sig" when it names another address.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly of the runtime bytecode at block 26,438,999. permit (selector 0xd505accf, body from 0x82b) rejects an expired deadline with "NOVA: expired" (0x82c-0x86d), increments nonces[holder] at slot 5 (0x8b5-0x905), builds the EIP-712 digest from the constant PERMIT_TYPEHASH 0x6e71edae and the constant domain separator 0x4ce85ec5 (0x870-0x958), and calls the ecrecover precompile at address 1 with all remaining gas (GAS STATICCALL at 0x98e). It then requires the recovered address to be non-zero and equal to the holder argument (0x9d9-0xa14), else reverts with "NOVA: sig" (0x19be), and writes allowance[holder][spender] at slot 4 (0xa50-0xacb) with an Approval log. approve (selector 0x095ea7b3, body 0x381-0x3fe) writes the same slot 4 keyed by CALLER and the spender argument, and logs Approval. Nothing calls the holder's account: the contract has no CALL, CALLCODE or DELEGATECALL, and its only STATICCALL is the precompile. Under EIP-8151 the recovery returns no address for a holder with real code, so its permits revert; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and the contract makes no external call but the ecrecover precompile (one STATICCALL in the whole code, at 0x98e).
- Ruled out: a fixed gas amount on the recovery: the precompile is given GAS, all remaining gas (0x98e), so nothing breaks with nobody migrating; the dossier lists no replays of this code.
- Ruled out: a second signed path or an owner mint: permit is the only function that recovers a signature, and no function writes the total-supply slot.
- Ruled out: a closed or unused path: permit has no pause, lock or owner gate; the token has a supply of 1e27 base units, its owner holds 99.9% of it, and the address was called 330 times in the 90 days to the block.
- Ruled out: a proxy or another implementation: the dossier lists no proxy, no copies of this code and no dependents.
- Ruled out: a fault usable today: transferFrom without an allowance reverts with "NOVA: allowance" and a transfer above the balance reverts with "NOVA: balance", so neither moves another holder's tokens.
- Ruled out: the token's name, as name() returns it, advertises a claim site; that string plays no part in permit or approve, so this card names the token by its symbol instead.
- Ruled out: a sender's own gas limit beside this notice: the dossier lists no replay of a real transaction failing at its gas limit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
