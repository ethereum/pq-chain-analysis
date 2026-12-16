---
id: tbtc-c065e0cf-signed-shortcut-lost
format: 2
title: Permit recovers its signer with ecrecover; direct approve exists
status: confirmed
severity: INFORMATIONAL
justification: permit recovers with ecrecover and compares with the owner; approve is a direct call; total supply
  reads 0.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc065e0cf9ebdb3dc7d880704b0bb84324ee785f8'
  name: TBTC
  code: verified
  code_url: https://etherscan.io/address/0xc065e0cf9ebdb3dc7d880704b0bb84324ee785f8#code
  copies: 4
  family: 6a1b9edf47df71b32583b71a143606de
  upgradeable: 'no'
  admin: '0x123694886dbf5ac94dda07135349534536d14caf'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name-line
  source: '0xc065e0cf9ebdb3dc7d880704b0bb84324ee785f8'
  file: contracts/token/TBTC.sol
  line: 8
  has: contract TBTC is ERC20WithPermit, MisfundRecovery {
  says: the contract is declared TBTC
  for:
  - name
- id: name-call
  call: '0xc065e0cf9ebdb3dc7d880704b0bb84324ee785f8'
  fn: name()(string)
  is: tBTC v2
  says: name() returns this string
  for:
  - notes
- id: supply
  call: '0xc065e0cf9ebdb3dc7d880704b0bb84324ee785f8'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - justification
  - what
- id: mint-head
  source: '0xc065e0cf9ebdb3dc7d880704b0bb84324ee785f8'
  file: '@thesis/solidity-contracts/contracts/token/ERC20WithPermit.sol'
  line: 162
  has: function mint(address recipient, uint256 amount) external onlyOwner {
  says: mint carries the onlyOwner modifier
  for:
  - what
- id: owner-call
  call: '0xc065e0cf9ebdb3dc7d880704b0bb84324ee785f8'
  fn: owner()(address)
  is: '0x123694886DBf5Ac94DDA07135349534536D14cAf'
  says: owner() reads this address
  for:
  - what
- id: owner-code
  code: '0x123694886dbf5ac94dda07135349534536d14caf'
  is: empty
  says: the owner address has no code at the block
  for:
  - what
- id: permit-head
  source: '0xc065e0cf9ebdb3dc7d880704b0bb84324ee785f8'
  file: '@thesis/solidity-contracts/contracts/token/ERC20WithPermit.sol'
  line: 112
  has: function permit(
  says: permit is declared here
  for:
  - evidence-1
- id: permit-body
  source: '0xc065e0cf9ebdb3dc7d880704b0bb84324ee785f8'
  file: '@thesis/solidity-contracts/contracts/token/ERC20WithPermit.sol'
  lines:
  - 112
  - 156
  has: ecrecover(
  says: the whole permit function calls ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xc065e0cf9ebdb3dc7d880704b0bb84324ee785f8'
  file: '@thesis/solidity-contracts/contracts/token/ERC20WithPermit.sol'
  line: 152
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  says: the recovered address is compared with the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xc065e0cf9ebdb3dc7d880704b0bb84324ee785f8'
  file: '@thesis/solidity-contracts/contracts/token/ERC20WithPermit.sol'
  line: 155
  has: _approve(owner, spender, amount);
  says: permit calls _approve for the owner argument
  for:
  - what
- id: approve-head
  source: '0xc065e0cf9ebdb3dc7d880704b0bb84324ee785f8'
  file: '@thesis/solidity-contracts/contracts/token/ERC20WithPermit.sol'
  line: 235
  has: function approve(address spender, uint256 amount)
  says: approve is declared here
  for:
  - evidence-2
  - what
- id: approve-act
  source: '0xc065e0cf9ebdb3dc7d880704b0bb84324ee785f8'
  file: '@thesis/solidity-contracts/contracts/token/ERC20WithPermit.sol'
  line: 240
  has: _approve(msg.sender, spender, amount);
  says: approve calls _approve for msg.sender
  for:
  - evidence-2
  - justification
  - what
- id: deadline
  source: '0xc065e0cf9ebdb3dc7d880704b0bb84324ee785f8'
  file: '@thesis/solidity-contracts/contracts/token/ERC20WithPermit.sol'
  line: 122
  has: require(deadline >= block.timestamp, "Permission expired");
  says: permit requires the deadline not to be past
  for:
  - notes
- id: no1271
  bytecode: '0xc065e0cf9ebdb3dc7d880704b0bb84324ee785f8'
  has: 1626ba7e
  absent: true
  says: the selector 1626ba7e is absent from the runtime code
  for:
  - notes
- id: permit-ok
  call: '0xc065e0cf9ebdb3dc7d880704b0bb84324ee785f8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x712Cebe66155739CB449b740b5D393f870517A20'
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x6891de8e0c0dff1cc861d6349e1e77cd9165dc0fe0b714a1ffd0998af0cb7815'
  - '0x6550699d53a4a31ce8f4b0912da0c72662238ee41a9f2453527674e3cf343541'
  is: []
  says: permit with a throwaway key's signature over amount 1000 returns
  for:
  - what
- id: permit-bad
  call: '0xc065e0cf9ebdb3dc7d880704b0bb84324ee785f8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x712Cebe66155739CB449b740b5D393f870517A20'
  - '0x00000000000000000000000000000000000000aa'
  - '1001'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x6891de8e0c0dff1cc861d6349e1e77cd9165dc0fe0b714a1ffd0998af0cb7815'
  - '0x6550699d53a4a31ce8f4b0912da0c72662238ee41a9f2453527674e3cf343541'
  reverts_with: Invalid signature
  says: the same call with amount 1001 reverts with Invalid signature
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
- who: r-0xc065e0cf, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers with ecrecover and compares with the owner; approve is a
    direct call; total supply reads 0.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20WithPermit.sol:150-155) ecrecovers and compares with owner then _approve; approve (240) is the direct twin; permit-ok/permit-bad show it runs; supply 0."
  claims: "383f01368e98f964159ffa01c093cab3753386bcfe5ca4a2d98a03024040ef2d"
related: []
---

## What happens

Total supply reads 0; mint has the onlyOwner modifier and the owner address has no code. permit calls ecrecover, compares the recovered address with the owner argument, then calls _approve. A throwaway key's permit signature returns; a changed amount reverts. approve calls _approve for msg.sender.

## Evidence

- [permit](https://etherscan.io/address/0xc065e0cf9ebdb3dc7d880704b0bb84324ee785f8#code) calls ecrecover and compares the recovered address with the owner argument.
- [approve](https://etherscan.io/address/0xc065e0cf9ebdb3dc7d880704b0bb84324ee785f8#code) calls _approve for msg.sender.

## Reviewer notes

### Mechanism

permit-body shows ecrecover in the whole permit function; compare shows the recovered address tested against the owner argument; permit-approve shows _approve. approve-act shows the direct approve. deadline shows the deadline line; permit-ok and permit-bad show the function runs for a valid signature and reverts for a changed amount.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: no1271: the selector 1626ba7e is absent from the runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
