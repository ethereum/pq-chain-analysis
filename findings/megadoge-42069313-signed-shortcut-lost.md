---
id: megadoge-42069313-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Line 141 compares the ecrecover result with the owner; the owner's direct approve is declared at
  line 48.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4206931337d10a6a551bd3f1c45cc0c48d9ec139'
  name: Megadoge
  code: verified
  code_url: https://etherscan.io/address/0x4206931337d10a6a551bd3f1c45cc0c48d9ec139#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5f0d10b672518badb1f3b071981ebff18d4850ef'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x4206931337d10a6a551bd3f1c45cc0c48d9ec139'
  file: Megadoge.sol
  has: contract Megadoge is ERC20(
  says: the contract is declared Megadoge
  line: 10
  for:
  - name
- id: permit-hdr
  source: '0x4206931337d10a6a551bd3f1c45cc0c48d9ec139'
  file: ERC20.sol
  has: function permit(
  says: header of permit
  line: 134
  for:
  - what
- id: permit-body
  source: '0x4206931337d10a6a551bd3f1c45cc0c48d9ec139'
  file: ERC20.sol
  has: ecrecover(hash, _v, _r, _s)
  says: the whole permit body recovers the signer with ecrecover
  lines:
  - 134
  - 144
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x4206931337d10a6a551bd3f1c45cc0c48d9ec139'
  file: ERC20.sol
  has: require (signer == _owner
  says: the recovered address is compared with the owner argument
  line: 141
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x4206931337d10a6a551bd3f1c45cc0c48d9ec139'
  file: ERC20.sol
  has: approveCore(_owner, _spender, _amount);
  says: permit then calls approveCore for the owner
  line: 143
  for:
  - notes
- id: deadline
  source: '0x4206931337d10a6a551bd3f1c45cc0c48d9ec139'
  file: ERC20.sol
  has: require (block.timestamp <= _deadline
  says: permit requires the block timestamp not to pass the deadline argument
  line: 136
  for:
  - notes
- id: approve-hdr
  source: '0x4206931337d10a6a551bd3f1c45cc0c48d9ec139'
  file: ERC20.sol
  has: function approve(address _spender, uint256 _amount)
  says: header of approve
  line: 48
  for:
  - evidence-2
  - justification
  - what
- id: approve-act
  source: '0x4206931337d10a6a551bd3f1c45cc0c48d9ec139'
  file: ERC20.sol
  has: return approveCore(msg.sender, _spender, _amount);
  says: approve calls approveCore for the caller
  line: 50
  for:
  - evidence-2
  - justification
  - what
- id: core-act
  source: '0x4206931337d10a6a551bd3f1c45cc0c48d9ec139'
  file: ERC20.sol
  has: allowance[_owner][_spender] = _amount;
  says: approveCore sets the allowance
  line: 43
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0x4206931337d10a6a551bd3f1c45cc0c48d9ec139'
  has: 1626ba7e
  absent: true
  says: selector 1626ba7e is absent from the runtime code
  for:
  - what
- id: supply
  call: '0x4206931337d10a6a551bd3f1c45cc0c48d9ec139'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: nonce
  call: '0x4206931337d10a6a551bd3f1c45cc0c48d9ec139'
  fn: nonces(address)(uint256)
  args:
  - '0x3bdfe0beb5cae5d340ee10c2788ae0ecd02b826c'
  is: '0'
  says: the nonce of a throwaway owner reads 0
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4206931337d10a6a551bd3f1c45cc0c48d9ec139'
  is: '0'
  says: the ETH balance reads 0
  for:
  - notes
- id: permit-ok
  call: '0x4206931337d10a6a551bd3f1c45cc0c48d9ec139'
  says: permit with a valid signature of the throwaway owner and a far deadline does not revert
  data: '0xd505accf0000000000000000000000003bdfe0beb5cae5d340ee10c2788ae0ecd02b826c00000000000000000000000000000000000000000000000000000000000000b20000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c2810288414294ee0cdf14218cddb54ddd3b1c43e80c10310f97dad2a4d0dd0ae5e64fb972362add338e49f50aaffe18e58d98b59a3af32e4210b8af3178dc23e'
  is: 0x
  for:
  - what
- id: permit-bad
  call: '0x4206931337d10a6a551bd3f1c45cc0c48d9ec139'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x3bdfe0beb5cae5d340ee10c2788ae0ecd02b826c'
  - '0x00000000000000000000000000000000000000b2'
  - '2'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x2810288414294ee0cdf14218cddb54ddd3b1c43e80c10310f97dad2a4d0dd0ae'
  - '0x5e64fb972362add338e49f50aaffe18e58d98b59a3af32e4210b8af3178dc23e'
  reverts_with: Invalid signature
  says: the same call with the amount changed reverts with Invalid signature
  for:
  - what
- id: approve-code
  call: '0x4206931337d10a6a551bd3f1c45cc0c48d9ec139'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b2'
  - '1'
  from: '0x3bdfe0beb5cae5d340ee10c2788ae0ecd02b826c'
  is: true
  override:
    '0x3bdfe0beb5cae5d340ee10c2788ae0ecd02b826c':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an account holding code that returns the ERC-1271 magic value calls approve directly and it returns true
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x42069313, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: 'agree: justification: states the compare and the approve line but not why INFORMATIONAL (wording only)'
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Line 141 compares the ecrecover result with the owner; the owner''s direct
    approve is declared at line 48. (candidate); the refuter was agree, with these remarks the reader accepted as
    wording or stated limits: justification: states the compare and the approve line but not why INFORMATIONAL (wording
    only).'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit-body (whole function 134-144, has ecrecover(), permit-cmp (line 141 comparison with owner), no1271 (selector absent), approve-hdr/approve-act/core-act (direct approve, line 48, sets allowance), supply 0, permit-ok/permit-bad reads. Source has no second signed function. Rule 6: card states only reads and keeps the deadline question open as a candidate."
  claims: "913431c8a6380a11659bf4fe6b5b19b4665723a468ce94c83f7ccc35cac74ada"
related: []
---

## What happens

Line 140 recovers the permit signer with ecrecover and line 141 requires it to equal the owner. Selector 1626ba7e is absent from the runtime code. The holder's direct approve call is declared at line 48. Total supply reads 0; permit with a valid signature does not revert.

## Evidence

- [permit](https://etherscan.io/address/0x4206931337d10a6a551bd3f1c45cc0c48d9ec139#code) compares the ecrecover result with the owner argument.
- [approve](https://etherscan.io/address/0x4206931337d10a6a551bd3f1c45cc0c48d9ec139#code) sets the caller's allowance.

## Reviewer notes

### Mechanism

permit-hdr, permit-body and permit-cmp show the signed path: ecrecover of the signing hash is compared with the owner argument, then permit-act calls approveCore. approve-hdr, approve-act and core-act show approve setting the caller's allowance. no1271 shows the selector absent. permit-ok and permit-bad show permit runs for a valid signature and rejects a changed amount; approve-code shows the direct call returning true from an account holding code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no1271 reads selector 1626ba7e absent from the runtime code.

### Questions

- Whether any holder's permit deadline is still ahead is a caller input and was not read; deadline shows the guard line.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
