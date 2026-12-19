---
id: contract-0803adec-signed-shortcut-lost
format: 2
title: TestTrust holders whose accounts take real code lose their signed approvals
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x0803adecda232646ad96a071a61496ecae6e1e06"
  name: TestTrust
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0803adecda232646ad96a071a61496ecae6e1e06#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x563cd6d2aee8dec38aa4a61ab483c1a29b13bd6f"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Ask holders whose accounts take real code to approve directly, then burn with burnFrom instead of burnWithPermit.
evidence_level: bytecode
checks:
- id: name
  call: "0x0803adecda232646ad96a071a61496ecae6e1e06"
  fn: name()(string)
  is: TestTrust
  says: the token is named TestTrust
  for: [name, what]
- id: supply
  call: "0x0803adecda232646ad96a071a61496ecae6e1e06"
  fn: totalSupply()(uint256)
  is: 6
  says: 6 tokens exist at the block
  for: [notes]
- id: decimals
  call: "0x0803adecda232646ad96a071a61496ecae6e1e06"
  fn: decimals()(uint8)
  is: 0
  says: the token has no decimals
  for: [notes]
- id: mint-log
  logs: "0x0803adecda232646ad96a071a61496ecae6e1e06"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 24599505
  to: 24599505
  topics:
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - "0x000000000000000000000000194e4c987d86681291f977f559921a995c118f62"
  count: 1
  has: "0000000000000000000000000000000000000000000000000000000000000006"
  says: the 6 tokens were minted to one holder in block 24,599,505
  for: [notes]
- id: holder-balance
  call: "0x0803adecda232646ad96a071a61496ecae6e1e06"
  fn: balanceOf(address)(uint256)
  args: ["0x194e4c987d86681291f977f559921a995c118f62"]
  is: 6
  says: that holder keeps all 6 tokens at the block
  for: [whose, notes]
- id: holder-code
  code: "0x194e4c987d86681291f977f559921a995c118f62"
  is: empty
  says: the holder is an account without code
  for: [notes]
- id: permit-fn
  selector: "0x0803adecda232646ad96a071a61496ecae6e1e06"
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for: [what]
- id: approve-fn
  selector: "0x0803adecda232646ad96a071a61496ecae6e1e06"
  fn: approve(address,uint256)
  says: the code has the approve function
  for: [what, action]
