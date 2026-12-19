---
id: testtoken-5f9eb663-signed-shortcut-lost
format: 2
title: TestCUR permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f9eb663ae13582cd1e00c66b72d98fa44a4e2b8'
  name: TestToken
  code: verified
  code_url: https://etherscan.io/address/0x5f9eb663ae13582cd1e00c66b72d98fa44a4e2b8#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly from an account before or after moving it to real code; permit signatures stop counting
  for it.
evidence_level: source
checks:
- id: recover
  source: '0x5f9eb663ae13582cd1e00c66b72d98fa44a4e2b8'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit accepts the signature only if ecrecover returns the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x5f9eb663ae13582cd1e00c66b72d98fa44a4e2b8'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x5f9eb663ae13582cd1e00c66b72d98fa44a4e2b8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - what
- id: name
  call: '0x5f9eb663ae13582cd1e00c66b72d98fa44a4e2b8'
  fn: name()(string)
  is: TestCUR
  says: the token's name is TestCUR
  for:
  - what
- id: supply
  call: '0x5f9eb663ae13582cd1e00c66b72d98fa44a4e2b8'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - evidence-2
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
- who: r-5f9eb663, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: TestCUR solmate permit ECDSA-only (ERC20.sol 154), approve open; supply 0. LOW
    -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: testtoken-5f9eb663-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "2a005207f2db44ece624bbc3753900e121f7cdbea4492cd6fff1525521101419"
related: []
---

## What happens

The TestCUR token lets a holder grant an allowance with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working. No tokens exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0x5f9eb663ae13582cd1e00c66b72d98fa44a4e2b8#code) sets an allowance only if ecrecover returns the owner named in the call; approve sets one for the caller.
- The [token](https://etherscan.io/address/0x5f9eb663ae13582cd1e00c66b72d98fa44a4e2b8) has a total supply of zero.

## Reviewer notes

### Mechanism

TestToken inherits solmate ERC20. permit (ERC20.sol lines 116-160) requires an unexpired deadline (line 125), recovers the EIP-712 Permit digest with ecrecover (line 130) and requires the result to be non-zero and equal to the owner argument (line 154), then sets allowance[owner][spender]. There is no ERC-1271 branch. approve (lines 68-74) sets the caller's allowance with no signature. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts with INVALID_SIGNER for that owner; approve is unaffected. mint (TestToken.sol lines 9-11) has no access control. At the block totalSupply is 0, so no balance or allowance is at stake.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 116-160), and the isValidSignature selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a proxy: not a proxy per the tool; the code is the verified TestToken itself.
- Ruled out: breaks by itself: permit forwards all gas to ecrecover (Solidity builtin), so no fixed gas amount; no replays or recoveries are listed for this address in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
