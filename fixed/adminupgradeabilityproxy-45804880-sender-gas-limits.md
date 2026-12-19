---
id: adminupgradeabilityproxy-45804880-sender-gas-limits
format: 2
title: PAXG permits sent with gas limits set before EIP-8151 can run out of gas
status: candidate
severity: LOW
justification: A real permit left 939 gas spare; EIP-8151 adds 3,100 to recover an untouched signer. The sender
  sets the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  project: paxos
  name: PAXG
  code: verified
  code_url: https://etherscan.io/address/0x7da4c5d9eca180a03765a6d27196f2a0380fa543#code
  proxy_of: '0x7da4c5d9eca180a03765a6d27196f2a0380fa543'
  copies: 2
  family: 9c1bb3eae284208dab791960560236e1
  upgradeable: 'yes'
  admin: '0x4a515afe11581fd87ba90d6459dc93db6591f5e3'
value:
  usd: 115458
  basis: held
activity:
  txs_90d: 293584
impact: liveness
action: Senders of PAXG permits and authorizations (transfer, batch, receive, cancel) should re-estimate gas limits
  after EIP-8151 activates.
evidence_level: source
checks:
- id: impl
  storage: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x0000000000000000000000007da4c5d9eca180a03765a6d27196f2a0380fa543'
  says: the proxy's implementation slot holds 0x7da4c5d9eca180a03765a6d27196f2a0380fa543
  for:
  - proxy_of
- id: islot
  source: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  file: AdminUpgradeabilityProxy.sol
  line: 127
  has: bytes32 private constant IMPLEMENTATION_SLOT = 0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3;
  says: the proxy delegates to the address in this implementation slot
  for:
  - proxy_of