- id: bwp-fn
  selector: "0x0803adecda232646ad96a071a61496ecae6e1e06"
  fn: burnWithPermit(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has burnWithPermit
  for: [what]
- id: permit-badsig
  call: "0x0803adecda232646ad96a071a61496ecae6e1e06"
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - "0x194e4c987d86681291f977f559921a995c118f62"
  - "0x563cd6d2aee8dec38aa4a61ab483c1a29b13bd6f"
  - "1"
  - "115792089237316195423570985008687907853269984665640564039457584007913129639935"
  - "28"
  - "0x833d96ba014589b9ddf6753966e04572b9fa9089bce1f905a60260449e3ec7c9"
  - "0x59ebd322b3391a9245f7bec17ee16b833da0d7bad70309b968f76be80cb20b3b"
  from: "0x194e4c987d86681291f977f559921a995c118f62"
  reverts_with: "0x4b800e46000000000000000000000000638bc6ee53b2096c1a599da44afc579572fae703000000000000000000000000194e4c987d86681291f977f559921a995c118f62"
  says: permit recovers a signer and reverts with ERC2612InvalidSigner when it is not the holder
  for: [evidence-1, justification, what]
- id: bwp-badsig
  call: "0x0803adecda232646ad96a071a61496ecae6e1e06"
  fn: burnWithPermit(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - "0x194e4c987d86681291f977f559921a995c118f62"
  - "1"
  - "115792089237316195423570985008687907853269984665640564039457584007913129639935"
  - "28"
  - "0x833d96ba014589b9ddf6753966e04572b9fa9089bce1f905a60260449e3ec7c9"
  - "0x59ebd322b3391a9245f7bec17ee16b833da0d7bad70309b968f76be80cb20b3b"
  from: "0x563cd6d2aee8dec38aa4a61ab483c1a29b13bd6f"
  reverts_with: "0x4b800e46000000000000000000000000638bc6ee53b2096c1a599da44afc579572fae703000000000000000000000000194e4c987d86681291f977f559921a995c118f62"
  says: burnWithPermit called by the owner recovers a signer and reverts with ERC2612InvalidSigner when it is not
    the holder
  for: [evidence-1, justification, what]
- id: bwp-owner-only
  call: "0x0803adecda232646ad96a071a61496ecae6e1e06"
  fn: burnWithPermit(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - "0x194e4c987d86681291f977f559921a995c118f62"
  - "1"
  - "115792089237316195423570985008687907853269984665640564039457584007913129639935"
  - "28"
  - "0x833d96ba014589b9ddf6753966e04572b9fa9089bce1f905a60260449e3ec7c9"
  - "0x59ebd322b3391a9245f7bec17ee16b833da0d7bad70309b968f76be80cb20b3b"
  from: "0x194e4c987d86681291f977f559921a995c118f62"
  reverts_with: "0x118cdaa7"
  says: burnWithPermit reverts with OwnableUnauthorizedAccount for a caller that is not the owner
  for: [action, what]
- id: mint-owner-only
  call: "0x0803adecda232646ad96a071a61496ecae6e1e06"
  fn: mint(address,uint256)()
  args: ["0x194e4c987d86681291f977f559921a995c118f62", "1"]
  from: "0x194e4c987d86681291f977f559921a995c118f62"
  reverts_with: "0x118cdaa7"
  says: mint reverts with OwnableUnauthorizedAccount for a caller that is not the owner
  for: [notes]
- id: owner
  call: "0x0803adecda232646ad96a071a61496ecae6e1e06"
  fn: owner()(address)
  is: "0x563cd6d2aee8dec38aa4a61ab483c1a29b13bd6f"
  says: the owner at the block
  for: [notes]
- id: owner-code
  code: "0x563cd6d2aee8dec38aa4a61ab483c1a29b13bd6f"
  is: empty
  says: the owner is an account without code
  for: [notes]
- id: owner-nonce
  nonce: "0x563cd6d2aee8dec38aa4a61ab483c1a29b13bd6f"
  min: 146
  says: the owner has sent 146 transactions
  for: [notes]
- id: no-pause
  bytecode: "0x0803adecda232646ad96a071a61496ecae6e1e06"
  has: 5c975abb
  absent: true
  says: the code holds no pausable paused() selector
  for: [what, notes]
- id: no-1271
  bytecode: "0x0803adecda232646ad96a071a61496ecae6e1e06"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [evidence-1, what]
- id: no-1271-oz
  bytecode: "0x0803adecda232646ad96a071a61496ecae6e1e06"
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector
  for: [evidence-1, what]
- id: no-1271-legacy
  bytecode: "0x0803adecda232646ad96a071a61496ecae6e1e06"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [evidence-1, what]
- id: approve-direct
  call: "0x0803adecda232646ad96a071a61496ecae6e1e06"
  fn: approve(address,uint256)(bool)
  args: ["0x563cd6d2aee8dec38aa4a61ab483c1a29b13bd6f", "1"]
  from: "0x194e4c987d86681291f977f559921a995c118f62"
  is: true
  says: the holder can approve the owner by a direct call without a signature
  for: [action, justification, what]
- id: burnfrom-allowance
  call: "0x0803adecda232646ad96a071a61496ecae6e1e06"
  fn: burnFrom(address,uint256)()
  args: ["0x194e4c987d86681291f977f559921a995c118f62", "1"]
  from: "0x563cd6d2aee8dec38aa4a61ab483c1a29b13bd6f"
  reverts_with: "0xfb8f41b2"
  says: "burnFrom spends an allowance: without one it reverts with ERC20InsufficientAllowance"
  for: [action, justification, what]
sources:
- study: eip-8151-impact
  who: "skylenet:T-01a262f8"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and burnWithPermit check only the recovered signer (permit-badsig, bwp-badsig; no 1271 selectors), approve/burnFrom stay (approve-direct, burnfrom-allowance); live state read (supply 6, no pause)."
  claims: "a170529f94fb8ffeaa68f9dcf5392ebaa6b1e5500661cdf69201605196ee4c1a"
related: [contract-3f428c5f-signed-shortcut-lost]
---

## What happens

The TestTrust token is live: 6 tokens exist, held by one account, and nothing pauses it. A holder can approve by an ECDSA-signed permit, and the owner burns tokens with burnWithPermit on the holder's signature. A holder whose account takes real code loses both; a direct approve with burnFrom stays.

## Evidence

- [The code](https://etherscan.io/address/0x0803adecda232646ad96a071a61496ecae6e1e06#code) is unverified; permit and burnWithPermit check only the recovered signer, never the account.

## Reviewer notes

### Mechanism

The code is unverified; it is an ERC-20 with permit, Ownable and a custom burnWithPermit. Both permit and burnWithPermit recover the signer of an EIP-712 digest and revert with ERC2612InvalidSigner(recovered, holder) when it is not the holder (calls with a wrong signature at the block). burnWithPermit and mint are owner-only (OwnableUnauthorizedAccount for any other caller). Under EIP-8151 the recovery returns no address for an account with real code, so such a holder's signatures are refused; an EIP-7702 delegation still recovers. The holder can still call approve itself, after which the owner's burnFrom spends that allowance (without one it reverts with ERC20InsufficientAllowance).

### Checks

- State at the block: 6 tokens with no decimals, all minted in block 24,599,505 to 0x194e4c987d86681291f977f559921a995c118f62, which still holds them and has no code. The token is live: no pause function is in the code, and the owner, an account without code that has sent 146 transactions, can mint more.
- Ruled out: an ERC-1271 path: neither 1626ba7e, its shifted form 0b135d3f, nor the legacy 20c13b0b is in the code.
- Ruled out: a rated issue: burnWithPermit uses a signature the owner submits at once, which the holder can refuse to give, so nothing another party already holds is checked later.
- Not read: activity in the 90 days to the block.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-12: #1971: re-read at the block; mint log narrowed to its block, pause check added, comparison and first-blocks wording removed, state (live, no pause, owner can mint) stated.
- 2026-12-12: #1971: second reader kept it a candidate (unverified code) after an independent reviewer pass.
