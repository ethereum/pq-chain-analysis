---
id: contract-db1f3d86-signed-shortcut-lost
format: 2
title: Token holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only holders who move their accounts to real code lose permit; approve stays open to them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb1f3d86b013a427923a5506fb495ffc2a5b0643'
  code: bytecode
  code_url: https://etherscan.io/address/0xdb1f3d86b013a427923a5506fb495ffc2a5b0643#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4b9f37c926cc1cf0b4b7037b97a55332414cabdd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to call approve instead of permit once their accounts take real code; an EIP-7702 delegation
  keeps permit.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0xdb1f3d86b013a427923a5506fb495ffc2a5b0643'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has a permit function
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0xdb1f3d86b013a427923a5506fb495ffc2a5b0643'
  fn: approve(address,uint256)
  says: the token has approve
  for:
  - what
- id: ecr
  bytecode: '0xdb1f3d86b013a427923a5506fb495ffc2a5b0643'
  has: 60019060a0016020604051602081039080840390855afa
  says: permit calls the ecrecover precompile (address 1) by STATICCALL with all remaining gas (offset 0x0979)
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xdb1f3d86b013a427923a5506fb495ffc2a5b0643'
  has: 886001600160a01b0316816001600160a01b03161480156109d357506001600160a01b0381161515
  says: the recovered address must equal the owner argument and be non-zero (offset 0x09ab)
  for:
  - evidence-1
  - justification
  - what
- id: inv-str
  bytecode: '0xdb1f3d86b013a427923a5506fb495ffc2a5b0643'
  has: 721151d38e881a5b9d985b1a59081c195c9b5a5d
  says: 'a failed comparison reverts with ''EGN: invalid permit'' (the string shifted left 0x6a bits)'
  for:
  - evidence-1
- id: deadline
  bytecode: '0xdb1f3d86b013a427923a5506fb495ffc2a5b0643'
  has: 5b8342111561086b57
  says: permit starts by comparing block.timestamp with the deadline argument (offset 0x0825), not with a pause
    flag
  for:
  - notes
- id: nonce-slot
  bytecode: '0xdb1f3d86b013a427923a5506fb495ffc2a5b0643'
  has: 6004546001600160a01b0388165f9081526005602052604081208054
  says: permit reads the domain separator from slot 4 and the owner's nonce from mapping slot 5
  for:
  - notes
- id: appr-body
  bytecode: '0xdb1f3d86b013a427923a5506fb495ffc2a5b0643'
  has: 5b335f8181526003602090815260408083206001600160a01b0387168085529252808320859055
  says: approve writes allowance[msg.sender][spender] (slot 3) directly, with no signature (offset 0x0341)
  for:
  - action
  - what
- id: no1271
  bytecode: '0xdb1f3d86b013a427923a5506fb495ffc2a5b0643'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - evidence-1
  - justification
  - what
- id: no1271s
  bytecode: '0xdb1f3d86b013a427923a5506fb495ffc2a5b0643'
  has: 2c4d74fc
  absent: true
  says: the ERC-1271 selector shifted left one bit is not in the code either
  for:
  - evidence-1
  - what
- id: owner-only
  bytecode: '0xdb1f3d86b013a427923a5506fb495ffc2a5b0643'
  has: 6001546001600160a01b031633146103e057
  says: setPaused requires msg.sender to be the owner in slot 1
  for:
  - notes
- id: pause-set
  bytecode: '0xdb1f3d86b013a427923a5506fb495ffc2a5b0643'
  has: 5b60018054911515600160a01b0260ff60a01b19909216919091179055
  says: setPaused writes the paused flag at bit 160 of slot 1
  for:
  - notes
- id: permit-live
  call: '0xdb1f3d86b013a427923a5506fb495ffc2a5b0643'
  data: '0xd505accf00000000000000000000000030a381142336cd55a7ad5f99013f84ccacc9eca1000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000001ca040d4f3fc264513a20ff8694142bdbb08f331d645dfac805c212849ca305ebe36cdedeef1c2d1d47044235540f8b87df95672bf15688f8bdc0d23ba2e8210d6'
  is: 0x
  says: 'a permit signed with ECDSA by a fresh key (value 1, spender 0xdead) succeeds at the block: the signed path
    is open'
  for:
  - evidence-2
  - what
- id: approve-live
  call: '0xdb1f3d86b013a427923a5506fb495ffc2a5b0643'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x30a381142336cd55A7ad5F99013f84ccacc9eCA1'
  is: true
  says: the same account sets the same allowance by a direct approve call at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0xdb1f3d86b013a427923a5506fb495ffc2a5b0643'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block, so an allowance can be spent
  for:
  - what
- id: supply
  call: '0xdb1f3d86b013a427923a5506fb495ffc2a5b0643'
  fn: totalSupply()(uint256)
  is: '2000000000000000000004366000000000000000000'
  says: 'tokens have been minted: the token is set up and in use at this address'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-db1f3d86, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): Token holders lose permit once their accounts
    take real code. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show permit's ecrecover must equal owner with no ERC-1271; node calls show permit and direct approve both succeed at the block and paused() is false; no other card for this address."
  claims: "8e2f4bd806a8b75f27e0cfcf739bb8c5503d891cbbb0d37b3531ada11b1a2ceb"
related: []
---

## What happens

This token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. Permit is open at the block, and transfers are not paused.

## Evidence

- In the unverified [code](https://etherscan.io/address/0xdb1f3d86b013a427923a5506fb495ffc2a5b0643#code), permit recovers the signer with ECDSA, requires the owner in the call, and asks no ERC-1271.
- At the block, a permit signed by a fresh key goes through in a call, and approve from that account returns true ([code](https://etherscan.io/address/0xdb1f3d86b013a427923a5506fb495ffc2a5b0643#code)).

## Reviewer notes

### Mechanism

Unverified runtime, read from bytecode. permit (0xd505accf) jumps to 0x0825: it reverts 'EGN: permit expired' when block.timestamp > deadline, reads the domain separator (slot 4) and nonces[owner] (slot 5) and increments the nonce, builds the EIP-712 digest with the standard Permit typehash, calls the ecrecover precompile with all remaining gas (0x098f), and reverts 'EGN: invalid permit' unless the recovered address equals owner and is not zero; it then writes allowance[owner][spender] (slot 3) and emits Approval. A permit signed by a fresh key for chain 1 and this address goes through in a call at the block, so no pause or other flag closes the path. approve (0x095ea7b3, at 0x0341) writes allowance[msg.sender][spender] with no signature. transfer and transferFrom revert while paused (slot 1, bit 160); setPaused (0x16c38b3c) is owner-only; paused() is false at the block. totalSupply() is above zero at the block, so the token is set up and in use at this address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor its shifted form is in the runtime.
- Ruled out: a fixed gas amount: the precompile call passes GAS, so the higher recovery price does not break permit.
- Ruled out: a signature relied on later: permit checks the signature in the same call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