- id: paxg
  source: '0x7da4c5d9eca180a03765a6d27196f2a0380fa543'
  file: PAXG.sol
  line: 28
  has: contract PAXG is PaxosTokenV2 {
  says: the implementation is the verified contract PAXG, a PaxosTokenV2
  for:
  - evidence-2
- id: v2
  source: '0x7da4c5d9eca180a03765a6d27196f2a0380fa543'
  file: PaxosTokenV2.sol
  line: 23
  has: contract PaxosTokenV2 is BaseStorage, EIP2612, EIP3009, AccessControlDefaultAdminRulesUpgradeable {
  says: PaxosTokenV2 takes its signed paths from EIP2612 and EIP3009 only
  for:
  - notes
- id: sym
  call: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  fn: symbol()(string)
  is: PAXG
  says: the token at this address answers symbol PAXG
  for:
  - notes
- id: permit93
  source: '0x7da4c5d9eca180a03765a6d27196f2a0380fa543'
  file: EIP2612.sol
  line: 93
  has: if (!SignatureChecker.isValidSignatureNow(owner, digest, signature)) revert InvalidSignature();
  says: permit checks the owner named in the call with SignatureChecker
  for:
  - action
  - evidence-2
  - what
- id: auth378
  source: '0x7da4c5d9eca180a03765a6d27196f2a0380fa543'
  file: EIP3009.sol
  line: 378
  has: if (!SignatureChecker.isValidSignatureNow(from, digest, signature)) revert InvalidSignature();
  says: transfer and receive authorizations check the payer named in the call with SignatureChecker
  for:
  - action
  - evidence-2
  - what
- id: chk25
  source: '0x7da4c5d9eca180a03765a6d27196f2a0380fa543'
  file: SignatureChecker.sol
  line: 25
  has: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);
  says: SignatureChecker first recovers the signer with ECDSA
  for:
  - evidence-2
  - what
- id: ecdsa139
  source: '0x7da4c5d9eca180a03765a6d27196f2a0380fa543'
  file: ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.tryRecover calls the ecrecover precompile
  for:
  - evidence-2
  - what
- id: ecgas
  bytecode: '0x7da4c5d9eca180a03765a6d27196f2a0380fa543'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 with all remaining gas
  for:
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
  tx: '0x70c69205664e913b383c326a477d2aed472bcf66f662fc227813c561c2173e37'
  to: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  ok: true
  says: a real permit to PAXG from 0x6f8f2e14805371aa87004b02b08f3b2459ee1cb4 with limit 90,694; it used 89,755
    and succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: impltx
  storage: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x0000000000000000000000007da4c5d9eca180a03765a6d27196f2a0380fa543'
  at: 26353623
  says: the proxy ran the same PAXG implementation just before that permit's block
  for:
  - what
- id: owncode
  code: '0x7bf738895366a726486e0c6daa5c53ec792010df'
  is: empty
  at: 26353623
  says: the permit's owner had no code, so EIP-8151 recovers it and charges the code check
  for:
  - evidence-1
  - justification
  - what
- id: sendcode
  code: '0x6f8f2e14805371aa87004b02b08f3b2459ee1cb4'
  is: empty
  says: the permit's sender is a plain account that sets its own gas limit
  for:
  - action
- id: sendnonce
  nonce: '0x6f8f2e14805371aa87004b02b08f3b2459ee1cb4'
  is: 83
  says: the permit's sender has nonce 83 at the block
  for:
  - notes
- id: team
  source: '0x7da4c5d9eca180a03765a6d27196f2a0380fa543'
  file: contracts/stablecoins/PAXG.sol
  line: 26
  has: '@custom:security-contact smart-contract-security@paxos.com'
  says: the PAXG source's security contact is at Paxos
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-45804880-gas, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: the list ''(permit, transferWithAuthorization)'' leaves out receiveWithAuthorization,
    cancelAuthorization and transferWithAuthorizationBatch, which also recover signers (the batch recovers one per
    item). The action should also say who acts. Suggested: ''Senders that submit PAXG permits or authorizations
    (permit, transferWithAuthorization and its batch, receiveWithAuthorization, cancelAuthorization) re-estimate
    their gas limits after EIP-8151 activates.''; cold read: the card does not say who (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: PAXG (PaxosTokenV2 behind AdminUpgradeabilityProxy): permit tx 0x70c6...3e37 had limit 90,694 and
    used 89,755; its signer was untouched (cold), so +3,100 under EIP-8151 runs it out of gas; the code fixes no
    gas (recovery and ERC-1271 forward all gas). A refuter''s state-override simulation: succeeds at 90,694, needs
    90,655, runs out at 87,594. LOW PQ-18, liveness, candidate (no replay in the study). Refuter objected only to
    the action''s call list and addressee; the reader rewrote it for senders of all signed calls and resubmitted
    ACCEPTED.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-read passes; the card's claims are backed, and the new team check reads the verified source line that names the team."
  claims: "fcdf92b56c54c8586fb234673a0fe1bc6b69affaf8052b96e1eb04e36f63b7d2"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: paxos: PAXG.sol:26 reads \"@custom:security-contact smart-contract-security@paxos.com\"; 16 checks and the header facts hold on the node, 1 replays or refs not re-run here"
  claims: "54529d25b5badc7cb7e88d72601d0ec1144dbf42d0491dd2dffa0d5d4bc6d56f"
related: []
---

## What happens

PAXG checks permit and transfer authorization signatures by recovering the signer with all remaining gas. A real permit used 89,755 gas of its 90,694 limit. Under EIP-8151 recovering its untouched signer costs 3,100 more, so a limit set this tight before activation runs out.

## Evidence

- A [real permit](https://etherscan.io/tx/0x70c69205664e913b383c326a477d2aed472bcf66f662fc227813c561c2173e37) succeeded with 939 gas to spare, below the 3,100 EIP-8151 adds for an untouched signer.
- [PAXG](https://etherscan.io/address/0x7da4c5d9eca180a03765a6d27196f2a0380fa543#code) recovers each permit or authorization signer with all remaining gas; no gas amount is fixed in code.

## Reviewer notes

### Mechanism

permit (both overloads) and the EIP-3009 transfer, receive and cancel authorizations call SignatureChecker.isValidSignatureNow on the account named in the call; its ECDSA step calls the ecrecover precompile by STATICCALL to address 1 with all remaining gas. Tx 0x70c69205664e913b383c326a477d2aed472bcf66f662fc227813c561c2173e37 (block 26,353,624) is a direct permit(v, r, s) call to this proxy from 0x6f8f2e14805371aa87004b02b08f3b2459ee1cb4 (no code), the spender, for owner 0x7bf738895366a726486e0c6daa5c53ec792010df (no code, absent from the access list, not the sender, so cold). Its limit was 90,694 and it used 89,755, leaving at most 939 (refunds only lower gas used). Under EIP-8151 a successful cold recovery costs 3,100 more, so this transaction as sent would run out of gas; a limit estimated after activation includes the extra cost. The code fixes no gas amount, so the sender's limit decides.

### Checks

- Team: line 26 of PAXG.sol in the verified source reads "@custom:security-contact smart-contract-security@paxos.com".
- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in code: the recovery and the ERC-1271 call both forward all remaining gas (bytecode), so this is not a fixed-gas card.
- Ruled out: a bundled signed step: the transaction calls this proxy directly with permit only; the owner it recovers had no code, so the failure would come from the gas limit alone.
- Ruled out: the rotate-signer-before-migrating and signed-shortcut-lost rows on this address are not affected: PAXG asks a signer with code through ERC-1271 with the whole signature.
- Ruled out: the old card's statement that the transaction was executed with more gas: no replay of it is in this dossier, so nothing here cites one.

### Questions

- No replay of 0x70c69205664e913b383c326a477d2aed472bcf66f662fc227813c561c2173e37 (block 26,353,624) is in this dossier: scan.families.9c1bb3eae284208dab791960560236e1.replays is empty, though the old card calls it executed. If the study holds its today, eip8151 and eip8151_more_gas runs, please copy them in; until then that it fails rests on 939 spare against 3,100 more, and that more gas fixes it rests on the code forwarding all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-07: header facts re-read after the tool learned the ZeppelinOS proxy slots: name is the implementation's (was the proxy's), upgradeable yes and admin from the proxy's admin slot (admin was owner()).
