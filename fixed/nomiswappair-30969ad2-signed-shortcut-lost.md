---
id: nomiswappair-30969ad2-signed-shortcut-lost
format: 2
title: NMX-LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30969ad2269d9b60f32a7f83809af11bbd833225'
  name: NomiswapPair
  code: verified
  code_url: https://etherscan.io/address/0x30969ad2269d9b60f32a7f83809af11bbd833225#code
  copies: 5
  family: 8ad45fcd5f1123995a680a0510f53ebb
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: symbol
  call: '0x30969ad2269d9b60f32a7f83809af11bbd833225'
  fn: symbol()(string)
  is: NMX-LP
  says: the token's symbol is NMX-LP
  for:
  - what
- id: supply
  call: '0x30969ad2269d9b60f32a7f83809af11bbd833225'
  fn: totalSupply()(uint256)
  is: 145100000000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: burned
  call: '0x30969ad2269d9b60f32a7f83809af11bbd833225'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: only 1,000 units sit at the zero address; the rest are held by others
  for:
  - notes
- id: permit-ok
  call: '0x30969ad2269d9b60f32a7f83809af11bbd833225'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 1900000000
  - 27
  - '0x33934c67d1535686c1c9c50dd64f0f2e348d12f0aee0d3f4206ce7cb52d3acd1'
  - '0x49880e2b0d9ce428408f55145a39f66cfbf8750122b1f915996e363f26938da2'
  is: ''
  says: a permit that the owner's own key signed (private key 1, ECDSA) is accepted
  for:
  - evidence-1
  - justification
  - what
- id: permit-other-owner
  call: '0x30969ad2269d9b60f32a7f83809af11bbd833225'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 1900000000
  - 27
  - '0x33934c67d1535686c1c9c50dd64f0f2e348d12f0aee0d3f4206ce7cb52d3acd1'
  - '0x49880e2b0d9ce428408f55145a39f66cfbf8750122b1f915996e363f26938da2'
  reverts_with: 'Nomiswap: INVALID_SIGNATURE'
  says: 'the same signature for another owner is refused: the recovered signer must be the owner'
  for:
  - evidence-1
  - what
- id: delegated
  code: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: delegation
  says: the owner whose permit is accepted holds an EIP-7702 delegation at the block
  for:
  - what
- id: approve-call
  call: '0x30969ad2269d9b60f32a7f83809af11bbd833225'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a direct approve by any caller succeeds without a signature
  for:
  - evidence-2
- id: name-src
  source: '0x30969ad2269d9b60f32a7f83809af11bbd833225'
  file: NomiswapPair.sol
  line: 263
  has: contract NomiswapPair is INomiswapPair, NomiswapERC20 {
  says: the verified contract is NomiswapPair
  for:
  - name
- id: permit-src
  source: '0x30969ad2269d9b60f32a7f83809af11bbd833225'
  file: NomiswapPair.sol
  line: 171
  has: function permit(address owner, address spender, uint value, uint deadline, uint8 v, bytes32 r, bytes32 s)
    external {
  says: permit is defined here
  for:
  - what
- id: recover-src
  source: '0x30969ad2269d9b60f32a7f83809af11bbd833225'
  file: NomiswapPair.sol
  lines:
  - 180
  - 181
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - what
- id: match-src
  source: '0x30969ad2269d9b60f32a7f83809af11bbd833225'
  file: NomiswapPair.sol
  line: 181
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''Nomiswap: INVALID_SIGNATURE'');'
  says: the recovered address must be the owner; there is no other branch
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x30969ad2269d9b60f32a7f83809af11bbd833225'
  file: NomiswapPair.sol
  lines:
  - 153
  - 155
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-30969ad2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NomiswapPair (now verified on Sourcify): permit requires the recovered signer to equal the owner
    (lines 180-181), no ERC-1271 branch; approve (lines 153-155) stays direct: migration notice, INFORMATIONAL (PQ-19),
    down from the study''s LOW. The refuter agreed with the bytecode draft; verify_card later rejected it because
    the source is now verified; the card was rewritten from the verified source and resubmitted (accepted).'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NomiswapPair.sol:171-182 permit requires ecrecover == owner with no other branch, approve (153-155) is direct; permit-ok, permit-other-owner, approve-call and name/code re-reads pass"
  claims: "324942dd315b1bd22a331d7428d83179131b10bea704ae6129159be9a7fef6e4"
related: []
---

## What happens

The NMX-LP token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://repo.sourcify.dev/contracts/full_match/1/0x30969ad2269d9b60f32a7f83809af11bbd833225/) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://repo.sourcify.dev/contracts/full_match/1/0x30969ad2269d9b60f32a7f83809af11bbd833225/) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (NomiswapPair.sol, line 171) reverts with EXPIRED past the deadline (line 172), builds the EIP-2612 digest from DOMAIN_SEPARATOR, PERMIT_TYPEHASH and the owner's nonce (lines 173-179), recovers the signer with ecrecover (line 180) and requires it to be non-zero and equal to the owner argument (line 181) before setting the allowance. There is no ERC-1271 or code-test branch. approve (lines 153-155) sets the caller's own allowance with no signature. At the block, a permit signed by private key 1 for its own address (owner 0x7e5f...5bdf, nonce 0, deadline 1,900,000,000) succeeds, and the same signature naming another owner reverts with INVALID_SIGNATURE. That owner holds an EIP-7702 delegation, so a delegated account recovers; EIP-8151 keeps that, and only owners whose accounts take real code lose permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: permit (lines 171-183) has no such branch.
- Ruled out: an unused address: totalSupply() is 145,100,000,000 base units, of which 1,000 sit at the zero address, so other holders exist; no transaction called it in the 90 days to the block.
- Ruled out: a rated issue: the gas of the recovery is not a fixed small amount in the scanner's reading (no constant found), and no replays exist for this code.
- Ruled out: the other 4 addresses with this code: not read here; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
