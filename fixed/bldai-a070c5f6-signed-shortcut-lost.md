---
id: bldai-a070c5f6-signed-shortcut-lost
format: 2
title: Permit recovers its signer with ECDSA and has no ERC-1271 branch
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers with ECDSA, and the same allowance is set by a direct approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa070c5f6968c67dca8016811bd62901f04c828d1'
  name: BLDAI
  code: verified
  code_url: https://etherscan.io/address/0xa070c5f6968c67dca8016811bd62901f04c828d1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1f687c167da6c5de60164ed6b3905e0274794867'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: decl
  source: '0xa070c5f6968c67dca8016811bd62901f04c828d1'
  file: BLDAI.sol
  line: 268
  has: contract BLDAI is ERC20, Owned {
  says: the contract declaration line
  for:
  - name
  - what
- id: hdr
  source: '0xa070c5f6968c67dca8016811bd62901f04c828d1'
  file: BLDAI.sol
  line: 117
  has: function permit(
  says: the permit function header
  for:
  - what
- id: fn
  source: '0xa070c5f6968c67dca8016811bd62901f04c828d1'
  file: BLDAI.sol
  lines:
  - 117
  - 161
  has: ecrecover(
  says: the whole permit body recovers an address with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xa070c5f6968c67dca8016811bd62901f04c828d1'
  file: BLDAI.sol
  line: 155
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address is compared with the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: act
  source: '0xa070c5f6968c67dca8016811bd62901f04c828d1'
  file: BLDAI.sol
  line: 157
  has: allowance[recoveredAddress][spender] = value;
  says: permit writes the allowance of the recovered address
  for:
  - justification
- id: ddl
  source: '0xa070c5f6968c67dca8016811bd62901f04c828d1'
  file: BLDAI.sol
  line: 126
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: permit requires the deadline not to be before the block time
  for:
  - what
- id: nonceline
  source: '0xa070c5f6968c67dca8016811bd62901f04c828d1'
  file: BLDAI.sol
  line: 144
  has: nonces[owner]++,
  says: permit uses and increments the owner's nonce in the signed hash
  for:
  - notes
- id: ahdr
  source: '0xa070c5f6968c67dca8016811bd62901f04c828d1'
  file: BLDAI.sol
  line: 69
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: the direct approve header
  for:
  - what
- id: aact
  source: '0xa070c5f6968c67dca8016811bd62901f04c828d1'
  file: BLDAI.sol
  line: 70
  has: allowance[msg.sender][spender] = amount;
  says: approve writes the caller's allowance
  for:
  - justification
  - what
- id: no1271
  bytecode: '0xa070c5f6968c67dca8016811bd62901f04c828d1'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is absent from the runtime code
  for:
  - what
- id: supply
  call: '0xa070c5f6968c67dca8016811bd62901f04c828d1'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: nonce0
  call: '0xa070c5f6968c67dca8016811bd62901f04c828d1'
  fn: nonces(address)(uint256)
  args:
  - '0xFBba44AC0e6c88B046c52f71fF68552073ccd2Ad'
  is: 0
  says: the signing key's nonce reads 0
  for:
  - what
- id: valid
  call: '0xa070c5f6968c67dca8016811bd62901f04c828d1'
  data: '0xd505accf000000000000000000000000fbba44ac0e6c88b046c52f71ff68552073ccd2ad000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cb3696d47a1504cb0a80a653d4e8ae367042b0f7b6e4bb04d12745b69602eaa7755ddd186ccb160a3963e1b9eec00596cecbfcdd541804e8bcaedb27b34928c0c'
  is: 0x
  says: permit called with a signature of the owner key over value 1 returns
  for:
  - what
- id: changed
  call: '0xa070c5f6968c67dca8016811bd62901f04c828d1'
  data: '0xd505accf000000000000000000000000fbba44ac0e6c88b046c52f71ff68552073ccd2ad000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cb3696d47a1504cb0a80a653d4e8ae367042b0f7b6e4bb04d12745b69602eaa7755ddd186ccb160a3963e1b9eec00596cecbfcdd541804e8bcaedb27b34928c0c'
  reverts_with: INVALID_SIGNER
  says: the same call with value 2 reverts INVALID_SIGNER
  for:
  - what
- id: other
  call: '0xa070c5f6968c67dca8016811bd62901f04c828d1'
  data: '0xd505accf000000000000000000000000fbba44ac0e6c88b046c52f71ff68552073ccd2ad000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bd3824533ca4e7858ec39cf92d2ccb388d960391a5eb375b4c7aef5c57a3af7cf3ceacb2758ddc9fccb043a6dbdcd0d6734b8a6c433d4d52632fada15d6f6ceeb'
  reverts_with: INVALID_SIGNER
  says: a signature of another key for that owner reverts INVALID_SIGNER
  for:
  - notes
- id: otherstub
  call: '0xa070c5f6968c67dca8016811bd62901f04c828d1'
  data: '0xd505accf000000000000000000000000fbba44ac0e6c88b046c52f71ff68552073ccd2ad000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bd3824533ca4e7858ec39cf92d2ccb388d960391a5eb375b4c7aef5c57a3af7cf3ceacb2758ddc9fccb043a6dbdcd0d6734b8a6c433d4d52632fada15d6f6ceeb'
  override:
    '0xfbba44ac0e6c88b046c52f71ff68552073ccd2ad':
      code: '0x7f1626ba7e00000000000000000000000000000000000000000000000000000000600052602060006000f3'
  reverts_with: INVALID_SIGNER
  says: the same call with ERC-1271-answering code at the owner address also reverts INVALID_SIGNER
  for:
  - notes
- id: approve
  call: '0xa070c5f6968c67dca8016811bd62901f04c828d1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xFBba44AC0e6c88B046c52f71fF68552073ccd2Ad'
  is: true
  says: approve called from the signing key's address returns true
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
- who: r-0xa070c5f6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers with ECDSA, and the same allowance is set by a direct approve.;
    the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: fn (whole permit body, has ecrecover(), hdr, own cmp line for recovered==owner, act line, ahdr/aact for direct approve, no1271 selector absent, supply/nonce0/valid/changed/approve reads; other/otherstub differential changes one variable. Source has no second signed function and BLDAI does not override approve. It states what it reads (supply 0, valid signature returns) with no live/dormant claim."
  claims: "3b79606ec99c0be50637c374be1ade5934427750b07135c3e824affb2f74faae"
related: []
---

## What happens

BLDAI's permit recovers a signer with ECDSA and requires it to equal the owner argument. Its bytecode has no ERC-1271 selector. An approve call from the signing key's address returns true. Total supply reads 0; a valid signature returns and a changed value reverts INVALID_SIGNER.

## Evidence

- [permit](https://etherscan.io/address/0xa070c5f6968c67dca8016811bd62901f04c828d1#code) recovers the signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

fn recovers the signer; cmp compares it with the owner argument; act writes the allowance; no1271 shows the selector absent; other and otherstub revert the same way with and without ERC-1271-answering code at the owner; ahdr and aact show the direct approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: no1271 and fn show none; otherstub reverts with answering code at the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
