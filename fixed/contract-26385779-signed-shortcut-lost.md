---
id: contract-26385779-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit; approve still works
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed permit, and only after moving its account to real code; approve stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x263857794799ee63002c55b67b1d710fb5b349ba'
  code: bytecode
  code_url: https://etherscan.io/address/0x263857794799ee63002c55b67b1d710fb5b349ba#code
  copies: 21
  family: 0e1185a43916974f78f25ec3368d1b79
  upgradeable: 'no'
  admin: '0x9aff0b0d211e4415bf134ca6ebbe630e42e7c4c5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0x263857794799ee63002c55b67b1d710fb5b349ba'
  data: '0xd505accf000000000000000000000000c2c8a8e32de0582e3220b7c3e6d621cee43c9300000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c5fa043b4c52c79710d1c4275b97118457076f287463c38133ad3ec8537c74587708442dcdb79a09d63160caabad8e309abd7d14cb6bf41cb4709670a980cfe44'
  is: ''
  says: permit passes for a holder (a throwaway key, no balance, no prior use) when the holder's own key signed
    it
  for:
  - evidence-1
  - what
- id: permit-other
  call: '0x263857794799ee63002c55b67b1d710fb5b349ba'
  data: '0xd505accf0000000000000000000000009aff0b0d211e4415bf134ca6ebbe630e42e7c4c5000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c5fa043b4c52c79710d1c4275b97118457076f287463c38133ad3ec8537c74587708442dcdb79a09d63160caabad8e309abd7d14cb6bf41cb4709670a980cfe44'
  reverts_with: 'Few: INVALID_SIGNATURE'
  says: 'the same signature naming another holder is refused: the recovered address must be the holder named'
  for:
  - evidence-1
  - justification
  - what
- id: permit-reach
  bytecode: '0x263857794799ee63002c55b67b1d710fb5b349ba'
  has: 611987898989611af5
  says: after the signature check, permit jumps to the internal approve routine at 0x1af5 with owner, spender and
    value
  for:
  - evidence-2
  - what
- id: approve-code
  bytecode: '0x263857794799ee63002c55b67b1d710fb5b349ba'
  has: 610a71338484611af5
  says: approve passes CALLER as the owner to the same internal approve routine at 0x1af5
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approval-event
  bytecode: '0x263857794799ee63002c55b67b1d710fb5b349ba'
  has: 8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925
  says: the routine emits the ERC-20 Approval event
  for:
  - what
- id: approve-call
  call: '0x263857794799ee63002c55b67b1d710fb5b349ba'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x9aff0b0d211e4415bf134ca6ebbe630e42e7c4c5'
  is: true
  says: a holder's direct approve succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x263857794799ee63002c55b67b1d710fb5b349ba'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x263857794799ee63002c55b67b1d710fb5b349ba'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: token
  call: '0x263857794799ee63002c55b67b1d710fb5b349ba'
  fn: token()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the token it wraps is WETH
  for:
  - what
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x263857794799ee63002c55b67b1d710fb5b349ba'
  is: 0
  says: the token holds no WETH
  for:
  - what
- id: owner
  call: '0x263857794799ee63002c55b67b1d710fb5b349ba'
  fn: owner()(address)
  is: '0x9aff0b0d211e4415bf134ca6ebbe630e42e7c4c5'
  says: the owner at the block
  for:
  - what
- id: owner-bal
  call: '0x263857794799ee63002c55b67b1d710fb5b349ba'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9aff0b0d211e4415bf134ca6ebbe630e42e7c4c5'
  is: 999847585225072237898
  says: the owner holds 999.85 tokens
  for:
  - what
- id: supply
  call: '0x263857794799ee63002c55b67b1d710fb5b349ba'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000
  says: 1,000 tokens exist
  for:
  - what
- id: last-tx
  tx: '0x28df711d4a8d852e69e955794d39cb34de0b523b0c02198c50fc418509e9269d'
  to: '0x263857794799ee63002c55b67b1d710fb5b349ba'
  ok: true
  says: a transaction to this token succeeded in block 22,439,040 (May 2025); Etherscan lists none later up to the
    block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: reader-37, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: fwPWETH permit is ECDSA-only and approve still works. The refuter could not settle whether it
    is in use; the reader read the address''s transaction list on Etherscan: the owner wrapped, minted and unwrapped
    in May 2025 (last tx 0x28df711d..., block 22,439,040) and nothing since, so the card now says it is idle since
    May 2025 and the open question is dropped. Not a retired copy: it has its own supply and live owner. INFORMATIONAL
    PQ-19 notice; candidate because judged from bytecode.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-other show permit needs ecrecover to equal the named holder; approve-code and approve-call show approve sets the caller's allowance via 0x1af5; no 1271 selector"
  claims: "dfdf97fe0b456e72605200f42709307fc6405ce177c71390da3930d3b05368b5"
related: []
---

## What happens

This token lets a holder approve a spender either by calling approve or by an ECDSA-signed permit. Once a holder's account takes real code, its permit signatures fail; approve still works. Idle since May 2025, it holds no WETH; its owner holds 999.85 of its 1,000 tokens.

## Evidence

- [permit](https://etherscan.io/address/0x263857794799ee63002c55b67b1d710fb5b349ba#code) reverts with "Few: INVALID_SIGNATURE" unless the signature recovers to the holder it names.
- [approve](https://etherscan.io/address/0x263857794799ee63002c55b67b1d710fb5b349ba#code) sets the caller's own allowance in the same routine, with no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. permit (0xd505accf, entry 0x17af) reverts with 'Few: EXPIRED' past the deadline, builds the EIP-712 digest from DOMAIN_SEPARATOR (slot 7), the standard Permit typehash and nonces[owner] (slot 8, incremented), calls the ecrecover precompile with all remaining gas (0x18eb), requires a nonzero result equal to the owner argument (else 'Few: INVALID_SIGNATURE'), then jumps to the internal approve routine at 0x1af5, which writes the allowance (slot 6) and emits Approval. approve (0x095ea7b3, body 0x0a64) jumps to the same routine with CALLER as the owner and no other guard. An eth_call of permit signed by a throwaway key for its own address passes; the same signature naming the owner 0x9aff... reverts. No ERC-1271 call and no code-size branch sits on the permit path.

### Checks

- Header facts: this address alone, at block 26,438,999; 21 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the selectors 0x1626ba7e and 0x20c13b0b are absent, and permit has no EXTCODESIZE before the recovery.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile at 0x18eb forwards all remaining gas (GAS then STATICCALL).
- Ruled out: a signature checked after another party relied on it: a permit is used in the same call that checks it.
- Ruled out: a proxy or a second recovery: the tool found no proxy slot or DELEGATECALL, and the only precompile call in the code is in permit.
- Ruled out: other copies: the study's scan counts 20 more addresses from the same deployer running this code; their state and use were not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
