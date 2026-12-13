---
id: audiustoken-18aaa711-sender-gas-limits
format: 2
title: AUDIO permits sent with gas limits set before EIP-8151 can run out of gas
status: candidate
severity: LOW
justification: A real permit left 837 gas spare; EIP-8151 adds 3,100 to recover an untouched signer. The sender
  sets the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18aaa7115705e8be94bffebde57af9bfc265b998'
  name: AudiusToken
  label: 'Audius: AUDIO Token'
  code: verified
  code_url: https://etherscan.io/address/0x930c746a6e92ca8122682df48cd5020bc1771b32#code
  proxy_of: '0x930c746a6e92ca8122682df48cd5020bc1771b32'
  copies: 2
  family: 5ad72ab6bf9fe99497062ba26f54f806
value:
  usd: 0
  basis: held
activity:
  txs_90d: 31323
impact: liveness
action: Senders of AUDIO permits should re-estimate their gas limits after EIP-8151 activates.
evidence_level: source
checks:
- id: impl
  storage: '0x18aaa7115705e8be94bffebde57af9bfc265b998'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000930c746a6e92ca8122682df48cd5020bc1771b32'
  says: the proxy's EIP-1967 implementation slot holds the AudiusToken code
  for:
  - what
- id: implat
  storage: '0x18aaa7115705e8be94bffebde57af9bfc265b998'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000930c746a6e92ca8122682df48cd5020bc1771b32'
  at: 26387389
  says: the proxy ran the same implementation just before that permit's block
  for:
  - what
- id: recover
  source: '0x930c746a6e92ca8122682df48cd5020bc1771b32'
  file: AudiusToken.sol
  line: 1090
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-2
  - what
- id: ecgas
  bytecode: '0x930c746a6e92ca8122682df48cd5020bc1771b32'
  has: 601f1981019281900390910190855afa
  says: 'the code''s only STATICCALL, the ecrecover call, passes GAS: all remaining gas'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code; a successful recovery costs 3,100 more cold, 200 warm
  for:
  - evidence-1
  - justification
  - what
- id: tx
  tx: '0x64cb2996da5a86036a6879ac17f9aa577c9dd43bdeeda175442d99b0e92c20be'
  to: '0x18aaa7115705e8be94bffebde57af9bfc265b998'
  ok: true
  says: a real permit to AUDIO from 0x1a42f739652a56f98dafbea38215b088ac00f1cb with limit 64,995; it used 64,158
    and succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owncode
  code: '0x9707e14aff5849fa2af33a0966841934773863dd'
  is: empty
  at: 26387389
  says: the permit's owner had no code, so EIP-8151 recovers it and charges the code check
  for:
  - evidence-1
  - justification
  - what
- id: sendcode
  code: '0x1a42f739652a56f98dafbea38215b088ac00f1cb'
  is: empty
  says: the permit's sender is a plain account that sets its own gas limit
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-18aaa711, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Read the card and the refuter''s attempts. The AUDIO token''s permit forwards all remaining gas to
    ecrecover and fixes no gas amount; a real permit (0x64cb...0be) used 64,158 of its 64,995 gas limit, 837 to
    spare, less than the 3,100 EIP-8151 adds for a codeless signer, so that sender''s own gas limit would fail and
    a higher limit fixes it: LOW under PQ-18 as before. It stays a candidate: no replay of the transaction is on
    record, so the failure rests on the gas arithmetic; project, upgradeable and admin stay as the scaffold read
    them. The refuter agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: tx 0x64cb2996 used 64,158 of 64,995 (837 spare) < 3,100 EIP-8151 cold surcharge; AudiusToken.sol:1090 ecrecover and bytecode 5afa forward all gas; sender sets own limit"
  claims: "e2a1ab316fc661af2e652b777f66550b1205ec43d643a11fe7cd9bc931f69914"
related: []
---

## What happens

The AUDIO token checks permit signatures by recovering the signer with all remaining gas. A real permit used 64,158 gas of its 64,995 limit. Under EIP-8151 recovering its untouched signer costs 3,100 more, so a limit set this tight before activation runs out.

## Evidence

- A [real permit](https://etherscan.io/tx/0x64cb2996da5a86036a6879ac17f9aa577c9dd43bdeeda175442d99b0e92c20be) succeeded with 837 gas to spare, below the 3,100 EIP-8151 adds for an untouched signer.
- [AudiusToken](https://etherscan.io/address/0x930c746a6e92ca8122682df48cd5020bc1771b32#code) recovers the permit signer with all remaining gas; no gas amount is fixed in code.

## Reviewer notes

### Mechanism

The proxy delegates to AudiusToken (EIP-1967 slot). permit (lines 1072-1096) bumps nonces[owner], builds the EIP-712 digest and calls ecrecover (line 1090), compiled as the code's only STATICCALL, which passes GAS (all remaining gas) to address 1; the result must equal owner. Tx 0x64cb2996da5a86036a6879ac17f9aa577c9dd43bdeeda175442d99b0e92c20be (block 26,387,390) is a direct permit call to this proxy from 0x1a42f739652a56f98dafbea38215b088ac00f1cb (no code), the spender being 0x6e7a1f7339bbb62b23d44797b63e4258d283e095, for owner 0x9707e14aff5849fa2af33a0966841934773863dd (no code, a legacy transaction with no access list, not the sender, so cold). Its limit was 64,995 and it used 64,158, leaving at most 837 (refunds only lower gas used). Under EIP-8151 a successful cold recovery costs 3,100 more, so this transaction as sent would run out of gas; a limit estimated after activation includes the extra cost. The code fixes no gas amount, so the sender's limit decides.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in code: the only STATICCALL in the implementation passes GAS (bytecode 90855afa), so this is not a fixed-gas card.
- Ruled out: a bundled signed step: the transaction calls this proxy directly with permit only, and the owner it recovers had no code, so a failure would come from the gas limit alone.
- Ruled out: a paused token: paused() is false at the block; permit itself has no pause guard.
- Ruled out: the old card's statement that the transaction was executed with more gas: scan.families.5ad72ab6bf9fe99497062ba26f54f806.replays is empty and the study's replay record has no run of this transaction, so nothing here cites one.
- Ruled out: the signed-shortcut-lost notice on this address (permit lost for holders whose accounts take real code) is a separate card and is not folded in here.

### Questions

- No replay of 0x64cb2996da5a86036a6879ac17f9aa577c9dd43bdeeda175442d99b0e92c20be (block 26,387,390) is in this dossier, though the old card calls it executed. If the study holds its today, eip8151 and eip8151_more_gas runs, please add them; until then, that it fails rests on 837 spare against 3,100 more, and that more gas fixes it rests on the code forwarding all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
