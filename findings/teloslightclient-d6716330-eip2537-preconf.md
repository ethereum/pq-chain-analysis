---
id: teloslightclient-d6716330-eip2537-preconf
format: 2
title: Telos light client roots Ethereum data on an aggregate BLS certificate
status: confirmed
severity: MEDIUM
justification: "Forged finalizer keys pass any root, and no code change is possible; the fix is a new client its readers move to."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xd6716330ce88b83b4d35b516e5b0abc2536c5651"
  name: "TelosLightClient"
  project: telos
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd6716330ce88b83b4d35b516e5b0abc2536c5651#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a client that verifies post-quantum finality certificates, and have every reader of this client's roots move to it."
evidence_level: source
checks:
- id: aggregate-check
  source: "0xd6716330ce88b83b4d35b516e5b0abc2536c5651"
  file: TelosLightClient.sol
  line: 238
  has: if (!BLS.pairingCheck(BLS.aggregateG1(msmInput), h, NEG_G1, q.signature)) revert PendingQcRejected();
  says: the certificate check ends in a BLS12-381 pairing over the aggregate of the finalizers' keys
  for: [what, evidence-1, justification, action]
- id: eip2537-aggregate
  source: "0xd6716330ce88b83b4d35b516e5b0abc2536c5651"
  file: TelosLightClient.sol
  line: 89
  has: is the 256-byte EIP-2537 aggregate of its strong votes.
  says: the certificate's signature is the EIP-2537 aggregate of the finalizers' votes
  for: [what, evidence-1]
- id: weighted-policy
  source: "0xd6716330ce88b83b4d35b516e5b0abc2536c5651"
  file: TelosLightClient.sol
  line: 45
  has: policy, and the block is final only if BOTH reach their own threshold
  says: signers are counted with their weights against the policy's threshold
  for: [notes]
- id: permissionless
  source: "0xd6716330ce88b83b4d35b516e5b0abc2536c5651"
  file: TelosLightClient.sol
  line: 143
  has: function submitRoot(
  says: anyone can submit a finality certificate; a wrong one just fails the pairing
  for: [justification, notes, evidence-2]
- id: team
  source: "0xd6716330ce88b83b4d35b516e5b0abc2536c5651"
  file: src/TelosLightClient.sol
  line: 8
  has: TelosLightClient — verify Telos finality once, then settle many withdrawals
  says: the header names the TelosLightClient and Telos finality
  for: [project]
- id: no-roots-yet
  call: "0xd6716330ce88b83b4d35b516e5b0abc2536c5651"
  fn: provenPolicyDigest(uint32)(bytes32)
  args: ["1"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: no policy is proven at the block; the first roots were accepted after it
  for: [notes]
- id: no-upgrade
  selector: "0xd6716330ce88b83b4d35b516e5b0abc2536c5651"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgrade function, so the certificate check cannot change"
  for: [justification, action, notes]
- id: no-proxy
  storage: "0xd6716330ce88b83b4d35b516e5b0abc2536c5651"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "and it is no EIP-1967 proxy"
  for: [justification, action, notes]
sources:
- who: "skylenet:T-01a27d0b-3716-73e5-a3da-fda4420b6c14"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds"
  claims: "b50f1bb4cd25a52ecabdae5d0c98af28e3993192a4c0e32e0e6d2896b4c2fcb5"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both fixes landed: the action names a post-quantum client that readers move to, and the unchecked notes are gone. MEDIUM holds: an immutable public client (no-upgrade, no-proxy); readers must move."
  claims: "163865de1779c47d4f262a085f0d8b004bba2e9283d1b6e15b07b718768622d0"
related: []
---

## What happens

This light client accepts Telos finality certificates: anyone submits a finality digest with the weighted aggregate BLS12-381 signature of the finalizer policy, checked on the EIP-2537 precompiles, and the contract remembers the root. Whatever trusts the roots rests on the finalizers' BLS keys.

## Evidence

- The [certificate check](https://etherscan.io/address/0xd6716330ce88b83b4d35b516e5b0abc2536c5651#code) is the EIP-2537 aggregate of the finalizers' strong votes, verified with a pairing over their aggregated G1 keys.
- [submitRoot](https://etherscan.io/address/0xd6716330ce88b83b4d35b516e5b0abc2536c5651#code) is permissionless and stores the root when the certificate's threshold is met.

## Reviewer notes

### Mechanism

`submitRoot` (line 143) rebuilds the version-1 digest with sha256 over the certificate's fields, then `verifyFinality` (in SavannaVerifier.sol) counts the policy's signers by weight against the threshold and checks the aggregate with BLS.pairingCheck (line 238) after hashToG2; a transition block also carries a pending policy's own certificate. The contract is not a proxy; policies install from a proven digest. Rated MEDIUM (exposure rubric, step 3): anyone can submit a certificate, and the code can't change. The fix is a new client that checks another scheme, with its readers moved to it.

### Checks

- eth_getCode at block 26,438,999: 12,128 bytes; not a proxy.
- At the block no policy digest is proven (`provenPolicyDigest(1)` is zero).
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone; owner() and admin() at block 26,438,999: no answer.
- Sourcify/Blockscout/Routescan for 0xd6716330ce88b83b4d35b516e5b0abc2536c5651: verified, name TelosLightClient.
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-16: confirmed (parithosh:01a25f3a-cd7a, Zhipu (GLM)): every check re-run at block 26438999; pattern (PQ-6) and LOW rating re-judged against the classical-exposure rubric (nothing can be taken through the check: no consumer exists). The two questions closed as answered by the card's own checks: no policy digest is proven and no RootAccepted log exists at the block, so no consumer of `trustedRoots` was seated and the finalizer set has no size yet — both are the card's stated reasons for LOW.
- 2026-12-28: LOW to MEDIUM at step 3 (#5908): LOW had rested on no contract reading its roots yet.
