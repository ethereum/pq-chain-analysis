---
id: arthshares-bd2293e5-signed-shortcut-lost
format: 2
title: Permit recovers the signer with ECDSA and compares the address
status: candidate
severity: INFORMATIONAL
justification: Permit recovers the signer with ecrecover and compares it with target; approve is a direct call for
  the same act.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd2293e56689cf88f89264a779d30204d69a453c'
  name: ARTHShares
  code: verified
  code_url: https://etherscan.io/address/0xbd2293e56689cf88f89264a779d30204d69a453c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf3e93823f2c898044569d14c812d8c851ed08e9d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: permit-head
  source: '0xbd2293e56689cf88f89264a779d30204d69a453c'
  file: /Users/enamakel/Work/mahadao/arthcoin/arthcoin-v2/contracts/ERC20/AnyswapV4Token.sol
  has: function permit(
  says: line 152 declares permit
  line: 152
  for:
  - what
- id: permit-body
  source: '0xbd2293e56689cf88f89264a779d30204d69a453c'
  file: /Users/enamakel/Work/mahadao/arthcoin/arthcoin-v2/contracts/ERC20/AnyswapV4Token.sol
  has: _verifyEIP712(target, hashStruct, v, r, s) ||
  says: the whole permit function checks the signature with _verifyEIP712 or _verifyPersonalSign
  lines:
  - 152
  - 182
  for:
  - evidence-1
  - justification
  - what
- id: rec-712
  source: '0xbd2293e56689cf88f89264a779d30204d69a453c'
  file: /Users/enamakel/Work/mahadao/arthcoin/arthcoin-v2/contracts/ERC20/AnyswapV4Token.sol
  has: address signer = ecrecover(hash, v, r, s);
  says: the whole _verifyEIP712 function recovers the signer with ecrecover
  lines:
  - 208
  - 222
  for:
  - justification
  - what
- id: cmp-712
  source: '0xbd2293e56689cf88f89264a779d30204d69a453c'
  file: /Users/enamakel/Work/mahadao/arthcoin/arthcoin-v2/contracts/ERC20/AnyswapV4Token.sol
  has: return (signer != address(0) && signer == target);
  says: line 221 compares the recovered address with target
  line: 221
  for:
  - justification
  - what
- id: rec-ps
  source: '0xbd2293e56689cf88f89264a779d30204d69a453c'
  file: /Users/enamakel/Work/mahadao/arthcoin/arthcoin-v2/contracts/ERC20/AnyswapV4Token.sol
  has: address signer = ecrecover(hash, v, r, s);
  says: the whole _verifyPersonalSign function recovers the signer with ecrecover
  lines:
  - 232
  - 242
  for:
  - what
- id: cmp-ps
  source: '0xbd2293e56689cf88f89264a779d30204d69a453c'
  file: /Users/enamakel/Work/mahadao/arthcoin/arthcoin-v2/contracts/ERC20/AnyswapV4Token.sol
  has: return (signer != address(0) && signer == target);
  says: line 241 compares the recovered address with target
  line: 241
  for:
  - what
- id: act
  source: '0xbd2293e56689cf88f89264a779d30204d69a453c'
  file: /Users/enamakel/Work/mahadao/arthcoin/arthcoin-v2/contracts/ERC20/AnyswapV4Token.sol
  has: _approve(target, spender, value);
  says: line 180 approves for target
  line: 180
  for:
  - evidence-1
  - justification
  - what
- id: approve-head
  source: '0xbd2293e56689cf88f89264a779d30204d69a453c'
  file: /Users/enamakel/Work/mahadao/arthcoin/arthcoin-v2/contracts/ERC20/ERC20Custom.sol
  has: function approve(address spender, uint256 amount)
  says: line 140 declares approve
  line: 140
  for:
  - what
- id: approve-act
  source: '0xbd2293e56689cf88f89264a779d30204d69a453c'
  file: /Users/enamakel/Work/mahadao/arthcoin/arthcoin-v2/contracts/ERC20/ERC20Custom.sol
  has: _approve(_msgSender(), spender, amount);
  says: line 146 approves for the caller
  line: 146
  for:
  - justification
  - what
- id: twh-head
  source: '0xbd2293e56689cf88f89264a779d30204d69a453c'
  file: /Users/enamakel/Work/mahadao/arthcoin/arthcoin-v2/contracts/ERC20/AnyswapV4Token.sol
  has: function transferWithPermit(
  says: line 113 declares transferWithPermit
  line: 113
  for:
  - notes
- id: name-line
  source: '0xbd2293e56689cf88f89264a779d30204d69a453c'
  file: /Users/enamakel/Work/mahadao/arthcoin/arthcoin-v2/contracts/ARTHX/ARTHX.sol
  has: contract ARTHShares is AnyswapV4Token, IARTHX {
  says: line 21 declares the contract
  line: 21
  for:
  - name
- id: no1271
  bytecode: '0xbd2293e56689cf88f89264a779d30204d69a453c'
  has: 1626ba7e
  absent: true
  says: the runtime holds no 1626ba7e bytes
  for:
  - what
- id: supply
  call: '0xbd2293e56689cf88f89264a779d30204d69a453c'
  fn: totalSupply()(uint256)
  args: []
  is: '3404132751289640000000000'
  says: total supply reads 3404132751289640000000000
  for:
  - what
- id: paused
  call: '0xbd2293e56689cf88f89264a779d30204d69a453c'
  fn: paused()(bool)
  args: []
  is: 'true'
  says: paused reads true
  for:
  - what
- id: valid
  call: '0xbd2293e56689cf88f89264a779d30204d69a453c'
  data: '0xd505accf000000000000000000000000eeaf58552f108e2cb2e0211d139944b1a99fa2af000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bf1057b57e9ba40eae843a51769d4a4710a1b787e768df576182d768d68458460270cbb3357e633dff8650f4e466c695e78c906f17c7da2a88477a6aec2def266'
  is: 0x
  says: permit with a signature of a throwaway key returns
  for:
  - what
- id: changed
  call: '0xbd2293e56689cf88f89264a779d30204d69a453c'
  data: '0xd505accf000000000000000000000000eeaf58552f108e2cb2e0211d139944b1a99fa2af000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bf1057b57e9ba40eae843a51769d4a4710a1b787e768df576182d768d68458460270cbb3357e633dff8650f4e466c695e78c906f17c7da2a88477a6aec2def266'
  reverts: true
  says: the same call with a changed value reverts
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
- who: r-0xbd2293e5, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers the signer with ecrecover and compares it with target; approve
    is a direct call for the same act. (candidate); the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit (lines 152-182) calls _verifyEIP712/_verifyPersonalSign, both recover with ecrecover and compare with target (lines 221, 241), then _approve(target,...) at line 180; approve (ERC20Custom 140-146) approves for the caller and the source shows no pause modifier on either; supply, paused, valid and changed reads match. paused reads true yet permit returns at the block, so the signed path is live; transferWithPermit is named as an open question of a candidate."
  claims: "29f65b18c4acf888c21f3a26ac1d71d0aad5600b44b44bc95d1b50bfe75b721e"
related: []
---

## What happens

permit recovers the signer with ecrecover, compares the address with target, then approves. approve approves for the caller. Total supply reads 3404132751289640000000000 and paused reads true; permit returns for a valid signature and reverts for a changed value.

## Evidence

- [permit](https://etherscan.io/address/0xbd2293e56689cf88f89264a779d30204d69a453c#code) checks the signature with _verifyEIP712 or _verifyPersonalSign, then approves.

## Reviewer notes

### Mechanism

permit-body calls the two checks; rec-712 and rec-ps recover with ecrecover; cmp-712 and cmp-ps compare the address with target; act approves; approve-act is the direct twin; no1271 reads no 1626ba7e bytes; valid and changed show the call runs.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no1271 reads no 1626ba7e bytes.

### Questions

- transferWithPermit (twh-head) is a second signed function; its direct twin and whether it can run while paused reads true were not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
