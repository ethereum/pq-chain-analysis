---
id: usdc-9c80195c-signed-shortcut-lost
format: 2
title: Signed approve functions recover the signer with ecrecover
status: candidate
severity: INFORMATIONAL
justification: Three signed approvals recover with ecrecover; the runtime code has no 1626ba7e selector bytes; approve
  is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  name: USDC
  code: verified
  code_url: https://etherscan.io/address/0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  file: permitblindsigning.sol
  has: contract USDC {
  says: the contract declaration line
  line: 4
  for:
  - name
- id: p-head
  source: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  file: permitblindsigning.sol
  has: function permit(
  says: the header of permit
  line: 93
  for:
  - what
- id: p-whole
  source: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  file: permitblindsigning.sol
  has: ecrecover(
  says: permit recovers the signer with ecrecover
  lines:
  - 93
  - 117
  for:
  - evidence-1
  - justification
  - what
- id: p-cmp
  source: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  file: permitblindsigning.sol
  has: require(recoveredAddress == owner, "Invalid signature");
  says: permit requires the recovered address to equal owner
  line: 114
  for:
  - evidence-1
  - what
- id: p-act
  source: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  file: permitblindsigning.sol
  has: _approve(owner, spender, value);
  says: permit approves the spender for owner
  line: 116
  for:
  - what
- id: p-dl
  source: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  file: permitblindsigning.sol
  has: require(block.timestamp <= deadline, "Permit expired");
  says: permit requires the deadline not to have passed
  line: 102
  for:
  - notes
- id: b-head
  source: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  file: permitblindsigning.sol
  has: function blindPermit(
  says: the header of blindPermit
  line: 122
  for:
  - what
- id: b-whole
  source: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  file: permitblindsigning.sol
  has: ecrecover(
  says: blindPermit recovers the signer with ecrecover
  lines:
  - 122
  - 158
  for:
  - evidence-1
  - justification
  - what
- id: b-cmp
  source: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  file: permitblindsigning.sol
  has: require(recoveredAddress == owner, "Invalid blind signature");
  says: blindPermit requires the recovered address to equal owner
  line: 150
  for:
  - evidence-1
  - what
- id: b-act
  source: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  file: permitblindsigning.sol
  has: _approve(owner, spender, value);
  says: blindPermit approves the spender for owner
  line: 157
  for:
  - what
- id: b-dl
  source: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  file: permitblindsigning.sol
  has: require(block.timestamp <= deadline, "Blind permit expired");
  says: blindPermit requires the deadline not to have passed
  line: 132
  for:
  - notes
- id: b-used
  source: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  file: permitblindsigning.sol
  has: require(!usedBlindPermits[permitHash], "Blind permit already used");
  says: blindPermit refuses a permit hash marked used
  line: 134
  for:
  - notes
- id: q-head
  source: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  file: permitblindsigning.sol
  has: function blindPermitPrivate(
  says: the header of blindPermitPrivate
  line: 163
  for:
  - what
- id: q-whole
  source: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  file: permitblindsigning.sol
  has: ecrecover(
  says: blindPermitPrivate recovers the signer with ecrecover
  lines:
  - 163
  - 195
  for:
  - evidence-1
  - justification
  - what
- id: q-cmp
  source: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  file: permitblindsigning.sol
  has: require(recoveredAddress == owner, "Invalid blind signature");
  says: blindPermitPrivate requires the recovered address to equal owner
  line: 188
  for:
  - evidence-1
  - what
- id: q-act
  source: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  file: permitblindsigning.sol
  has: _approve(owner, spender, value);
  says: blindPermitPrivate approves the spender for owner
  line: 194
  for:
  - what
- id: q-dl
  source: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  file: permitblindsigning.sol
  has: require(block.timestamp <= deadline, "Blind permit expired");
  says: blindPermitPrivate requires the deadline not to have passed
  line: 173
  for:
  - notes
- id: q-used
  source: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  file: permitblindsigning.sol
  has: require(!usedBlindPermits[blindHash], "Blind permit already used");
  says: blindPermitPrivate refuses a hash marked used
  line: 175
  for:
  - notes
- id: twin-head
  source: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  file: permitblindsigning.sol
  has: function approve(
  says: the header of approve
  line: 87
  for:
  - evidence-2
  - justification
  - what
- id: twin-act
  source: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  file: permitblindsigning.sol
  has: _approve(msg.sender, spender, amount);
  says: approve approves the spender for the sender
  line: 88
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  has: 1626ba7e
  absent: true
  says: the runtime code contains no 1626ba7e selector bytes
  for:
  - evidence-2
  - justification
- id: supply
  call: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  fn: totalSupply()(uint256)
  is: '1000000000000'
  says: total supply reads 1000000000000
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  is: '0'
  says: the ETH balance reads 0
  for:
  - notes
- id: p-ok
  call: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  data: '0xd505accf00000000000000000000000076629f697fb9021533aa4e6e9a7607b3541ab07300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c3d152b666737e1412fef263b0d539e7ae1d5be44eb40d91413875c8275df35a811fa1a5707833a5c54034e169b7fc596f79220958c5f7938a65a16b2c5cb593e'
  is: 0x
  says: a call with a valid test-key signature returns
  for:
  - what
- id: p-bad
  call: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  data: '0xd505accf00000000000000000000000076629f697fb9021533aa4e6e9a7607b3541ab07300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c3d152b666737e1412fef263b0d539e7ae1d5be44eb40d91413875c8275df35a811fa1a5707833a5c54034e169b7fc596f79220958c5f7938a65a16b2c5cb593e'
  reverts: true
  says: the same call with one argument changed reverts
  for:
  - what
- id: p-stub
  call: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  data: '0xd505accf00000000000000000000000076629f697fb9021533aa4e6e9a7607b3541ab07300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c3d152b666737e1412fef263b0d539e7ae1d5be44eb40d91413875c8275df35a811fa1a5707833a5c54034e169b7fc596f79220958c5f7938a65a16b2c5cb593e'
  reverts: true
  override:
    '0x76629f697fb9021533aa4e6e9a7607b3541ab073':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same changed call reverts when the owner address holds code answering the ERC-1271 magic value
  for:
  - what
- id: b-ok
  call: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  data: '0x542850c800000000000000000000000076629f697fb9021533aa4e6e9a7607b3541ab07300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000ffffffffffffffffac6075a5bf45bdff8faafa4bd680f1ea3d2f413bb015132b193bd7bce18d9d80000000000000000000000000000000000000000000000000000000000000001c02a5f6a200c216d209dc52e5d9e55689d776ce4f20f67396809a7b5ba0f1bd645c073915fcea20bce213289b9f2d3f8599ccdcbda3a7cc2970d60b0449330c74'
  is: 0x
  says: a call with a valid test-key signature returns
  for:
  - what
- id: b-bad
  call: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  data: '0x542850c800000000000000000000000076629f697fb9021533aa4e6e9a7607b3541ab07300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000fffffffffffffffeac6075a5bf45bdff8faafa4bd680f1ea3d2f413bb015132b193bd7bce18d9d80000000000000000000000000000000000000000000000000000000000000001c02a5f6a200c216d209dc52e5d9e55689d776ce4f20f67396809a7b5ba0f1bd645c073915fcea20bce213289b9f2d3f8599ccdcbda3a7cc2970d60b0449330c74'
  reverts: true
  says: the same call with one argument changed reverts
  for:
  - what
- id: b-stub
  call: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  data: '0x542850c800000000000000000000000076629f697fb9021533aa4e6e9a7607b3541ab07300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000fffffffffffffffeac6075a5bf45bdff8faafa4bd680f1ea3d2f413bb015132b193bd7bce18d9d80000000000000000000000000000000000000000000000000000000000000001c02a5f6a200c216d209dc52e5d9e55689d776ce4f20f67396809a7b5ba0f1bd645c073915fcea20bce213289b9f2d3f8599ccdcbda3a7cc2970d60b0449330c74'
  reverts: true
  override:
    '0x76629f697fb9021533aa4e6e9a7607b3541ab073':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same changed call reverts when the owner address holds code answering the ERC-1271 magic value
  for:
  - what
- id: q-ok
  call: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  data: '0x4dacf4c900000000000000000000000076629f697fb9021533aa4e6e9a7607b3541ab07300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000ffffffffffffffff56570de287d73cd1cb6092bb8fdee6173974955fdef345ae579ee9f475ea7432000000000000000000000000000000000000000000000000000000000000001c0aba0ac4de1343cb15ec078dde2f890612fa15dab0f3a537cf6ef80f714cb395511dfe153c096522c5ec0a5bf9f0b8a8492ffec2714042dcedc187534243f283'
  is: 0x
  says: a call with a valid test-key signature returns
  for:
  - what
- id: q-bad
  call: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  data: '0x4dacf4c900000000000000000000000076629f697fb9021533aa4e6e9a7607b3541ab07300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000fffffffffffffffe56570de287d73cd1cb6092bb8fdee6173974955fdef345ae579ee9f475ea7432000000000000000000000000000000000000000000000000000000000000001c0aba0ac4de1343cb15ec078dde2f890612fa15dab0f3a537cf6ef80f714cb395511dfe153c096522c5ec0a5bf9f0b8a8492ffec2714042dcedc187534243f283'
  reverts: true
  says: the same call with one argument changed reverts
  for:
  - what
- id: q-stub
  call: '0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb'
  data: '0x4dacf4c900000000000000000000000076629f697fb9021533aa4e6e9a7607b3541ab07300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000fffffffffffffffe56570de287d73cd1cb6092bb8fdee6173974955fdef345ae579ee9f475ea7432000000000000000000000000000000000000000000000000000000000000001c0aba0ac4de1343cb15ec078dde2f890612fa15dab0f3a537cf6ef80f714cb395511dfe153c096522c5ec0a5bf9f0b8a8492ffec2714042dcedc187534243f283'
  reverts: true
  override:
    '0x76629f697fb9021533aa4e6e9a7607b3541ab073':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same changed call reverts when the owner address holds code answering the ERC-1271 magic value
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
- who: r-0x9c80195c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Three signed approvals recover with ecrecover; the runtime code has no 1626ba7e
    selector bytes; approve is declared. (candidate); the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit, blindPermit, blindPermitPrivate each have ecrecover, owner comparison and _approve lines checked; approve (lines 87-88) is the direct twin; valid call returns live at the block."
  claims: "2d6dbe2d60f64ff43fbc103552a12e38f5ab664c8a74807cc74218cb18ed112f"
related: []
---

## What happens

permit, blindPermit and blindPermitPrivate recover the signer with ecrecover, require it to equal the owner, then approve. A call to approve by the holder is declared. At the block a valid test signature returns and a changed one reverts, also with an ERC-1271 stub at the owner.

## Evidence

- [permit](https://etherscan.io/address/0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb#code) recovers with ecrecover and compares the recovered address with owner; blindPermit and blindPermitPrivate do the same.
- [approve](https://etherscan.io/address/0x9c80195c5a5ae2844bd4ff82cf3529a4115466cb#code) is declared; total supply reads 1000000000000 and the runtime code has no 1626ba7e selector bytes.

## Reviewer notes

### Mechanism

p-whole, b-whole and q-whole show ecrecover in each signed function; p-cmp, b-cmp and q-cmp compare the recovered address with owner; p-act, b-act and q-act approve; twin-act is the direct call. p-ok/p-bad/p-stub, b-ok/b-bad/b-stub and q-ok/q-bad/q-stub are the differentials.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no1271 reads no 1626ba7e selector bytes; p-stub, b-stub and q-stub: a changed call still reverts with an ERC-1271 stub at the owner.
- Ruled out: eth reads 0 for the ETH balance.

### Questions

- Does any other signed function exist? Only the three named were read in the verified source file.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
