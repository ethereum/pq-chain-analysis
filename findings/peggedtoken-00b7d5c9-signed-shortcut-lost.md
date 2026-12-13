---
id: peggedtoken-00b7d5c9-signed-shortcut-lost
format: 2
title: Vetro BTC permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00b7d5c938f5be54bbac796fe8615bc8ae11e960'
  name: PeggedToken
  code: verified
  code_url: https://etherscan.io/address/0x00b7d5c938f5be54bbac796fe8615bc8ae11e960#code
  copies: 7
  family: 0af8c5e5b792c72f7ed8ebe376d3d592
  upgradeable: 'no'
  admin: '0xe173b056ef552c7322040703ddfc1e0638a575d3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not permit, once a holder's account runs real code.
evidence_level: source
checks:
- id: permit
  source: '0x00b7d5c938f5be54bbac796fe8615bc8ae11e960'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 60
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and compares it with the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x00b7d5c938f5be54bbac796fe8615bc8ae11e960'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 122
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by direct call, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x00b7d5c938f5be54bbac796fe8615bc8ae11e960'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no token has been minted at the block
  for:
  - what
- id: gateway
  call: '0x00b7d5c938f5be54bbac796fe8615bc8ae11e960'
  fn: gateway()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: no minter (gateway) is set at the block
  for:
  - what
- id: mint
  source: '0x00b7d5c938f5be54bbac796fe8615bc8ae11e960'
  file: src/PeggedToken.sol
  lines:
  - 59
  - 61
  has: if (msg.sender != gateway) revert CallerIsNotGateway(msg.sender);
  says: only the gateway can mint
  for:
  - what
- id: setgw
  source: '0x00b7d5c938f5be54bbac796fe8615bc8ae11e960'
  file: src/PeggedToken.sol
  lines:
  - 77
  - 83
  has: function updateGateway(address newGateway_) external onlyOwner {
  says: the owner can set the gateway
  for:
  - what
- id: owner
  call: '0x00b7d5c938f5be54bbac796fe8615bc8ae11e960'
  fn: owner()(address)
  args: []
  is: '0xe173b056ef552c7322040703ddfc1e0638a575d3'
  says: the owner at the block
  for:
  - what
- id: ownernonce
  nonce: '0xe173b056ef552c7322040703ddfc1e0638a575d3'
  min: 255
  says: the owner is an account that has sent transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00b7d5c9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x00b7d5c9 is Vetro BTC (PeggedToken, verified): OpenZeppelin permit recovers the owner with
    ECDSA only, with no ERC-1271 path, so a holder whose account takes real code loses permit; approve stays open.
    Dormant at the block: supply 0 and no gateway set, but the live owner can set a treasury and gateway, so the
    path can reopen. PQ-19, INFORMATIONAL (re-rated from LOW). Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit is ECDSA-only and requires signer==owner (ERC20Permit.sol:59-60), no ERC-1271; direct approve remains (ERC20.sol:120-122); node confirms supply 0, gateway unset, live owner"
  claims: "e0091e344fec08f63e58dc32fa39f28588ce8072dcc41184fbe7e698c72b9139"
related: []
---

## What happens

Vetro BTC's permit lets a holder approve a spender with an ECDSA signature. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by direct call stays open. No token exists yet and no minter is set; the owner can set one.

## Evidence

- [permit](https://etherscan.io/address/0x00b7d5c938f5be54bbac796fe8615bc8ae11e960#code) recovers the signer with ECDSA and requires it to equal the holder; approve takes a direct call.

## Reviewer notes

### Mechanism

PeggedToken inherits OpenZeppelin ERC20Permit. permit (ERC20Permit.sol lines 59-60) recovers the EIP-712 signer with ECDSA.recover and reverts unless it equals owner; there is no ERC-1271 branch. Under EIP-8151 the recovery returns nothing for an account with real code, so such a holder cannot use permit. approve (ERC20.sol lines 120-122) sets the allowance for msg.sender with no signature, so the same act stays open by direct call. At the block totalSupply is 0 and gateway is unset; mint (PeggedToken.sol lines 59-61) is gateway-only, and updateGateway (lines 77-83) is onlyOwner and needs a treasury first. The owner is an EOA with 255 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Permit.sol lines 59-60).
- Ruled out: breaks by itself: ECDSA.recover forwards all gas to the precompile, no fixed gas amount; the dossier lists no replays and no recoveries in the trace window.
- Ruled out: path closed for good: supply is 0 and no gateway is set, but the owner (a live EOA) can set a treasury and a gateway, which can then mint.
- Ruled out: other copies: the family has 7 addresses with the same code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
