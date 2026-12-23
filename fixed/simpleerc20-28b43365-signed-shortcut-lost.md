---
id: simpleerc20-28b43365-signed-shortcut-lost
format: 2
title: VIBE402 token holders with real code lose signed permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only signed approval is lost; a holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28b43365aba329df0e0b1b9c35757093f94589bf'
  name: SimpleERC20
  code: verified
  code_url: https://etherscan.io/address/0x28b43365aba329df0e0b1b9c35757093f94589bf#code
  copies: 8
  family: f67c88b811719acdfa0fd808811300e5
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve directly instead of signed permits once your account takes real code.
evidence_level: source
checks:
- id: name
  call: '0x28b43365aba329df0e0b1b9c35757093f94589bf'
  fn: name()(string)
  is: VIBE402
  says: the token's name is VIBE402
  for:
  - what
- id: supply
  call: '0x28b43365aba329df0e0b1b9c35757093f94589bf'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: the token has a supply of 100 million units, whose approvals belong to its holders
  for:
  - whose
- id: permit-sel
  selector: '0x28b43365aba329df0e0b1b9c35757093f94589bf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: permit-ok
  call: '0x28b43365aba329df0e0b1b9c35757093f94589bf'
  data: '0xd505accf000000000000000000000000f4acedc85d7285bfc11e37daf401b1b489cfbfad00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c1447995913f99c6527886471e90e15b78130d8546b016985c4b460463a81af203dd285ef15f0f81b02404df4690db16889dc0f98e9f7f563affb332ba45ad1bf'
  is: 0x
  says: a permit signed by the owner's own key (a throwaway key, owner 0xf4acedc85d7285bfc11e37daf401b1b489cfbfad)
    is accepted
  for:
  - evidence-1
  - justification
  - what
- id: permit-wrong-owner
  call: '0x28b43365aba329df0e0b1b9c35757093f94589bf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000bb'
  - '1'
  - '99999999999'
  - '28'
  - '0x1447995913f99c6527886471e90e15b78130d8546b016985c4b460463a81af20'
  - '0x3dd285ef15f0f81b02404df4690db16889dc0f98e9f7f563affb332ba45ad1bf'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature for another owner is refused: permit compares the recovered address with the owner'
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x28b43365aba329df0e0b1b9c35757093f94589bf'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '1'
  from: '0x00000000000000000000000000000000000000aa'
  is: 'true'
  says: a holder can approve directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: no1271
  selector: '0x28b43365aba329df0e0b1b9c35757093f94589bf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: no1271-oz
  bytecode: '0x28b43365aba329df0e0b1b9c35757093f94589bf'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the code either
  for:
  - what
- id: src-name
  source: '0x28b43365aba329df0e0b1b9c35757093f94589bf'
  file: contracts/SimpleTokenFactory.sol
  line: 29
  has: contract SimpleERC20 is
  says: the verified source names the contract
  for:
  - name
  - what
- id: src-permit
  source: '0x28b43365aba329df0e0b1b9c35757093f94589bf'
  file: ERC20Permit.sol
  lines:
  - 64
  - 65
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with OpenZeppelin ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: src-approve
  source: '0x28b43365aba329df0e0b1b9c35757093f94589bf'
  file: ERC20.sol
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance directly, with no signature
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-28b43365, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-74, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Blockscout verified this code on 2026-12-11 (bytecode-db match), after the first reading from
    bytecode: the card now names the contract and cites the verified OpenZeppelin ERC20Permit lines (ECDSA.recover,
    signer must equal owner) and ERC20 approve. Substance unchanged: no ERC-1271 selector in either form, approve
    stays direct. Migration notice under PQ-19, INFORMATIONAL (re-rated from the study''s LOW). The refuter agreed
    with the first text; the change only adds the verified source.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover == owner (ERC20Permit.sol:64-65), eth_calls at the block confirm it; approve stays direct (ERC20.sol:136-138); no 1626ba7e/0b135d3f in code"
  claims: "8ed45937d331763481e70e09f3e7750bfe211e08ef5a25fd06182778b9e006e3"
related: []
---

## What happens

The VIBE402 token accepts a signed permit that approves a spender, and refuses it unless the signature recovers the owner named in the call. A holder whose account takes real code loses that signed path; a direct approve call still works.

## Evidence

- In the [contract code](https://etherscan.io/address/0x28b43365aba329df0e0b1b9c35757093f94589bf#code), permit passes for the owner's own signature, rejects the same signature for another owner, and approve needs none.

## Reviewer notes

### Mechanism

Verified (Blockscout) ERC-20 (name and symbol VIBE402, 18 decimals, 1e26 supply) with OpenZeppelin-style ERC20Permit: permit (0xd505accf), nonces, DOMAIN_SEPARATOR and eip712Domain (name VIBE402, version 1). A permit signed by a throwaway key for its own address succeeds in an eth_call at the block; the same signature with another owner reverts 'ERC20Permit: invalid signature', so permit compares the recovered address with the owner argument. A past deadline reverts 'ERC20Permit: expired deadline'. approve (0x095ea7b3) from any holder returns true with no signature, so a holder whose account takes real code keeps approving directly; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the runtime code holds neither 0x1626ba7e nor the shifted form 0b135d3f.
- Ruled out: a fixed gas amount for the recovery: the scanner found no constant gas, and the dossier lists no replay.
- Ruled out: an owner or upgrade path: the dispatcher holds only standard ERC-20, allowance, permit, nonces, DOMAIN_SEPARATOR and eip712Domain selectors, and the tool read the contract as not upgradeable.
- Ruled out: other copies: 7 more addresses run this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
