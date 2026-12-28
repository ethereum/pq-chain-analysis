---
id: committee-16ba0f22-immutablex-starkex-dac-signers
format: 2
title: ImmutableX DA committee attests with ECDSA keys a quantum attacker could forge
status: confirmed
severity: LOW
justification: "The exchange has no state updates left; only Immutable's Safe can bring them back, by a delayed upgrade."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16ba0f221664a5189cf2c1a7af0d3abfc70aa295'
  name: Committee
  project: immutable
  code: verified
  code_url: https://etherscan.io/address/0x16ba0f221664a5189cf2c1a7af0d3abfc70aa295#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: If state updates resume, register an availability verifier with post-quantum member signatures or move data
  on-chain.
evidence_level: source
checks:
- id: c1
  source: '0x16ba0f221664a5189cf2c1a7af0d3abfc70aa295'
  file: Committee.sol
  line: 80
  has: address recovered = ecrecover(
  says: Signers are recovered with ECDSA ecrecover.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c88
  source: '0x16ba0f221664a5189cf2c1a7af0d3abfc70aa295'
  file: Committee.sol
  has: require(isMember[recovered], "AVAILABILITY_PROVER_NOT_IN_COMMITTEE");
  line: 88
  says: Recovered signer must be a committee member.
  for:
  - evidence-1
  - justification
  - what
- id: c92
  source: '0x16ba0f221664a5189cf2c1a7af0d3abfc70aa295'
  file: Committee.sol
  has: registerFact(claimHash);
  line: 92
  says: Claim is registered as a fact after signatures pass.
  for:
  - evidence-2
  - what
- id: c40
  source: '0x16ba0f221664a5189cf2c1a7af0d3abfc70aa295'
  file: Committee.sol
  has: signaturesRequired = numSignaturesRequired;
  line: 40
  says: Threshold is set in the constructor.
  for:
  - evidence-3
- id: exchange-impl
  call: "0x5fdcca53617f4d2b9134b29090c87d01058e27e9"
  fn: "implementation()(address)"
  is: "0x273b65a7231321d4ee47a4c47408ef43517455ec"
  says: "Immutable X's exchange runs the migration contract 0x273b65a7"
  for: [justification, notes]
- id: no-update
  selector: "0x273b65a7231321d4ee47a4c47408ef43517455ec"
  fn: "updateState(uint256[],uint256[])"
  absent: true
  says: "it has no updateState, the function that took this committee's attestations"
  for: [justification, what, notes]
- id: governor
  call: "0x5fdcca53617f4d2b9134b29090c87d01058e27e9"
  fn: "proxyIsGovernor(address)(bool)"
  args: ["0xd2c37fc6fd89563187f3679304975655e448d192"]
  is: true
  says: "the governor who can upgrade the exchange is the Safe 0xd2c37fc6"
  for: [justification, action, notes]
- id: governor-safe
  call: "0xd2c37fc6fd89563187f3679304975655e448d192"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "that Safe needs 4 signatures"
  for: [notes]
- id: delay
  call: "0x5fdcca53617f4d2b9134b29090c87d01058e27e9"
  fn: "getUpgradeActivationDelay()(uint256)"
  is: 1209600
  says: "an upgrade waits 14 days"
  for: [justification, notes]
- id: withdraw
  source: "0x273b65a7231321d4ee47a4c47408ef43517455ec"
  file: "src/bridge/starkex/LegacyStarkExchangeBridge.sol"
  line: 58
  has: "function withdraw(uint256 ownerKey, uint256 assetType) external {"
  says: "users finish pending withdrawals by their own call, with no attestation"
  for: [justification, notes]
- id: root-sent
  tx: "0xedcc87d4dbb36ac6729c3f05250d9da6c45500cad733268b7da02d3a30ee9eec"
  to: "0xd2c37fc6fd89563187f3679304975655e448d192"
  ok: true
  says: "Immutable's Safe sent the last vault root to Immutable zkEVM, where balances not yet withdrawn are paid from it"
  for: [justification, notes]
- id: root-source
  source: "0x273b65a7231321d4ee47a4c47408ef43517455ec"
  file: "src/bridge/starkex/StarkExchangeMigration.sol"
  lines: [72, 73]
  has: "rootSenderAdapter.sendVaultRoot{value: msg.value}(vaultRoot, msg.sender);"
  says: "that call sends the exchange's own vault root; it reads no attestation"
  for: [notes]
- id: holdings-sent
  tx: "0xd869af9db2ea78ceeef8253655768b921e053e0537372b955bc948d4751f6e07"
  to: "0xd2c37fc6fd89563187f3679304975655e448d192"
  ok: true
  says: "and moved the exchange's ETH to the contract there that pays users"
  for: [justification, notes]
sources:
- study: top-callers-classification
  who: Review10 (source and on-chain review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The exchange lost updateState, only Immutable's Safe can upgrade it after 14 days, and users withdraw or are paid on Immutable zkEVM from the last vault root."
  claims: "66c5833b03f8c104fd460786869d4bf56a6414340216fc5e39f58c960f99c2f8"
related: []
---

## What happens

This committee registers a batch's availability claim once enough member ECDSA signatures recover to member addresses. A quantum attacker with member keys forges a quorum, which with the operator key could lock users out. The exchange takes no state updates today.

## Evidence

- [verifyAvailabilityProof](https://etherscan.io/address/0x16ba0f221664a5189cf2c1a7af0d3abfc70aa295#code) recovers each signer with ecrecover and requires committee membership.
- [verifyAvailabilityProof](https://etherscan.io/address/0x16ba0f221664a5189cf2c1a7af0d3abfc70aa295#code) registers the claim hash as a fact after the signature loop.
- [constructor](https://etherscan.io/address/0x16ba0f221664a5189cf2c1a7af0d3abfc70aa295#code) fixes members and the signature threshold at deployment.

## Reviewer notes

### Mechanism

verifyAvailabilityProof(claimHash, availabilityProofs) (lines 63-93) loops signaturesRequired times over 65-byte (r,s,v) entries, calls ecrecover(claimHash, v, r, s) at line 80, requires isMember[recovered] (line 88) and strictly increasing addresses (line 89), then registerFact(claimHash) (line 92). The StarkExchange's updateState consumed this fact alongside a STARK proof fact, so forged attestations could only admit a valid state whose data is withheld, and only with the operator key. Members and threshold are set in the constructor (lines 32-41) with no admin functions. The exchange now runs a migration contract without updateState (exchange-impl, no-update), so nothing uses these facts today. Users with a pending withdrawal finish it here (withdraw). For every other balance the last vault root and the money went to Immutable zkEVM, whose contract pays users from that root (root-sent, holdings-sent); the payments there are not read here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A false state transition cannot be proven: transitions are STARK-proven.
- Ruled out: The committee holds no funds.

### History

- 2026-11-17: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: LOW kept under the closed-path ruling (#5908): the exchange lost updateState, only Immutable's Safe can upgrade it, and users withdraw or migrate without this committee. The exchange was not checked on the card before.
